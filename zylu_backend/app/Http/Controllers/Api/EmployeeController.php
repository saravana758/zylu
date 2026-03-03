<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Employee;

class EmployeeController extends Controller
{
    // Store employee
    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'join_date' => 'required|date',
            'email' => 'nullable|email',
            'phone' => 'nullable|string',
            'designation' => 'nullable|string',
            'department' => 'nullable|string',
        ]);

        $employee = Employee::create($validated);

        return response()->json([
            'status' => true,
            'message' => 'Employee created successfully',
            'data' => $employee
        ], 201);
    }

    // Get employee list
    public function index()
    {
        $employees = Employee::latest()->get();

        return response()->json([
            'status' => true,
            'data' => $employees
        ]);
    }
}
