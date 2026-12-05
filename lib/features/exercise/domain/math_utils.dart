class MathUtils {
  static List<int> getDivisors(int number) {
    if (number <= 0 || number > 999) {
      throw ArgumentError('O número deve estar entre 1 e 999.');
    }

    final List<int> divisors = [];

    for (int i = 1; i * i <= number; i++) {
      if (number % i == 0) {
        divisors.add(i);

        final int pairedDivisor = number ~/ i;

        // Evita adicionar o mesmo divisor duas vezes (raiz quadrada).
        if (pairedDivisor != i) {
          divisors.add(pairedDivisor);
        }
      }
    }

    divisors.sort();

    return divisors;
  }
}
