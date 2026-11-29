<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="text" omit-xml-declaration="yes"/>

  <xsl:template match="/">
    <xsl:apply-templates/>
  </xsl:template>

  <xsl:template match="proj">
    <xsl:apply-templates select="src">
      <xsl:with-param name="proj_name">
        <xsl:value-of select="@name"/>
      </xsl:with-param>
      <xsl:with-param name="proj_name_lower">
        <xsl:value-of select="@name_lower"/>
      </xsl:with-param>
      <xsl:with-param name="proj_name_capt">
        <xsl:value-of select="@name_capt"/>
      </xsl:with-param>
    </xsl:apply-templates>
  </xsl:template>

  <xsl:template match="src">
    <xsl:param name="proj_name_capt"/>
    <xsl:text>sources = files(&#10;</xsl:text>
    <xsl:text>  '</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>App.cpp'&#10;</xsl:text>
    <xsl:text>, '</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>Win.cpp'&#10;</xsl:text>
    <xsl:text>  )&#10;</xsl:text>
  </xsl:template>
</xsl:stylesheet>