class Car{
     int speed;
     double fuel;
     String name;
     late String model;
     static String company = "Honda";

  Car.withOutModel(this.speed , this.fuel , this.name);
  Car(this.speed , this.fuel , this.name , this.model);

  double checkRemainingFuel() {
    return fuel;
  }

    int checkSpeed() {
      return speed;
  }

    String carName() {
      return name;
  }

    void addFuel(double addedFuel){
    fuel = fuel + addedFuel;

  }
  void showAllState(){
    print("My car name = $name");
    print("My car current speed = $speed");
    print("My car fuel capacity = $fuel");
    print("My car model year = $model");
    }
  }