import { LightningElement ,api } from 'lwc';

export default class VariableUnderstanding extends LightningElement {
    // private variable
    memberName = 'Pankaj Saini';
    mybookcollation = ['java', 'c', 'javascript', 'python', 'php', 'sql', 'html', 'css', 'bootstrap', 'lwc', 'visualforce', 'force.com', 'salesforce'];

    // connectedCallback() {
    //     console.log(typeof(this.mybookcollation)); // Output: 'object'
    //     console.log(Array.isArray(this.mybookcollation)); // Output: true
    // }

    @api myInfo 

    @api secondMemberName = '##....';
}