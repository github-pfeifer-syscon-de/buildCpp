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
    <svg
        width="80mm"
        height="80mm"
        viewBox="0 0 80 80"
        version="1.1"
        id="svg1"
        xmlns="http://www.w3.org/2000/svg"
        xmlns:svg="http://www.w3.org/2000/svg">
      <g id="layer1">
        <rect
            id="rect1"
            width="80"
            height="80"
            x="0"
            y="0" >
          <xsl:attribute name="style">fill:<xsl:value-of select="@color"/>;fill-opacity:1;stroke:none;stroke-width:1;stroke-linejoin:round;stroke-opacity:1;paint-order:fill markers stroke</xsl:attribute>
        </rect>
      </g>
    </svg>
  </xsl:template>
</xsl:stylesheet>