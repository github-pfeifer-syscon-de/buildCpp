<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="xml" encoding="UTF-8" indent="yes" />

  <xsl:template match="/">
    <xsl:apply-templates/>
  </xsl:template>

  <xsl:template match="proj">
    <xsl:apply-templates select="res">
      <xsl:with-param name="proj_name">
        <xsl:value-of select="@name"/>
      </xsl:with-param>
      <xsl:with-param name="proj_name_lower">
        <xsl:value-of select="@name_lower"/>
      </xsl:with-param>
    </xsl:apply-templates>
  </xsl:template>

  <xsl:template match="res">
    <xsl:param name="proj_name"/>
    <xsl:param name="proj_name_lower"/>
    <gresources>
      <gresource>
        <xsl:attribute name="prefix">
          <xsl:value-of select="@prefix"/>
        </xsl:attribute>
        <file preprocess="xml-stripblanks">app-menu.ui</file>
        <file preprocess="xml-stripblanks"><xsl:value-of select="$proj_name" />-win.ui</file>
        <file><xsl:value-of select="$proj_name" />.png</file>
      </gresource>
    </gresources>
  </xsl:template>
</xsl:stylesheet>