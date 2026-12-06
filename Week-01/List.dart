void main(){
  List<int> numbers = [25 , 34 , 55 , 66];
  //List<String> names = ["Sana" , "Faisal"];

  numbers.add(80);
  numbers.add(17);
  int fail = 0;

  for (int i = 0 ; i < numbers.length ; i++){
    if(numbers[i] > 33){
      print("Marks = ${numbers[i]} status = Passed");
    }else{
      fail++;
      print("Marks = ${numbers[i]} status = Failed");
    }
   }

   int max = numbers[0];
  for(int i = 0 ;i < numbers.length ; i++){
    if(max < numbers[i]){
      max = numbers[i];
    }
  }
  print("1st position = $max marks");
  print("Failed students = $fail");
  print("Passed students = ${numbers.length - fail}");
}