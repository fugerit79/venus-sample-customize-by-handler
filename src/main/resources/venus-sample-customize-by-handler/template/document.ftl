<?xml version="1.0" encoding="utf-8"?>
<doc
        xmlns="http://javacoredoc.fugerit.org"
        xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
        xsi:schemaLocation="http://javacoredoc.fugerit.org https://www.fugerit.org/data/java/doc/xsd/doc-2-1.xsd" >

    <#--
        Customize the document structure based on the active output handler type.
        Available context variables:
        - docType: active handler type (pdf, html, xlsx, md, etc.)
        - handlerId: registered handler ID (pdf-fop, html-fm, xlsx-poi, md-ext)
    -->

    <#assign docTitle="Venus Doc Customization Demo">
    <#assign isPdf = (docType?? && docType == 'pdf')>
    <#assign isExcel = (docType?? && (docType == 'xlsx' || docType == 'xls'))>
    <#assign isHtml = (docType?? && docType == 'html')>
    <#assign isCsv = (docType?? && docType == 'csv')>
    <#assign isMarkdown = (docType?? && docType == 'md')>

    <metadata>
        <#if isPdf>
        <!-- Custom PDF-specific configuration: page margins and footers -->
        <info name="margins">15;15;20;25</info>
        <info name="doc-title">${docTitle} (PDF Export)</info>
        <footer-ext>
            <para align="right">${r"${currentPage}"} / ${r"${pageCount}"}</para>
        </footer-ext>
        <#elseif isExcel>
        <!-- Excel-specific settings: map data-table to sheet print configuration -->
        <info name="excel-table-id">data-table=People List</info>
        <info name="doc-title">${docTitle} (Excel Export)</info>
        <#elseif isCsv>
        <!-- CSV-specific settings: map data-table -->
        <info name="csv-table-id">data-table</info>
        <info name="doc-title">${docTitle} (CSV Export)</info>
        <#elseif isHtml>
        <!-- HTML-specific settings: style layout -->
        <info name="margins">10;10;10;10</info>
        <info name="doc-title">${docTitle} (Web view)</info>
        <#else>
        <!-- Default/Markdown settings: simple document layout -->
        <info name="doc-title">${docTitle}</info>
        </#if>
        
        <info name="doc-subject">Demo project showing FreeMarker generation customization by output handler</info>
        <info name="doc-author">fugerit79</info>
        <info name="doc-language">en</info>
    </metadata>
    <body>
    
    <#if isPdf>
        <!-- Styled title block for PDF -->
        <para size="18" style="bold" fore-color="#2c3e50" space-after="10">${docTitle} - PDF Report</para>
        <para size="10" style="italic" fore-color="#7f8c8d" space-after="20">Generated dynamically using PDF FOP Handler</para>
    <#elseif isExcel>
        <!-- Excel title block -->
        <para size="16" style="bold" space-after="10">${docTitle} (Spreadsheet)</para>
    <#elseif isCsv>
        <!-- CSV title block -->
        <para size="16" style="bold" space-after="10">${docTitle} (CSV Export)</para>
    <#elseif isHtml>
        <!-- HTML title block with custom color styling -->
        <para size="18" style="bold" fore-color="#1abc9c" space-after="10">${docTitle} - Web HTML</para>
        <para size="11" style="normal" space-after="15">This format is optimized for web browser rendering.</para>
    <#else>
        <!-- Markdown simple title -->
        <para size="16" style="bold" space-after="10">${docTitle} - Markdown</para>
    </#if>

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
        
        <#if listPeople??>
            <#list listPeople as current>
                <row <#if isPdf && current?index % 2 == 0>back-color="#f8f9fa"</#if>>
                    <cell><para>${current.name}</para></cell>
                    <cell><para>${current.surname}</para></cell>
                    <cell><para>${current.title}</para></cell>
                </row>
            </#list>
        </#if>
    </table>
    
    <#if isPdf>
        <para space-before="20" size="9" align="center" fore-color="#95a5a6">PDF Rendered via ${handlerId}.</para>
    <#elseif isHtml>
        <para space-before="15" size="10" align="left" fore-color="#7f8c8d">HTML Rendered via ${handlerId}.</para>
    <#elseif isExcel>
        <para space-before="10" size="10">Sheet data generated via ${handlerId}.</para>
    <#elseif isCsv>
        <para space-before="10" size="10">CSV data generated via ${handlerId}.</para>
    <#elseif isMarkdown>
        <para space-before="10" size="10">MarkDown data generated via ${handlerId}.</para>
    <#else>
        <para space-before="10" size="10">Document end.</para>
    </#if>
    
    </body>
</doc>