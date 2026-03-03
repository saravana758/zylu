import 'package:get/get.dart';
import '../models/employee_model.dart';
import '../services/employee_service.dart';

class EmployeeController extends GetxController {
  var isLoading = false.obs;
  var employees = <Employee>[].obs;
  var errorMessage = Rx<String?>(null);

  @override
  void onReady() {
    fetchEmployees();
    super.onReady();
  }

  void fetchEmployees() async {
    try {
      isLoading(true);
      errorMessage.value = null;
      final result = await EmployeeService.getEmployees();
      employees.assignAll(result);
    } catch (e) {
      errorMessage.value =
          "Failed to load employees. Please ensure your local server is running and you have a network connection.";
      Get.snackbar("Error", "Could not load employees.");
    } finally {
      isLoading(false);
    }
  }
}
