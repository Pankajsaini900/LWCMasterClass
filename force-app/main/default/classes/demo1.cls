public class demo1 {
    // public List<id> fieldsId = new List<Id>{'005dM000001HswIQAS','001dM00002OvoxLQAR','005dM000001HswIQAS'};
    
    public static void getrefrence(String objectApiName , List<String> fieldApiNames) {
        
        Schema.DescribeSObjectResult objDesc = Schema.getGlobalDescribe().get(objectApiName).getDescribe();
        system.debug(objDesc);
        
        for(String fieldName : fieldApiNames){
            if(objDesc.fields.getMap().containsKey(fieldName)){
                Schema.DescribeFieldResult fieldDesc = objDesc.fields.getMap().get(fieldName).getDescribe();
                
                if(fieldDesc.getType() == Schema.DisplayType.REFERENCE){
                    System.debug(fieldName + ' --> Reference Field, References: ' + fieldDesc.getReferenceTo());
                } else {
                    System.debug(fieldName + ' --> Not a Reference Field (Type: ' + fieldDesc.getType() + ')');
                }
            } else {
                System.debug(fieldName + ' --> Field does not exist on ' + objectApiName);
            }                    
        } 
    }
}






























/*public class demo1 {
public static void getPageLayout(){
List<String> componentNameList = new List<String>{'Contact-testMetadataPageLayout'};
List<Metadata.Metadata> components = Metadata.Operations.retrieve(Metadata.MetadataType.Layout, componentNameList);

System.debug(' 1 '+componentNameList);
System.debug(' 2 '+components);

Metadata.Layout layout = (Metadata.Layout) components.get(0);

for (Metadata.LayoutSection section : layout.layoutSections) {
System.debug('Section Label: ' + section.label);
for (Metadata.LayoutColumn column : section.layoutColumns) {
if (column.layoutItems != null) {
for (Metadata.LayoutItem item : column.layoutItems) {
System.debug('Field Name: ' + item.field); 
}
}
}
}
System.debug(layout);

}
}


public class Demo1 {
public static void getPageLayout() {
List<String> componentNameList = new List<String>{'Contact-testMetadataPageLayout'};
List<Metadata.Metadata> components = Metadata.Operations.retrieve(
Metadata.MetadataType.Layout, 
componentNameList
);

Metadata.Layout layout = (Metadata.Layout) components.get(0);

for (Metadata.LayoutSection section : layout.layoutSections) {
System.debug('Section Label: ' + section.label);
System.debug('Section Style: ' + section.style); 

for (Metadata.LayoutColumn column : section.layoutColumns) {
if (column.layoutItems != null) {
for (Metadata.LayoutItem item : column.layoutItems) {
System.debug('Field Name: ' + item.field);
}
}
}
}
}
}
/*
public class Demo1 {
public static void getPageLayout() {
// Step 1: Layout name must be API Name from Setup → Object → Page Layout
List<String> componentNameList = new List<String>{'Contact-testMetadataPageLayout'};

// Step 2: Retrieve layout metadata
List<Metadata.Metadata> components = Metadata.Operations.retrieve(
Metadata.MetadataType.Layout, 
componentNameList
);

Metadata.Layout layout = (Metadata.Layout) components.get(0);

// Step 3: Loop through sections in order
for (Metadata.LayoutSection section : layout.layoutSections) {

System.debug('=== Section: ' + section.label + ' | Style: ' + section.style + ' ===');

// Step 4: Loop through columns in each section
for (Metadata.LayoutColumn column : section.layoutColumns) {

// Step 5: Loop through items in each column
if (column.layoutItems != null) {
for (Metadata.LayoutItem item : column.layoutItems) {
if (item.field != null) {
System.debug('Field: ' + item.field); // Field API Name
} else if (item.customLink != null) {
System.debug('Custom Link: ' + item.customLink);
}
}
}
}
}
}
}
/*
* public class PDF_MultipalRecordsController {
public class SectionWrapper {
public String label;
public String style;
public List<String> fields = new List<String>();
}

@AuraEnabled
public static List<SectionWrapper> getPageLayoutData(String layoutName) {
List<SectionWrapper> sectionList = new List<SectionWrapper>();

List<String> componentNameList = new List<String>{ layoutName };
List<Metadata.Metadata> components = Metadata.Operations.retrieve(
Metadata.MetadataType.Layout, 
componentNameList
);

Metadata.Layout layout = (Metadata.Layout) components.get(0);

for (Metadata.LayoutSection section : layout.layoutSections) {
SectionWrapper sw = new SectionWrapper();
sw.label = section.label;
sw.style = String.valueOf(section.style);

for (Metadata.LayoutColumn column : section.layoutColumns) {
if (column.layoutItems != null) {
for (Metadata.LayoutItem item : column.layoutItems) {
if (item.field != null) {
sw.fields.add(item.field);
} else if (item.customLink != null) {
sw.fields.add('Custom Link: ' + item.customLink);
}
}
}
}
sectionList.add(sw);
}
return sectionList;
}
}

==============
<apex:page controller="PDF_MultipalRecordsController" renderAs="pdf">
<apex:form>
<apex:pageBlock title="Page Layout View">
<apex:pageBlockSection columns="1">
<apex:repeat value="{!getPageLayoutData('Contact-testMetadataPageLayout')}" var="sec">

<h3 style="margin-top:15px; color:#2E86C1;">
{!sec.label} 
<small style="color:gray;">({!sec.style})</small>
</h3>
<table border="1" cellpadding="5" cellspacing="0" style="border-collapse:collapse; width:100%;">
<tr style="background:#f4f4f4; font-weight:bold;">
<th>Field API Name</th>
</tr>
<apex:repeat value="{!sec.fields}" var="fld">
<tr>
<td>{!fld}</td>
</tr>
</apex:repeat>
</table>
</apex:repeat>
</apex:pageBlockSection>
</apex:pageBlock>
</apex:form>
</apex:page>
=============*/