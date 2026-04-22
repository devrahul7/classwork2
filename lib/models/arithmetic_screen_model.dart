class ArithmeticScreenModel {

double firstNum;
double secondNum;

ArithmeticScreenModel({required this.firstNum,required this.secondNum});

double add(){
  return firstNum + secondNum;
}

double subtract(){
  return firstNum - secondNum;
}

double multiplication(){
  return firstNum *secondNum;
}

double divide(){
  return firstNum / secondNum;
}

double modulus(){
  return firstNum %secondNum;
}



  
}