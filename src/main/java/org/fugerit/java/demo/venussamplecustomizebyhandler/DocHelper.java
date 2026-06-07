package org.fugerit.java.demo.venussamplecustomizebyhandler;

import java.io.OutputStream;
import org.fugerit.java.doc.base.config.DocOutput;
import org.fugerit.java.doc.base.config.DocTypeHandler;
import org.fugerit.java.doc.base.process.DocProcessContext;
import org.fugerit.java.doc.base.process.DocProcessData;
import org.fugerit.java.doc.freemarker.process.FreemarkerDocProcessConfig;
import org.fugerit.java.doc.freemarker.process.FreemarkerDocProcessConfigFacade;

/**
 * DocHelper, version : auto generated on 2026-06-08 01:02:21.891
 */
public class DocHelper {

    /*
     * FreemarkerDocProcessConfig is thread-safe and should be initialized once for each config file.
     *
     * Consider using a @ApplicationScoped or Singleton approach.
     */
    private final FreemarkerDocProcessConfig docProcessConfig = FreemarkerDocProcessConfigFacade
            .loadConfigSafe("cl://venus-sample-customize-by-handler/fm-doc-process-config.xml");

    /**
     * Accessor for FreemarkerDocProcessConfig configuration.
     *
     * @return the FreemarkerDocProcessConfig instance associated with this helper.
     */
    public FreemarkerDocProcessConfig getDocProcessConfig() {
        return this.docProcessConfig;
    }

    /**
     * Process the template configuration, injecting active output handler type and ID into the context.
     * This allows customizing the FreeMarker document generation based on the active output handler.
     */
    public DocProcessData fullProcessCustom(String chainId, DocProcessContext context, String handlerId, OutputStream os)
            throws Exception {
        DocTypeHandler handler = this.docProcessConfig.getFacade().findHandlerRequired(handlerId);
        // Inject handler information to make it accessible inside FreeMarker template
        context.setAttribute("handlerId", handlerId);
        context.withDocType(handler.getType());
        return this.docProcessConfig.fullProcess(chainId, context, handler, DocOutput.newOutput(os));
    }

}
