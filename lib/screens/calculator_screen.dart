import 'package:flutter/material.dart';
import '../utils/calculator_logic.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final CalculatorLogic calc = CalculatorLogic();

  // Style constants
  final Color bgColor = const Color(0xFF0D1114);
  final Color panelColor = const Color(0xFF121417);
  final Color buttonDark = const Color(0xFF32363D);
  final Color buttonDark2 = const Color(0xFF3B4047);
  final Color operatorColor = const Color(0xFFFFA100); // vibrant orange
  final double borderRadius = 18;

  void _onKeyTap(String key) {
    setState(() {
      if (RegExp(r'^[0-9]$').hasMatch(key) || key == '.') {
        calc.numClick(key);
      } else if (key == 'C') {
        calc.allClear();
      } else if (key == '⌫') {
        calc.delete();
      } else if (key == '+' || key == '-' || key == '×' || key == '÷') {
        calc.setOperator(key);
      } else if (key == '=') {
        calc.equals();
      }
    });
  }

  Widget buildButton(String label,
      {Color? color, Color? foreground, double height = 72, double width = 72, double fontSize = 26, BorderRadius? radius}) {
    color ??= buttonDark;
    foreground ??= Colors.white;
    radius ??= BorderRadius.circular(borderRadius);

    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: () => _onKeyTap(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: foreground,
          shape: RoundedRectangleBorder(borderRadius: radius),
          elevation: 2,
          shadowColor: Colors.black54,
          padding: const EdgeInsets.all(0),
        ),
        child: Center(
          child: Text(label, style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w600)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // For responsiveness, compute button sizes from screen width
    final w = MediaQuery.of(context).size.width;
    final padding = 20.0;
    final usable = w - padding * 2;
    final gap = 12.0;
    final btnWidth = (usable - gap * 3) / 4; // 4 columns
    final bigZeroWidth = btnWidth * 2 + gap;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        minimum: const EdgeInsets.all(18),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              children: [
                // Top card with rounded corners (display)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
                  decoration: BoxDecoration(
                    color: panelColor.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: Colors.white10),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.6), blurRadius: 14, offset: const Offset(0, 6))
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // small expression area (could show operator/first operand if you want)
                      const SizedBox(height: 6),
                      // big display
                      Padding(
                        padding: const EdgeInsets.only(top: 6, right: 4),
                        child: Text(
                          calc.display,
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontSize: 46,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Buttons grid
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    color: const Color(0xFF0E1114),
                    child: Column(
                      children: [
                        // First row: C, backspace, empty, divide
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            buildButton('C', color: buttonDark2, width: btnWidth * 2 + gap, fontSize: 22),
                            buildButton('⌫', color: buttonDark2, width: btnWidth, fontSize: 22),
                            buildButton('÷', color: operatorColor, width: btnWidth, foreground: Colors.white, fontSize: 26),
                          ],
                        ),
                        SizedBox(height: gap),
                        // Row: 7 8 9 ×
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            buildButton('7', color: buttonDark, width: btnWidth),
                            buildButton('8', color: buttonDark, width: btnWidth),
                            buildButton('9', color: buttonDark, width: btnWidth),
                            buildButton('×', color: operatorColor, width: btnWidth, foreground: Colors.white),
                          ],
                        ),
                        SizedBox(height: gap),
                        // Row: 4 5 6 -
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            buildButton('4', color: buttonDark, width: btnWidth),
                            buildButton('5', color: buttonDark, width: btnWidth),
                            buildButton('6', color: buttonDark, width: btnWidth),
                            buildButton('-', color: operatorColor, width: btnWidth, foreground: Colors.white),
                          ],
                        ),
                        SizedBox(height: gap),
                        // Row: 1 2 3 +
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            buildButton('1', color: buttonDark, width: btnWidth),
                            buildButton('2', color: buttonDark, width: btnWidth),
                            buildButton('3', color: buttonDark, width: btnWidth),
                            buildButton('+', color: operatorColor, width: btnWidth, foreground: Colors.white),
                          ],
                        ),
                        SizedBox(height: gap),
                        // Last row: 0 ., =
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            buildButton('0', color: buttonDark2, width: bigZeroWidth, fontSize: 22, radius: BorderRadius.circular(16)),
                            buildButton('.', color: buttonDark, width: btnWidth, fontSize: 26),
                            buildButton('=', color: operatorColor, width: btnWidth, foreground: Colors.white, fontSize: 28),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // optional footer / brand text
                Opacity(
                  opacity: 0.6,
                  child: Text('Calcara — Simple • Fast • Polished',
                      style: Theme.of(context).textTheme.bodySmall),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
