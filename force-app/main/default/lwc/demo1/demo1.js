import { LightningElement,api } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';


export default class Demo1 extends LightningElement {
    /*
    mytitle;

    connectedCallback(){
        var name = "pankaj saini";

        //window.alert("name "+name);

        if(this.mytitle == false){
            window.alert("Welcome to LWC"+ this.mytitle);
        }
        else{
            window.alert("title is not defined");
        }

    }*/
    /*
    mytitle = "Welcome to LWC";

    handleclick() {
        this.showToast(this.mytitle);
    }

    showToast(firstArgument) {
        const event = new ShowToastEvent({
            title: firstArgument,
            message:'want to display toast',
            variant: 'success',
            mode: 'dismissable'
        })
        this.dispatchEvent(event);
    }

    connectedCallback() {
        let variable= this.divisionfunction(10,2);
        window.alert(variable);
    }

    divisionfunction(firstArgument,secondArgument){
        return firstArgument/secondArgument;
    }
    */

    @api recordId ;
    @api Message = "this is public reactive property";

}