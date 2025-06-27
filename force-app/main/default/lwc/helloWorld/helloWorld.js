/**
 * @description       : 
 * @author            : Yasmin Saleem
 * @group             : 
 * @last modified on  : 02-12-2023
 * @last modified by  : Yasmin Saleem
**/
import { LightningElement, track} from 'lwc';

export default class HelloWorld extends LightningElement {
  title = "Lwc"
  changeHandler(event) {
    this.title = event.target.value;
  }
  @track address = {
    city: 'Melbourne',
    postcode: 3008,
    country: 'Australia'
  }
   @track userList = ["a","b","c"]

  trackhandler(event) {
    //this.address.city = { ...this.address, "city": event.target.value };
    this.address.city = event.target.value
    this.userList[0]="1"
  }

  users = ['mith', 'john', 'nik']
  num1 = 10
  num2 = 20

  get firstUser() {
    return this.users[0].toUpperCase()
  }

  get multiply() {
    return this.num1*this.num2
  }
}