<?php

use Illuminate\Support\Facades\Route;

use App\Http\Controllers\Api\EmployeeController;

Route::prefix('employ_list')->group(function () {
    Route::post('/store', [EmployeeController::class, 'store']);
    Route::get('/', [EmployeeController::class, 'index']);
});
