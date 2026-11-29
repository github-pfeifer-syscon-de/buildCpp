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
    <xls:param name="proj_name_lower"/>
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
      <xsl:text disable-output-escaping="yes">#include &lt;memory&gt;&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">#include &lt;KeyConfig.hpp&gt;&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>class ProjListColumns&#10;</xsl:text>
      <xsl:text>: public Gtk::TreeModelColumnRecord&#10;</xsl:text>
      <xsl:text>{&#10;</xsl:text>
      <xsl:text>public:&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    Gtk::TreeModelColumn&lt;Glib::ustring&gt; path;&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    Gtk::TreeModelColumn&lt;Glib::ustring&gt; last;&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    Gtk::TreeModelColumn&lt;Glib::ustring&gt; diff;&#10;</xsl:text>
      <xsl:text>    ProjListColumns()&#10;</xsl:text>
      <xsl:text>    {&#10;</xsl:text>
      <xsl:text>        add(path);&#10;</xsl:text>
      <xsl:text>        add(last);&#10;</xsl:text>
      <xsl:text>        add(diff);&#10;</xsl:text>
      <xsl:text>    }&#10;</xsl:text>
      <xsl:text>    virtual ~ProjListColumns() = default;&#10;</xsl:text>
      <xsl:text>};&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>class </xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>App;&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>/*&#10;</xsl:text>
      <xsl:text> */&#10;</xsl:text>
      <xsl:text>class </xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>Win&#10;</xsl:text>
      <xsl:text>: public Gtk::ApplicationWindow&#10;</xsl:text>
      <xsl:text>{&#10;</xsl:text>
      <xsl:text>public:&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    </xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text disable-output-escaping="yes">Win(BaseObjectType* cobject, const Glib::RefPtr&lt;Gtk::Builder&gt;&amp; refBuilder, </xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text disable-output-escaping="yes">App *appl);&#10;</xsl:text>
      <xsl:text>    virtual ~</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>Win() = default;&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>    void on_hide() override;&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    void show_error(const Glib::ustring&amp; msg, Gtk::MessageType type = Gtk::MessageType::MESSAGE_WARNING);&#10;</xsl:text>
      <xsl:text>    </xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>App *getApplication();&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    std::shared_ptr&lt;KeyConfig&gt; getSettings();&#10;</xsl:text>
      <xsl:text>    void create();&#10;</xsl:text>
      <xsl:text>    static constexpr auto MAIN_GRP{"Main"};&#10;</xsl:text>
      <xsl:text>protected:&#10;</xsl:text>
      <xsl:text>    void done(bool stat, int exit);&#10;</xsl:text>
      <xsl:text>    void notify(bool err, const std::string&amp; str);&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    void insert(const Glib::ustring&amp; msg, const Glib::RefPtr&lt;Gtk::TextBuffer::Tag&gt;&amp; tag);&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    void build();&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>    Glib::ustring getSelected();&#10;</xsl:text>
      <xsl:text>    Glib::RefPtr&lt;Gtk::ListStore&gt; buildModel();&#10;</xsl:text>
      <xsl:text>    ProjListColumns m_listColumns;&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>    void load_config();&#10;</xsl:text>
      <xsl:text>    void save_config();&#10;</xsl:text>
      <xsl:text>    void activate_actions();&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>    </xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>App *m_application;&#10;</xsl:text>
      <xsl:text>    Gtk::TextView* m_textView{};&#10;</xsl:text>
      <xsl:text>    Gtk::TreeView* m_treeView{};&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    std::shared_ptr&lt;KeyConfig&gt; m_settings;&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    Glib::RefPtr&lt;Gio::Cancellable&gt; m_cancel;&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    Glib::RefPtr&lt;Gtk::TextBuffer::Tag&gt; m_tagErr;&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    Glib::RefPtr&lt;Gtk::TextBuffer::Tag&gt; m_tagOk;&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    Glib::RefPtr&lt;Gtk::TextBuffer::Tag&gt; m_tagFail;&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>};&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
  </xsl:template>
</xsl:stylesheet>
