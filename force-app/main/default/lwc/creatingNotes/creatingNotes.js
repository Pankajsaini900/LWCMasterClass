import { api,track, LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import createNote from '@salesforce/apex/CreatingNotesController.createNote';
import LightningAlert from 'lightning/alert';

export default class CreatingNotes extends LightningElement {
    noteContent;
    @track NoteContentArray = [];
    @api recordId;
    connectedCallback(){
        var note = '';
        this.NoteContentArray.push(note);
    }

    handleTypedNotes(event) {
        this.noteContent = event.target.value;
    }

    handleCreate() {
        console.log('noteContent: ' + this.noteContent);
        createNote({ recordId: this.recordId, noteContent: this.noteContent })
            .then(() => {
                this.showToastMessage('Success', 'Note created successfully', 'success');
            })
            .catch(error => {
                this.showToastMessage('Error', error.body ? error.body.message : error.message, 'error');
            });
    }

    handleAddNote() {
        var note = '';
        this.NoteContentArray.push(note);
        // LightningAlert.open({
        //     message: 'this is the alert message',
        //     theme: 'error', 
        //     label: 'Error!',
        // });


        /*console.log('container' + container);
        console.log('newInput' + newInput);

        newInput.setAttribute("type", "text");
        newInput.setAttribute("placeholder", "Enter your text here...");
        newInput.setAttribute("id", "dynamicInput");

        container.appendChild(newInput);*/
    }

    showToastMessage(title, message, variant) {
        const evt = new ShowToastEvent({
            title: title,
            message: message,
            variant: variant,
        });
        this.dispatchEvent(evt);
    }
}