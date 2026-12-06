void main() {
  List<int> nums = [10, 20, 30, 40];

  bool f = searchNumber(nums, 33 , studentCP: 50);

  print(f);
}

bool searchNumber(List<int> numbers, int toBeSearched
    , {int? studentCP}) {
  int found = 0;

  for (int n in numbers) {
    if (n == toBeSearched) {
      found = 1;
      break;
    }
  }

  if (found == 1) {
    return true;
  } else {
    return false;
  }
}