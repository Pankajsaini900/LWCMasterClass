import { LightningElement, wire } from 'lwc';
import { IsConsoleNavigation, getFocusedTabInfo, setTabHighlighted } from 'lightning/platformWorkspaceApi';
import { openTab } from 'lightning/platformWorkspaceApi';


export default class WorkSpaceAPI extends LightningElement {

    @wire(IsConsoleNavigation) isConsoleNavigation;
    

    async onToggleHighlightTab(event) {

        try {
            await openTab({
                pageReference: {
                    type: 'standard__objectPage',
                    attributes: {
                        objectApiName: 'Account',
                        actionName: 'list'
                    }
                },
                label: 'Accounts List',
                focus: true
            });
        } catch (error) {
            console.error('Error opening tab:', error);
        }
    }

    async handleRowAction(event) {
        const actionName = event.detail.action.name;
        const row = event.detail.row;

        if (actionName === 'view_record') {
            await openSubtab(this.enclosingTabId, {
                pageReference: {
                    type: 'standard__recordPage',
                    attributes: {
                        recordId: row.Id, // The ID of the clicked record
                        actionName: 'view',
                    },
                },
                focus: true, // Focus on the new subtab
                label: row.Name, // Set the subtab label
            });
        }
    }
}