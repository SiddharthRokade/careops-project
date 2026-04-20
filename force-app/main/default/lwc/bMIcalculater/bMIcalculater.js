import { LightningElement } from 'lwc';

export default class BMIcalculater extends LightningElement {
  height; 
  weight;
  currentOutput;
  HandleHeight(event){
    this.height = event.target.value;
  }
  Handleweight(event){
    this.weight = event.target.value;
  }
  CalculateBMI(){
    if(this.height && this.weight){
     const heightInmeter = this.height/100;
      const BI = this.weight/(heightInmeter*heightInmeter);
      this.currentOutput = `The Body Mass index is = ${BI}`;
    }
    else{
      this.currentOutput = `Enter both the values `;
    }
  }
}