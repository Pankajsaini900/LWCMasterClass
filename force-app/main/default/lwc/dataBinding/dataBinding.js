import { LightningElement } from 'lwc';

export default class DataBinding extends LightningElement {
    subscriberName = 'Pankaj Saini';
    subScor = 9;
    todayTime = new Date().toLocaleTimeString();
    totalWatchTimeIs = 300 * 10;

    buttonLabel = 'Submit!!'; 

    handleClick(event) {
        this.buttonLabel = 'Cancel'; 
        console.log('event target '+ typeof (event.target));
        console.log('event target value' + event.target.value);
    }

    // handelonclick(event) {
    //     console.log('event target '+ typeof (event.target));
    //     console.log('event target value' + event.target.value);
    // }

    handelOnChange(event) {
        console.log(':-------- '+event.target);
        console.log('event target :- '+ typeof (event.target));
        console.log('event target value:- ' + event.target.value);
    }
}