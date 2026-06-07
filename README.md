# Venus Doc Customization by Output Type Demo

This is a sample project showing how to customize the FreeMarker document generation based on the active output handler type (`docType`) using the [Fugerit Venus Doc](https://github.com/fugerit-org/fj-doc) framework.

This project was initialized using the [fj-doc-maven-plugin:init goal](https://venusdocs.fugerit.org/guide/#maven-plugin-goal-init) with the following command:

```bash
mvn org.fugerit.java:fj-doc-maven-plugin:8.18.4:init \
  -DgroupId=org.fugerit.java.demo \
  -DartifactId=venus-sample-customize-by-handler \
  -DaddJacoco=true -DaddFormatting=true -DwithCI=github \
  -Dextensions=base,freemarker,mod-fop,mod-poi,mod-opencsv,mod-openpdf-ext
```

## How it works

### 1. Context Enrichment (Java)
To allow FreeMarker templates to know which output handler type is currently executing, we inject the handler's type into the `DocProcessContext` before processing.

In `DocHelper.java`:
```java
public DocProcessData fullProcessCustom(String chainId, DocProcessContext context, String handlerId, OutputStream os) throws Exception {
    DocTypeHandler handler = this.docProcessConfig.getFacade().findHandlerRequired(handlerId);
    
    // Inject handler info to make it accessible inside FreeMarker template
    context.setAttribute("handlerId", handlerId);
    context.withDocType(handler.getType());
    
    return this.docProcessConfig.fullProcess(chainId, context, handler, DocOutput.newOutput(os));
}
```

### 2. FreeMarker Template Customization (FTL)
Inside the template, you can define helper booleans or branch conditionally using the injected `docType` variable:

In `document.ftl`:
```ftl
<#assign isPdf = (docType?? && docType == 'pdf')>
<#assign isExcel = (docType?? && (docType == 'xlsx' || docType == 'xls'))>
<#assign isHtml = (docType?? && docType == 'html')>
<#assign isCsv = (docType?? && docType == 'csv')>
<#assign isMarkdown = (docType?? && docType == 'md')>

<metadata>
    <#if isPdf>
    <!-- Custom PDF-specific configuration: page margins and footers -->
    <info name="margins">15;15;20;25</info>
    <footer-ext>
        <para align="right">${r"${currentPage}"} / ${r"${pageCount}"}</para>
    </footer-ext>
    <#elseif isExcel>
    <!-- Excel-specific settings: map data-table to sheet print configuration -->
    <info name="excel-table-id">data-table=People List</info>
    <#elseif isCsv>
    <!-- CSV-specific settings -->
    <info name="csv-table-id">data-table</info>
    </#if>
</metadata>
```

You can then customize titles, paragraph styling, table column widths, and spacing per format:
```ftl
<!-- Table styling customization: colwidths and padding customized per format -->
<table columns="3" 
       colwidths="<#if isExcel>25;25;25<#else>30;30;40</#if>" 
       width="100" 
       id="data-table" 
       padding="<#if isExcel>0<#else>4</#if>"
       <#if isPdf>back-color="#ecf0f1" spacing="2"</#if>>
       
    <row header="true" <#if isPdf>back-color="#2980b9" fore-color="#ffffff"</#if>>
        <cell align="center"><para <#if isPdf>fore-color="#ffffff" style="bold"</#if>>Name</para></cell>
        <cell align="center"><para <#if isPdf>fore-color="#ffffff" style="bold"</#if>>Surname</para></cell>
        <cell align="center"><para <#if isPdf>fore-color="#ffffff" style="bold"</#if>>Title</para></cell>
    </row>
    ...
```

## Running the Demo

Execute the test suite to verify generating outputs for PDF, HTML, Excel (xlsx), CSV, and Markdown:
```bash
mvn clean test
```

The generated files will be written to the `target/` directory:
- `document_customized.pdf`
- `document_customized.xlsx`
- `document_customized.html`
- `document_customized.csv`
- `document_customized.md`
