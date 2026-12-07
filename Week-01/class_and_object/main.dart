import 'car.dart';

void main(){
  Car c1 = new Car(90 , 5.8 , "Honda Civic" , "2026");
  Car c2 = Car(80 , 8.9 , "BMW" , "2026");
  c1.addFuel(5.5);
  //c2.showAllState();

  if(c1.speed > c2.speed){
    c1.showAllState();
  }else{
    c2.showAllState();
  }
}