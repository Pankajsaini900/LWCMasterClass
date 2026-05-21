import LightningDatatable from 'lightning/datatable';
import statusPill from './statusPill.html';

export default class EmployeeCustomDatatable extends LightningDatatable {

    static customTypes = {
        statusPill: {
            template: statusPill,
            standardCellLayout: false,
            typeAttributes: ['status', 'statusClass']
        }
    };
}