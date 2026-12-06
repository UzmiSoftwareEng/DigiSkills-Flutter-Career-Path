void main() {
  List<int> marks = [70, 80, 90, 45];

  // marks.forEach((num) {print(num);});

  marks.add(50);
  marks.addAll([30, 40]);
  marks.remove(90);
  marks.removeAt(0);
  marks.sort();
  marks.insert(3, 100);
  //marks.reversed;
  for (int num in marks) {
    print(num);
  }
}