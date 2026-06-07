package test.org.fugerit.java.demo.venussamplecustomizebyhandler;

import org.fugerit.java.demo.venussamplecustomizebyhandler.DocHelper;
import org.fugerit.java.demo.venussamplecustomizebyhandler.People;

import org.fugerit.java.doc.base.process.DocProcessContext;

import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.io.FileOutputStream;
import java.util.Arrays;
import java.util.List;
import lombok.extern.slf4j.Slf4j;

/**
 * JUnit test to verify the customization of FreeMarker generation
 * based on the active output handler.
 */
@Slf4j
class DocHelperTest {

    private void runTest(DocHelper docHelper, List<People> listPeople, String handlerId, String extension)
            throws Exception {
        File targetDir = new File("target");
        if (!targetDir.exists()) {
            targetDir.mkdirs();
        }
        File file = new File(targetDir, "document_customized." + extension);
        log.info("Generating customized file for handler '{}': {}", handlerId, file.getAbsolutePath());
        try (FileOutputStream fos = new FileOutputStream(file)) {
            DocProcessContext context = DocProcessContext.newContext("listPeople", listPeople);
            docHelper.fullProcessCustom("document", context, handlerId, fos);
            Assertions.assertTrue(file.exists());
            Assertions.assertTrue(file.length() > 0);
            log.info("Successfully generated '{}' (size: {} bytes)", file.getName(), file.length());
        }
    }

    @Test
    void testDocProcess() throws Exception {
        DocHelper docHelper = new DocHelper();
        List<People> listPeople = Arrays.asList(
                new People("Luthien", "Tinuviel", "Queen"),
                new People("Thorin", "Oakshield", "King"),
                new People("Beren", "Erchamion", "Hero"));

        // Verify generation for all customized types
        runTest(docHelper, listPeople, "md-ext", "md");
        runTest(docHelper, listPeople, "html-fm", "html");
        runTest(docHelper, listPeople, "pdf-fop", "pdf");
        runTest(docHelper, listPeople, "xlsx-poi", "xlsx");
        runTest(docHelper, listPeople, "csv-opencsv", "csv");
        runTest(docHelper, listPeople, "openpdf", "openpdf.pdf");
    }

}
