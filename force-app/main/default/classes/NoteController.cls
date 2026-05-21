public class NoteController {
    @AuraEnabled
    public static String createNote(String content, String recordId) {
        try {
            ContentNote note = new ContentNote();
            note.Title = 'someCompyName';
            note.Content = Blob.valueOf(content);
            insert note;

            if (recordId != null) {
                ContentDocumentLink link = new ContentDocumentLink();
                link.ContentDocumentId = note.Id;
                link.LinkedEntityId = recordId;
                link.Visibility = 'AllUsers';
                link.ShareType = 'V';
                insert link;
            }
            return note.Id; //Return the ContentNote Id
        } catch (Exception e) {
            //Handle the exception and throw it back to the LWC
            throw new AuraHandledException(e.getMessage());
        }
    }
}