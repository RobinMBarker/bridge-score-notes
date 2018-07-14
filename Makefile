DOCBOOKDIR	= ../docbook-xsl-1.78.1
FONTFAMILY	= Helvetica
FONTMASTER	= 9
PAPERTYPE	= A4
LABELWIDTH	= 2em
FOPDIR		= C:/fop-2.3

.SUFFIXES: .xml .pdf .html .fo

%.html: %.xml
	xsltproc -o $@ $(DOCBOOKDIR)/html/docbook.xsl $<

%.pdf: %.fo
	$(FOPDIR)/fop/fop.bat $< $@

%.fo: %.xml
	xsltproc -o $@ \
		--stringparam body.font.family $(FONTFAMILY) \
		--stringparam body.font.master $(FONTMASTER) \
		--stringparam paper.type $(PAPERTYPE) \
		--stringparam orderedlist.label.width $(LABELWIDTH) \
		$(DOCBOOKDIR)/fo/docbook.xsl $<

