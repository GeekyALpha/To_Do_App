import 'package:flutter/material.dart';


class ToDoApp extends StatefulWidget {
  const ToDoApp({super.key});

  @override
  State<ToDoApp> createState() => _ToDoAppState();
}

class _ToDoAppState extends State<ToDoApp> {
  final _controller=TextEditingController();
  ToDoPriority priority=ToDoPriority.Normal;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: (() {
          addTodo();
        }),
        child: Icon(Icons.add),
      ),
      appBar: AppBar(title: Text('My ToDo'),),
      body: MyToDo.todos.isEmpty ?
      Center(child: Text('Nothing to do!'),) :
      ListView.builder(
        itemCount: MyToDo.todos.length,
        itemBuilder: (context, index) {
          final todo = MyToDo.todos[index];
          return TodoItem(todo: todo, onChanged: (value) {
            setState(() {
              MyToDo.todos[index].completed = value;
            });
          });
        },
      ),


    );

  }
  void addTodo() {
    showModalBottomSheet(
      context: context,
      isScrollControlled:true,
      builder: (context) =>
          StatefulBuilder(
            builder: (context,setBuilderState)=>Padding(
              padding:EdgeInsets.all(16),
              child: Column(

                children:[
                  TextField(
                    controller:_controller,
                    decoration:InputDecoration(
                        hintText:'What to do?'
                    ),
                  ),
                  Padding(
                    padding:const EdgeInsets.all(8.0),
                    child:Text('Select Priority'),
                  ),
                  Row(
                    children:[
                      Radio<ToDoPriority>(
                          value:ToDoPriority.Low,
                          groupValue:priority,
                          onChanged:(value){
                            setBuilderState((){
                              priority=value!;
                            });
                          }
                      ),
                      Text(ToDoPriority.Low.name),
                      Radio<ToDoPriority>(
                          value:ToDoPriority.Normal,
                          groupValue:priority,
                          onChanged:(value){
                            setBuilderState((){
                              priority=value!;
                            });
                          }
                      ),
                      Text(ToDoPriority.Normal.name),
                      Radio<ToDoPriority>(
                          value:ToDoPriority.High,
                          groupValue:priority,
                          onChanged:(value){
                            setBuilderState((){
                              priority=value!;
                            });
                          }
                      ),
                      Text(ToDoPriority.High.name),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: _save,
                    child:Text('Save'),
                  )
                ],

              ),
            ),
          ),);
  }
  void _save(){
    if(_controller.text.isEmpty){
      showMsg(context,'Input Field must not be empty');
      return;
    }
    final todo=MyToDo(
      id:DateTime.now().millisecondsSinceEpoch,
      name:_controller.text,
      priority:priority,
    );
    MyToDo.todos.add(todo);
    _controller.clear();
    setState((){

    });
    Navigator.pop(context);

  }

}

void showMsg(BuildContext context, String s) {
  showDialog(context:context,builder:(context)=>AlertDialog(
      title:Text('Caution!'),
      content:Text(s),
      actions:[
        TextButton(
          onPressed:()=>Navigator.pop(context),
          child:Text('Close'),
        )
      ]
  ));
}
class TodoItem extends StatelessWidget {
  final MyToDo todo;
  final Function(bool)onChanged;
  const TodoItem({super.key,required this.todo,required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      title:Text(todo.name),
      subtitle:Text('Priority:${todo.priority.name}'),
      value:todo.completed,
      onChanged:(value){
        onChanged(value!);
      },
    );
  }
}

class MyToDo{
  int id;
  String name;
  bool completed;
  ToDoPriority priority;
  MyToDo({
    required this.id,
    required this.name,
    this.completed=false,
    required this.priority,
  });
  static List<MyToDo>todos=[];
}

enum ToDoPriority{Low,Normal,High}
