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
    <interface>
      <!-- interface-requires gtk+ 3.0 -->
      <menu id="menubar">
        <submenu>
          <attribute translatable="yes" name="label">File</attribute>
          <section>
            <item>
              <attribute translatable="yes" name="label">Load</attribute>
              <attribute name="action">win.load</attribute>
            </item>
            <item>
              <attribute translatable="yes" name="label">Save</attribute>
              <attribute name="action">win.save</attribute>
            </item>
            <item>
              <attribute translatable="yes" name="label">Quit</attribute>
              <attribute name="action">app.quit</attribute>
            </item>
          </section>
        </submenu>
      </menu>
    </interface>
  </xsl:template>
</xsl:stylesheet>