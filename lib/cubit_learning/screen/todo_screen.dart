import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/todo_cubit.dart';
import '../cubit/todo_state.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bloc Widgets Demo')),

      // 1. BLOC LISTENER: side effects only, never rebuilds the child.
      //    listenWhen: only fire when the status actually CHANGES,
      //    so the snackbar is not shown twice for the same status.
      body: BlocListener<TodoCubit, TodoState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == TodoStatus.failure) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(
                content: Text(state.errorMessage ?? 'Something went wrong'),
                backgroundColor: Colors.red,
              ));
          }
        },
        child: Column(
          children: [
            const _CountHeader(),
            const _TapSection(),
            _buildInput(context),
            const Divider(),
            const Expanded(child: _TodoList()),
            const _StatusBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildInput(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'New to-do',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            // 2. CONTEXT.READ: gets the cubit ONCE, does not listen.
            //    Use it in callbacks (actions). Never use it to display data.
            onPressed: () {
              context.read<TodoCubit>().addTodo(_controller.text);
              _controller.clear();
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------
// 3. BLOC SELECTOR: rebuilds ONLY when the selected value changes.
//    Here it selects todoCount, so tapping the tap button
//    (which changes only tapCount) does NOT rebuild this widget.
// ---------------------------------------------------------------
class _CountHeader extends StatelessWidget {
  const _CountHeader();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<TodoCubit, TodoState, int>(
      selector: (state) => state.todoCount,
      builder: (context, count) {
        print('CountHeader rebuilt (BlocSelector)');
        return Container(
          width: double.infinity,
          color: Colors.blue.shade50,
          padding: const EdgeInsets.all(12),
          child: Text('You have $count to-dos',
              style: const TextStyle(fontSize: 18)),
        );
      },
    );
  }
}

// ---------------------------------------------------------------
// 4. CONTEXT.SELECT and CONTEXT.WATCH
//    select: watches ONE value, rebuilds only when it changes.
//    watch: watches the WHOLE state, rebuilds on every change.
// ---------------------------------------------------------------
class _TapSection extends StatelessWidget {
  const _TapSection();

  @override
  Widget build(BuildContext context) {
    // select: this widget rebuilds ONLY when tapCount changes
    final taps = context.select((TodoCubit c) => c.state.tapCount);
    print('TapSection rebuilt (context.select)');

    return Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Taps: $taps'),
          // watch: rebuilds on EVERY state change. Broad, use sparingly.
          Text('Status: ${context.watch<TodoCubit>().state.status.name}'),
          OutlinedButton(
            onPressed: () => context.read<TodoCubit>().tap(),
            child: const Text('Tap'),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------
// 5. BLOC BUILDER with buildWhen
//    Draws the list. buildWhen: rebuild only when the todos list
//    changed, ignoring tapCount and status changes.
// ---------------------------------------------------------------
class _TodoList extends StatelessWidget {
  const _TodoList();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TodoCubit, TodoState>(
      buildWhen: (previous, current) => previous.todos != current.todos,
      builder: (context, state) {
        print('TodoList rebuilt (BlocBuilder + buildWhen)');
        if (state.todos.isEmpty) {
          return const Center(child: Text('No to-dos yet'));
        }
        return ListView.builder(
          itemCount: state.todos.length,
          itemBuilder: (context, index) => ListTile(
            title: Text(state.todos[index]),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => context.read<TodoCubit>().removeTodo(index),
            ),
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------
// 6. BLOC CONSUMER: builder AND listener in one widget.
//    The listener shows a snackbar on success; the builder draws
//    a loading or ready message at the bottom.
// ---------------------------------------------------------------
class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TodoCubit, TodoState>(
      listenWhen: (previous, current) =>
      current.todoCount > previous.todoCount, // only when item ADDED
      listener: (context, state) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(const SnackBar(
            content: Text('To-do added'),
            duration: Duration(milliseconds: 800),
          ));
      },
      buildWhen: (previous, current) => previous.status != current.status,
      builder: (context, state) {
        print('StatusBar rebuilt (BlocConsumer)');
        if (state.status == TodoStatus.loading) {
          return const LinearProgressIndicator();
        }
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(8),
          color: Colors.green.shade50,
          child: Text('Status: ${state.status.name}'),
        );
      },
    );
  }
}