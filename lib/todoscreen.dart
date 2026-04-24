import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:todo_app_provider/todocontroller.dart';

class Todooscreen extends StatelessWidget {
  TextEditingController todocont = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color.fromARGB(255, 243, 149, 185),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 17),
              child: Text(
                "To Do App",
                style: GoogleFonts.poppins(
                  fontSize: 40,
                  fontWeight: FontWeight.w800,
                  color: Colors.black87,
                ),
              ),
            ),

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: todocont,
                      decoration: InputDecoration(
                        hintText: "Enter task",
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.white, width: 5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: Colors.greenAccent,
                            width: 5,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  ElevatedButton(
                    onPressed: () {
                      context.read<Todocontroller>().addTask(todocont.text);
                    },
                    style: ElevatedButton.styleFrom(shape: CircleBorder()),
                    child: Icon(Icons.add),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: context.watch<Todocontroller>().myTask.length,
                itemBuilder: (context, index) {
                  final task = context.watch<Todocontroller>().myTask[index];
                  return Padding(
                    padding: const EdgeInsets.only(
                      right: 20,
                      left: 10,
                      top: 10,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white, width: 5),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ListTile(
                        title: Text(
                          context.watch<Todocontroller>().myTask[index],
                        ),
                        trailing: IconButton(
                          onPressed: () {
                            context.read<Todocontroller>().deleteTask(index);
                            
                          },
                          icon: Icon(Icons.delete, color: Colors.white),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
