import { LightningElement, wire } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import fetchTaskBySubject from '@salesforce/apex/TaskController.fetchTaskBySubject';

export default class SearchTaskBySubject extends LightningElement {
    firstTemplete = false;
    secTemplete = true;
    taskList;
    taskSubject;
    errorMessage;
    /*@wire(fetchTaskBySubject , {subjectName : '$taskSubject'}) 
    getTask({ data, error }) {
        if (data) {
            this.taskList = data;

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Tasks loaded successfully!',
                    variant: 'success'
                })
            );
        } else if (error) {
            let message = 'Unknown error';
            if (Array.isArray(error.body)) {
                message = error.body.map(e => e.message).join(', ');
            } else if (error.body && typeof error.body.message === 'string') {
                message = error.body.message;
            }

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error loading tasks',
                    message: message,
                    variant: 'error'
                })
            );
        }
    }*/

    handelSubjectChange(event) {
        this.taskSubject = event.target.value;  
    }

    searchTask() {
    console.clear();
    fetchTaskBySubject({ subjectName: this.taskSubject })
        .then(result => {
            this.taskList = result;
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Tasks loaded successfully!',
                    variant: 'success'
                })
            );
        })
        .catch(error => {
            this.errorMessage = error.body ? error.body.message : error.message;

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error loading tasks',
                    message: this.errorMessage,
                    variant: 'error'
                })
            );
        });
}

}