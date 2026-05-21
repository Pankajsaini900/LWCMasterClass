import LightningDatatable from 'lightning/datatable';
import contactInfo from './contactInfo.html';

export default class MyCustomDatatable extends LightningDatatable {
    static customTypes = {
        contactInfoType: {
            template: contactInfo,
            standardCellLayout: true,
            typeAttributes: ['name', 'info']
        }
    };
}