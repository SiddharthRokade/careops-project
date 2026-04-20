import { LightningElement } from 'lwc';

export default class AreaOfShapes extends LightningElement {
  currentOutput;
  side;
  height;
  width;

  HandleSide(event){
    this.side = event.target.value;
  }
  HandleHeight(event){
    this.height =event.target.value;
  }
  HandleWidth(event){
    this.width = event.target.value;
  }
   CalculateSqArea(){
    if(this.side){
      const Sqarea = this.side*this.side;
      this.currentOutput = `Area of Square = ${Sqarea}`;
    }else{
      this.currentOutput= ' Enter the value of side '
    }
   }
   CalculateRecArea(){
    if(this.height && this.width ){
      const recArea = this.height * this.width;
      this.currentOutput = `Area of rectangle is ${recArea}`;
    }
    else{
      this.currentOutput = ' enter value of height and width ';
    }
   }
}