import { LightningElement } from 'lwc';

export default class LiveForm extends LightningElement {
//     val = 0;
//     lableEmoji = "✊";
//     formData = {
//         fullName: '',
//         email: '',
//         message: '',
//     };

//     handleClick() {
//         const inputFields = this.template.querySelectorAll('lightning-input');

//         inputFields.forEach(input => {
//             const name = input.name;
//             const value = input.value;

//             this.formData = {
//                 ...this.formData,
//                 [name]: value
//             };
//         });
//     }

//     handelLable(event) {
//             this.val = event.detail.value;

//             if (this.val <= 2) {
//                 this.lableEmoji = '😐';
//             } else if (this.val <= 4) {
//                 this.lableEmoji = '🙂';
//             } else if (this.val <= 6) {
//                 this.lableEmoji = '😊';
//             } else if (this.val <= 8) {
//                 this.lableEmoji = '😄';
//             } else {
//                 this.lableEmoji = '😍';
//             }
//     }   
// }
    inputValue = '';

    handleInputChange(event) {

        this.inputValue = event.target.value;

    }

    
}