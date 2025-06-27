/**
 * @description       : 
 * @author            : Yasmin Saleem
 * @group             : 
 * @last modified on  : 02-12-2023
 * @last modified by  : Yasmin Saleem
**/
import { LightningElement } from 'lwc';

export default class Looping extends LightningElement {
  carList = ["Ford", "Audi", "Maruti", "Hyundai", "Mercedes"]

  ceoList = [
    {
        id: 1,
        company: "Google",
        name :"Sundar Pichai"
    },
    {
        id: 2,
        company: "Apple",
        name :"Tim cook"  
    },
    {
        id: 3,
        company: "Facebook",
        name :"Mark Zuckerberg"
    },
    {
      id: 4,
      company: "Amazon",
      name :"Jeff Bezos"
    }


  ]
}