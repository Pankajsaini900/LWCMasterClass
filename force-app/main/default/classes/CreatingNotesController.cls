public with sharing class CreatingNotesController {
    @AuraEnabled
    public static void createNote(Id recordId , String noteContent){
        try {
            ContentNote cn = new ContentNote();
            cn.Title = 'Quick Note';
            cn.Content = Blob.valueOf(noteContent.escapeHTML4());
            insert cn;

            ContentDocumentLink cdl = new ContentDocumentLink();
            cdl.ContentDocumentId = cn.Id;
            cdl.LinkedEntityId = recordId;
            cdl.ShareType = 'V';
            cdl.Visibility = 'AllUsers';
            insert cdl;

        } catch (Exception e) {
            throw new AuraHandledException('Error creating note: ' + e.getMessage());
        }
    }
}