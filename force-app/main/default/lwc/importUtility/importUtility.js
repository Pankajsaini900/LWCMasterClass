import { LightningElement } from 'lwc';
import MYLOGO from '@salesforce/resourceUrl/random_img';
import SHOWINPROD from '@salesforce/label/c.Show_In_Prod';
import RACTROUNDBORDER from '@salesforce/resourceUrl/ractroundBorder';
import USER_ID from '@salesforce/user/Id';
import HASPERMISSION from '@salesforce/userPermission/ViewSetup';
import DEVICEINFO from '@salesforce/client/formFactor';


export default class ImportUtility extends LightningElement {
    src = MYLOGO;
    lable = SHOWINPROD ;
    svgVactor = RACTROUNDBORDER;
    userid = USER_ID;
    deviceInfo = DEVICEINFO;
    
    get showInProd() {
        return this.lable === 'true' ? true : false;
    }

    get hasPermissionEnable() {
        console.log('user permission :- ' +HASPERMISSION);
        return HASPERMISSION;
    }
}