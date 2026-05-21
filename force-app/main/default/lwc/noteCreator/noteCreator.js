import { LightningElement, api } from 'lwc';
import createNote from '@salesforce/apex/NoteController.createNote';

export default class CreateNoteLWC extends LightningElement {
    @api recordId; // Optional:  If linking to a record
    noteContent = '';
    error;

    handleContentChange(event) {
        this.noteContent = event.target.value;
    }

    handleCreate() {
        createNote({ title: this.noteTitle, content: this.noteContent, recordId: this.recordId })
            .then(result => {
                // Handle successful note creation (e.g., display a success message)
                this.error = undefined; // Clear any previous errors
                // Optionally, refresh the component or perform other actions
            })
            .catch(error => {
                this.error = error; // Store the error for display
                // Handle error
            });
    }
}