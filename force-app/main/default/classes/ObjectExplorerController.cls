public class ObjectExplorerController {
    public String objectName {get;set;}
    
    public static void getContentAsPDFAndSave(){
    	Pagereference p = new Pagereference('/003dM000004NZxGQAW/p');
        Pagereference p2 = new Pagereference('/003dM000004NZxGQAW/p');
        Blob b1 = p.getContentAsPDF();
        Blob b2 = p2.getContentAsPDF();
		String combinedDataAsHex = EncodingUtil.convertToHex(b1) + EncodingUtil.convertToHex(b2);
        ContentVersion cv = new ContentVersion(
            Title='My File After PDF 2', 
            PathOnClient ='SampleTitle.pdf',
            VersionData = EncodingUtil.convertFromHex(combinedDataAsHex) , 
            origin = 'H'
        );
        insert cv;
    }
}