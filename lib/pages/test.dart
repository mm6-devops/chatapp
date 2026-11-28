int highestNumber(List<int> numbers) {
  if (numbers.isEmpty) {
    throw ArgumentError('List is empty');
  }

  int highest = numbers[0];

  for (final number in numbers) {
    if (number > highest) {
      highest = number;
    }
  }

  return highest;
}
