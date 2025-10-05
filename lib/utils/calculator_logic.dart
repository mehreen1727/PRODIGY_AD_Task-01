// lib/utils/calculator_logic.dart
class CalculatorLogic {
  String _display = '0';
  String? _firstOperand;
  String? _operator;
  bool _waitingForSecondOperand = false;

  String get display => _display;

  /// New public getter: returns a short expression to show when an operator is active.
  /// Example: if user typed 8 then pressed +, this returns '8 +' so the UI can show it.
  String get expression {
    if (_operator != null && _firstOperand != null && _waitingForSecondOperand) {
      return '$_firstOperand $_operator';
    }
    return '';
  }

  // Helper: convert string double to trimmed string (no trailing .0)
  static String _formatDouble(double v) {
    if (v.isInfinite) return '∞';
    if (v.isNaN) return 'Error';
    final s = v.toString();
    if (s.contains('.') && s.endsWith('0')) {
      var trimmed = s;
      while (trimmed.contains('.') && (trimmed.endsWith('0') || trimmed.endsWith('.'))) {
        if (trimmed.endsWith('0')) {
          trimmed = trimmed.substring(0, trimmed.length - 1);
        } else if (trimmed.endsWith('.')) {
          trimmed = trimmed.substring(0, trimmed.length - 1);
          break;
        }
      }
      return trimmed;
    }
    return s;
  }

  void numClick(String num) {
    if (_waitingForSecondOperand) {
      // start fresh for second operand
      _display = (num == '.') ? '0.' : num;
      _waitingForSecondOperand = false;
    } else {
      if (_display == '0' && num != '.') {
        _display = num;
      } else if (num == '.' && _display.contains('.')) {
        // ignore extra dot
        return;
      } else {
        _display = _display + num;
      }
    }
  }

  void allClear() {
    _display = '0';
    _firstOperand = null;
    _operator = null;
    _waitingForSecondOperand = false;
  }

  void delete() {
    if (_waitingForSecondOperand) {
      // if waiting, deleting should clear display to 0
      _display = '0';
      _waitingForSecondOperand = false;
      return;
    }
    if (_display.length <= 1) {
      _display = '0';
    } else {
      _display = _display.substring(0, _display.length - 1);
    }
  }

  void setOperator(String op) {
    // If there is already an operator and user presses another operator without entering second operand,
    // simply update the operator.
    if (_operator != null && _waitingForSecondOperand) {
      _operator = op;
      return;
    }

    if (_firstOperand == null) {
      _firstOperand = _display;
    } else if (_operator != null) {
      // compute intermediate result
      final res = _compute();
      _firstOperand = res;
      _display = res;
    }

    _operator = op;
    _waitingForSecondOperand = true;
  }

  void equals() {
    if (_operator == null || _firstOperand == null) {
      return; // nothing to do
    }
    final res = _compute();
    _display = res;
    // reset for next input: show result as firstOperand
    _firstOperand = null;
    _operator = null;
    _waitingForSecondOperand = false;
  }

  String _compute() {
    final a = double.tryParse(_firstOperand ?? '0') ?? 0.0;
    final b = double.tryParse(_display) ?? 0.0;
    double result;

    switch (_operator) {
      case '+':
        result = a + b;
        break;
      case '-':
        result = a - b;
        break;
      case '×':
      case '*':
        result = a * b;
        break;
      case '÷':
      case '/':
        if (b == 0) {
          return 'Error'; // divide by zero
        }
        result = a / b;
        break;
      default:
        result = b;
    }

    return _formatDouble(result);
  }

  // Expose a quick helper to handle +/- if you want later
  void toggleSign() {
    if (_display == '0') return;
    if (_display.startsWith('-')) {
      _display = _display.substring(1);
    } else {
      _display = '-$_display';
    }
  }
}

// class CalculatorLogic {
//   String _display = '0';
//   String? _firstOperand;
//   String? _operator;
//   bool _waitingForSecondOperand = false;
//
//   String get display => _display;
//
//   // Helper: convert string double to trimmed string (no trailing .0)
//   static String _formatDouble(double v) {
//     if (v.isInfinite) return '∞';
//     if (v.isNaN) return 'Error';
//     final s = v.toString();
//     if (s.contains('.') && s.endsWith('0')) {
//       // trim trailing zeros
//       var trimmed = s;
//       while (trimmed.contains('.') && (trimmed.endsWith('0') || trimmed.endsWith('.'))) {
//         if (trimmed.endsWith('0')) {
//           trimmed = trimmed.substring(0, trimmed.length - 1);
//         } else if (trimmed.endsWith('.')) {
//           trimmed = trimmed.substring(0, trimmed.length - 1);
//           break;
//         }
//       }
//       return trimmed;
//     }
//     return s;
//   }
//
//   void numClick(String num) {
//     if (_waitingForSecondOperand) {
//       // start fresh for second operand
//       _display = (num == '.') ? '0.' : num;
//       _waitingForSecondOperand = false;
//     } else {
//       if (_display == '0' && num != '.') {
//         _display = num;
//       } else if (num == '.' && _display.contains('.')) {
//         // ignore extra dot
//         return;
//       } else {
//         _display = _display + num;
//       }
//     }
//   }
//
//   void allClear() {
//     _display = '0';
//     _firstOperand = null;
//     _operator = null;
//     _waitingForSecondOperand = false;
//   }
//
//   void delete() {
//     if (_waitingForSecondOperand) {
//       // if waiting, deleting should clear display to 0
//       _display = '0';
//       _waitingForSecondOperand = false;
//       return;
//     }
//     if (_display.length <= 1) {
//       _display = '0';
//     } else {
//       _display = _display.substring(0, _display.length - 1);
//     }
//   }
//
//   void setOperator(String op) {
//     // If there is already an operator and user presses another operator without entering second operand,
//     // simply update the operator.
//     if (_operator != null && _waitingForSecondOperand) {
//       _operator = op;
//       return;
//     }
//
//     if (_firstOperand == null) {
//       _firstOperand = _display;
//     } else if (_operator != null) {
//       // compute intermediate result
//       final res = _compute();
//       _firstOperand = res;
//       _display = res;
//     }
//
//     _operator = op;
//     _waitingForSecondOperand = true;
//   }
//
//   void equals() {
//     if (_operator == null || _firstOperand == null) {
//       return; // nothing to do
//     }
//     final res = _compute();
//     _display = res;
//     // reset for next input: show result as firstOperand
//     _firstOperand = null;
//     _operator = null;
//     _waitingForSecondOperand = false;
//   }
//
//   String _compute() {
//     final a = double.tryParse(_firstOperand ?? '0') ?? 0.0;
//     final b = double.tryParse(_display) ?? 0.0;
//     double result;
//
//     switch (_operator) {
//       case '+':
//         result = a + b;
//         break;
//       case '-':
//         result = a - b;
//         break;
//       case '×':
//       case '*':
//         result = a * b;
//         break;
//       case '÷':
//       case '/':
//         if (b == 0) {
//           return 'Error'; // divide by zero
//         }
//         result = a / b;
//         break;
//       default:
//         result = b;
//     }
//
//     return _formatDouble(result);
//   }
//
//   // Expose a quick helper to handle +/- if you want later
//   void toggleSign() {
//     if (_display == '0') return;
//     if (_display.startsWith('-')) {
//       _display = _display.substring(1);
//     } else {
//       _display = '-$_display';
//     }
//   }
// }