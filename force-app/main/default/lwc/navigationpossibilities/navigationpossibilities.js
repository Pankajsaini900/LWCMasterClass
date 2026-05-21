import { LightningElement } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';

export default class Navigationpossibilities extends NavigationMixin(LightningElement) {
    handleRecordPage(){
        this[NavigationMixin.Navigate]({
            type:'standard__recordPage',
            attributes: {
                recordId: '001dM00002W3DlFQAV',
                objectAPIName: 'Account',
                actionName: 'view'
            }
        })
    }

    handleWebPage(){
        this[NavigationMixin.Navigate]({
            type:'standard__webPage',
            attributes: {
                url: 'https://i.pinimg.com/736x/a6/be/ef/a6beef75ba3c87a809f4f971e0b27ebc.jpg'
            }
        })
    }

    handleCustomTab(){
        this[NavigationMixin.Navigate]({
            type:'standard__navItemPage',
            attributes: {
                apiName:'contactpage'
            }
        })
    }

    handleListView(){
        this[NavigationMixin.Navigate]({
            type:'standard__objectPage',
            attributes: {
                objectApiName: 'Account',
                actionName: 'list'
            },
            state: {
                filterName: 'All_Account_with_Name_Orbinius', 
            },
        });
    }
}