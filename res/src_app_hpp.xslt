<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:xls="http://www.w3.org/1999/XSL/Transform">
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
    <xls:param name="proj_name_capt"/>
    <xls:param name="proj_name"/>
    <xsl:text>/* -*- Mode: c++; c-basic-offset: 4; tab-width: 4; coding: utf-8; -*-  */&#10;</xsl:text>
    <xsl:text>/*&#10;</xsl:text>
    <xsl:text> * </xsl:text><xsl:value-of select="@copy"/><xsl:text>&#10;</xsl:text>
    <xsl:text> *&#10;</xsl:text>
    <xsl:text> * This program is free software: you can redistribute it and/or modify&#10;</xsl:text>
    <xsl:text> * it under the terms of the GNU General Public License as published by&#10;</xsl:text>
    <xsl:text> * the Free Software Foundation, either version 3 of the License, or&#10;</xsl:text>
    <xsl:text> * (at your option) any later version.&#10;</xsl:text>
    <xsl:text> *&#10;</xsl:text>
    <xsl:text> * This program is distributed in the hope that it will be useful,&#10;</xsl:text>
    <xsl:text> * but WITHOUT ANY WARRANTY; without even the implied warranty of&#10;</xsl:text>
    <xsl:text> * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the&#10;</xsl:text>
    <xsl:text> * GNU General Public License for more details.&#10;</xsl:text>
    <xsl:text> *&#10;</xsl:text>
    <xsl:text> * You should have received a copy of the GNU General Public License&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes"> * along with this program.  If not, see &lt;http://www.gnu.org/licenses/&gt;.&#10;</xsl:text>
    <xsl:text> */&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>#pragma once&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">#include &lt;gtkmm.h&gt;&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>#include "</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>Win.hpp"&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>/*&#10;</xsl:text>
    <xsl:text> * get the application up and running&#10;</xsl:text>
    <xsl:text> *   about and help dialog&#10;</xsl:text>
    <xsl:text> */&#10;</xsl:text>
    <xsl:text>class </xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>App&#10;</xsl:text>
    <xsl:text>: public Gtk::Application {&#10;</xsl:text>
    <xsl:text>public:&#10;</xsl:text>
    <xsl:value-of select="$proj_name_capt"/><xsl:text>App(int arc, char **argv);&#10;</xsl:text>
    <xsl:text>virtual ~</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>App() = default;&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>void on_activate() override;&#10;</xsl:text>
    <xsl:text>void on_startup() override;&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">Glib::RefPtr&lt;Gtk::Builder&gt; get_menu_builder();&#10;</xsl:text>
    <xsl:text>  Glib::StdStringView get_exec_path();&#10;</xsl:text>
    <xsl:text>  Glib::ustring getReadmeText();&#10;</xsl:text>
    <xsl:text>  protected:&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">  template&lt;typename T&gt;&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    void build(const std::string&amp; resName&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    , const std::string&amp; compName&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    , std::function&lt;void(const Glib::RefPtr&lt;T>&amp; dialog, const Glib::RefPtr&lt;Gtk::Builder&gt;&amp; builder)&gt; function);&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>    private:&#10;</xsl:text>
    <xsl:text>    </xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>Win *m_</xsl:text><xsl:value-of select="$proj_name"/><xsl:text>Window{};&#10;</xsl:text>
    <xsl:text>    Glib::StdStringView m_exec;&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    Glib::RefPtr&lt;Gtk::Builder&gt; m_builder;&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>      void on_action_quit();&#10;</xsl:text>
    <xsl:text>      void on_action_about();&#10;</xsl:text>
    <xsl:text>      void on_action_help();&#10;</xsl:text>
    <xsl:text>};&#10;</xsl:text>
  </xsl:template>
</xsl:stylesheet>