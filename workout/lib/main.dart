import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Тренировка',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class Workout {
  final String name;
  final String description;

  Workout(this.name, this.description);
}

final List<Workout> workouts = [
  Workout(
    'Разминка',
    '3 подхода по 15 отжиманий\n3 подхода по 20 приседаний\n3 подхода по 5 подтягиваний',
  ),
  Workout(
    'Основная часть',
    '3 по 10 подтягиваний\n3 по 30 отжиманий\n100 скручиваний\n100 приседаний',
  ),
  Workout(
    'Для питон разработчиков',
    '5 подтягиваний\n10 отжиманий\n15 приседаний',
  ),
  Workout(
    'Тренировка ног',
    'бег 15 минут\nпрыжки со скокалкой 10 минут\n15 приседа на одной ноге', 
  ),
];

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Workout? _selectedWorkout;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLargeScreen = size.shortestSide >= 600;

    if (isLargeScreen) {
      return Scaffold(
        appBar: AppBar(title: const Text('Тренировка')),
        body: Row(
          children: [
            Expanded(
              child: WorkoutList(
                selectedWorkout: _selectedWorkout,
                onWorkoutSelected: (workout) {
                  setState(() {
                    _selectedWorkout = workout;
                  });
                },
              ),
            ),
            Expanded(
              flex: 3,
              child: _selectedWorkout != null
                  ? WorkoutDetail(workout: _selectedWorkout!)
                  : const Center(child: Text('Выберите тренировку из списка')),
            ),
          ],
        ),
      );
    } else {
      return Scaffold(
        appBar: AppBar(title: const Text('Тренировка')),
        body: WorkoutList(
          onWorkoutSelected: (workout) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(workout: workout),
              ),
            );
          },
        ),
      );
    }
  }
}

class WorkoutList extends StatelessWidget {
  final Function(Workout) onWorkoutSelected;
  final Workout? selectedWorkout;

  const WorkoutList({
    super.key,
    required this.onWorkoutSelected,
    this.selectedWorkout,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: workouts.length,
      itemBuilder: (context, index) {
        final workout = workouts[index];
        return ListTile(
          title: Text(workout.name),
          selected: selectedWorkout == workout,
          onTap: () => onWorkoutSelected(workout),
        );
      },
    );
  }
}

class DetailScreen extends StatelessWidget {
  final Workout workout;

  const DetailScreen({super.key, required this.workout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(workout.name)),
      body: WorkoutDetail(workout: workout),
    );
  }
}

class WorkoutDetail extends StatelessWidget {
  final Workout workout;

  const WorkoutDetail({super.key, required this.workout});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            workout.name,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 10),
          Text(workout.description),
        ],
      ),
    );
  }
}