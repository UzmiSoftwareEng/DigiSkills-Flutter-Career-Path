void main(){
    printMessage();
    printMessage();
    printMessage();
    printMessage();
    double s1= percentage(1100 , 800);
    percentage(1100 , 1000);
    percentage(1100 , 900);
    print("Data in main function $s1");
    int n1 = add(100 , 200);
    int n2 = add(300 , 200);
    print(add(n1 , n2));
}

  int add (int num1 , int num2){
  return num1 + num2;
  }
  void printMessage () {
     print("Hello World!!!");
  }

  double percentage(double total , double obtained) {
    int x = 1100;
    double result = obtained/total * 100;
    return result;
  }