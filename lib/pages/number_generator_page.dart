import 'package:material_ui/material_ui.dart';
import 'package:numbergen/model/number_generator_model.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  late NumberGeneratorModel game;

  @override
  void initState() {
    super.initState();
    game = NumberGeneratorModel();
    game.addListener(updateUI);
  }

  void updateUI() {
    setState(() {});
  }

  @override
  void dispose() {
    game.removeListener(updateUI);
    game.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Number Generator'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Round
                Text(
                  'Round ${game.round} / 10',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 35),

                // Number Boxes
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    numberBox(game.number1, true),

                    numberBox(game.number2, false),
                  ],
                ),

                const SizedBox(height: 40),

                // Result
                const Text(
                  'Result',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                Text(
                  'Correct: ${game.correct}',
                  style: const TextStyle(fontSize: 20, color: Colors.green),
                ),

                const SizedBox(height: 15),

                Text(
                  'Incorrect: ${game.incorrect}',
                  style: const TextStyle(fontSize: 20, color: Colors.red),
                ),

                const SizedBox(height: 35),

                // Final Result
                if (game.gameOver)
                  Text(
                    game.result,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),

                const SizedBox(height: 25),

                // Reset Button
                SizedBox(
                  width: 150,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: game.resetGame,
                    child: const Text('Reset', style: TextStyle(fontSize: 18)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Clickable Number Box
  Widget numberBox(int number, bool isFirst) {
    return InkWell(
      onTap: game.gameOver
          ? null
          : () {
              game.checkAnswer(isFirst);
            },

      borderRadius: BorderRadius.circular(15),

      child: Container(
        height: 110,
        width: 110,
        alignment: Alignment.center,

        decoration: BoxDecoration(
          border: Border.all(color: Colors.blue, width: 2),
          borderRadius: BorderRadius.circular(15),
        ),

        child: Text(
          '$number',
          style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
