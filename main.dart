import 'package:flutter/material.dart';
import 'models/todo.dart';
import 'models/players.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  Player player = Player();

  List<Todo> todos = [
    Todo(title: "운동하기", exp: 100, item: "muscle"),
    Todo(title: "코딩 공부", exp: 100, item: "laptop"),
    Todo(title: "책 읽기", exp: 100, item: "glasses"),
  ];

  void completeTodo(int index) {

    final todo = todos[index];

    if (!todo.done) {
      setState(() {

        todo.done = true;

        player.exp += todo.exp;
        player.items.add(todo.item);

        if (player.exp >= player.level * 100) {
          player.level++;
          player.exp = 0;
        }

      });
    }
  }

  @override
  Widget build(BuildContext context) {

    double expPercent = player.exp / (player.level * 100);

    return Scaffold(
      appBar: AppBar(
        title: const Text("RPG Todo"),
      ),

      body: Column(
        children: [

          const SizedBox(height: 20),

          /// 캐릭터
          const Icon(
            Icons.person,
            size: 80,
          ),

          Text(
            "Lv ${player.level}",
            style: const TextStyle(fontSize: 20),
          ),

          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: LinearProgressIndicator(
              value: expPercent,
            ),
          ),

          const SizedBox(height: 5),

          Text("${player.exp} / ${player.level * 100} EXP"),

          const Divider(),

          /// Todo 리스트
          Expanded(
            child: ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {

                final todo = todos[index];

                return CheckboxListTile(
                  title: Text(todo.title),
                  subtitle: Text("EXP +${todo.exp}"),
                  value: todo.done,
                  onChanged: (_) {
                    completeTodo(index);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}