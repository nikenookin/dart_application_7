// Задание A: класс Card с запретом отрицательного начального баланса и пополнения
// Задание B: метод pay(int sum), который списывает деньги только если их хватает
class Card {
  int _balance;

  Card(int initialBalance) : _balance = 0 {
    _validateAmount(initialBalance, 'Начальный баланс');
    _balance = initialBalance;
  }

  int get balance => _balance;

  void deposit(int sum) {
    _validateAmount(sum, 'Сумма пополнения');
    _balance += sum;
  }

  // Задание B
  bool pay(int sum) {
    _validateAmount(sum, 'Сумма списания');
    if (_balance < sum) {
      return false;
    }
    _balance -= sum;
    return true;
  }

  void _validateAmount(int amount, String fieldName) {
    if (amount < 0) {
      throw ArgumentError('$fieldName не может быть отрицательным: $amount');
    }
  }
}

// Задание C: класс Student с закрытым полем _mark и методом setMark (оценки от 2 до 5)
class Student {
  int _mark = 2;

  int get mark => _mark;

  void setMark(int value) {
    if (value < 2 || value > 5) {
      throw ArgumentError('Оценка должна быть в диапазоне от 2 до 5, получено: $value');
    }
    _mark = value;
  }
}

void main() {
  // Задание A: проверка запрета отрицательных сумм
  try {
    Card(-100);
    print('Задание A: ошибка — отрицательный баланс принят');
  } on ArgumentError catch (e) {
    print('Задание A: OK (${e.message})');
  }

  final card = Card(500);

  try {
    card.deposit(-50);
    print('Задание A: ошибка — отрицательное пополнение принято');
  } on ArgumentError catch (e) {
    print('Задание A: OK (${e.message})');
  }

  // Задание B: проверка списания средств
  final okPayment = card.pay(300);
  print('Задание B: списание 300 -> $okPayment, баланс: ${card.balance}');

  final failPayment = card.pay(1000);
  print('Задание B: списание 1000 -> $failPayment, баланс: ${card.balance}');

  // Задание C: проверка закрытого поля _mark и setMark
  final student = Student();
  student.setMark(5);
  print('Задание C: OK, оценка = ${student.mark}');

  try {
    student.setMark(1);
    print('Задание C: ошибка — оценка 1 принята');
  } on ArgumentError catch (e) {
    print('Задание C: OK (${e.message})');
  }

  try {
    student.setMark(6);
    print('Задание C: ошибка — оценка 6 принята');
  } on ArgumentError catch (e) {
    print('Задание C: OK (${e.message})');
  }
}