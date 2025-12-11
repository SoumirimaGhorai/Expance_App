import 'package:expance_app/ui/dashboard/bloc/expance_bloc.dart';
import 'package:expance_app/ui/dashboard/bloc/expanse_event.dart';
import 'package:expance_app/ui/dashboard/bloc/expanse_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class DashBoardPage extends StatelessWidget {
  const DashBoardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Fetch all expenses when page loads
    context.read<ExpenseBloc>().add(FetchExpenseEvent());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.pushNamed(context, "/addExpense");

          // Refresh after coming back
          context.read<ExpenseBloc>().add(FetchExpenseEvent());
        },
        child: const Icon(Icons.add),
      ),

      body: BlocBuilder<ExpenseBloc, ExpenseState>(
        builder: (context, state) {
          if (state is ExpenseLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ExpenseLoadedState) {
            if (state.expenses.isEmpty) {
              return const Center(child: Text("No expenses added yet"));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: state.expenses.length,
              itemBuilder: (context, index) {
                final exp = state.expenses[index];
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          exp.title,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text("Amount: ₹${exp.amt}"),
                        Text("Type: ${exp.type == 0 ? "Debit" : "Credit"}"),
                        Text("Category ID: ${exp.catId}"),
                        Text(
                          "Date: ${DateFormat.yMMMd().format(
                            DateTime.fromMillisecondsSinceEpoch(
                                int.parse(exp.createdAt)),
                          )}",
                        ),
                      ]),
                );
              },
            );
          }

          return const Center(child: Text("Something went wrong"));
        },
      ),
    );
  }
}



//
// import 'package:expance_app/domain/constants/app_routes.dart';
// import 'package:flutter/material.dart';
//
// class DashBoardPage extends StatelessWidget {
//   const DashBoardPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('DashBoard'),
//       ),
//       floatingActionButton: FloatingActionButton(onPressed: (){
//         Navigator.pushNamed(context, AppRoutes.addExpensePage);
//       }, child: Icon(Icons.add),),
//     );
//   }
// }