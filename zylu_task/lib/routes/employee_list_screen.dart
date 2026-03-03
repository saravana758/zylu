import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/employee_controller.dart';
import '../utils/responsive_utils.dart';

class EmployeeListScreen extends StatelessWidget {
  const EmployeeListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EmployeeController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Employee List'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.value != null) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                controller.errorMessage.value!,
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        if (controller.employees.isEmpty) {
          return const Center(child: Text("No Employees Found"));
        }

        return ListView.builder(
          padding: EdgeInsets.all(ResponsiveSizes.getPadding(context, 16)),
          itemCount: controller.employees.length,
          itemBuilder: (context, index) {
            final employee = controller.employees[index];
            final isFlagged = employee.isLongTermActive;

            return Card(
              color: isFlagged ? Colors.green.shade100 : null,
              margin: EdgeInsets.only(
                bottom: ResponsiveSizes.getSpacing(context, 10),
              ),
              child: Padding(
                padding: EdgeInsets.all(
                  ResponsiveSizes.getPadding(context, 12),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.person,
                      size: ResponsiveSizes.getIconSize(context, 40),
                      color: isFlagged ? Colors.green : Colors.grey,
                    ),
                    SizedBox(width: ResponsiveSizes.getSpacing(context, 16)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            employee.name,
                            style: TextStyle(
                              fontSize: ResponsiveSizes.getFontSize(
                                context,
                                16,
                              ),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(
                            height: ResponsiveSizes.getSpacing(context, 4),
                          ),
                          Text(
                            employee.designation ?? 'N/A',
                            style: TextStyle(
                              fontSize: ResponsiveSizes.getFontSize(
                                context,
                                14,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: ResponsiveSizes.getSpacing(context, 4),
                          ),
                          Text(
                            "Joined: ${employee.joiningDate.toLocal().toString().split(' ')[0]}",
                            style: TextStyle(
                              fontSize: ResponsiveSizes.getFontSize(
                                context,
                                14,
                              ),
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isFlagged)
                      Icon(
                        Icons.flag,
                        color: Colors.green,
                        size: ResponsiveSizes.getIconSize(context, 24),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
