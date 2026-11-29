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
    <xsl:variable name="clazz_name" select="concat($proj_name_capt,'Win')"/>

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
    <xsl:text disable-output-escaping="yes">#include &lt;iostream&gt;&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>#include "</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>App.hpp"&#10;</xsl:text>
    <xsl:text>#include "</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>Win.hpp"&#10;</xsl:text>
    <xsl:text>#include "</xsl:text><xsl:value-of select="$proj_name"/><xsl:text>_config.h"&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:value-of select="$clazz_name"/><xsl:text>::</xsl:text><xsl:value-of select="$clazz_name"/><xsl:text disable-output-escaping="yes">(BaseObjectType* cobject, const Glib::RefPtr&lt;Gtk::Builder&gt;&amp; builder, </xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>App *application)&#10;</xsl:text>
    <xsl:text>: Gtk::ApplicationWindow(cobject)       //Calls the base class constructor&#10;</xsl:text>
    <xsl:text>, m_application{application}&#10;</xsl:text>
    <xsl:text>, m_cancel{Gio::Cancellable::create()}&#10;</xsl:text>
    <xsl:text>{&#10;</xsl:text>
    <xsl:text>    set_title("</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>");&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    auto pix = Gdk::Pixbuf::create_from_resource(m_application-&gt;get_resource_base_path() + "/</xsl:text><xsl:value-of select="$proj_name"/><xsl:text disable-output-escaping="yes">.png");&#10;</xsl:text>
    <xsl:text>    set_icon(pix);&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    builder-&gt;get_widget("text_view", m_textView);&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    builder-&gt;get_widget("tree_view", m_treeView);&#10;</xsl:text>
    <xsl:text>    //Gtk::Button* btn_build{};&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    //builder-&gt;get_widget("btn_build", btn_build);&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>    load_config();&#10;</xsl:text>
    <xsl:text>    activate_actions();&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    m_treeView-&gt;append_column("Path", m_listColumns.path);&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    m_treeView-&gt;append_column("Last", m_listColumns.last);&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    m_treeView-&gt;append_column("Diff", m_listColumns.diff);&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    m_treeView-&gt;set_model(buildModel());&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    m_tagErr = m_textView->get_buffer()->create_tag();&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    m_tagErr->property_foreground_rgba().set_value(Gdk::RGBA("#e0c040"));&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    m_tagOk = m_textView->get_buffer()->create_tag();&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    m_tagOk->property_foreground_rgba().set_value(Gdk::RGBA("#40e040"));&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    m_tagFail = m_textView->get_buffer()->create_tag();&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    m_tagFail->property_foreground_rgba().set_value(Gdk::RGBA("#e04040"));&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>    show_all_children();&#10;</xsl:text>
    <xsl:text>}&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>void&#10;</xsl:text>
    <xsl:value-of select="$clazz_name"/><xsl:text>::activate_actions()&#10;</xsl:text>
    <xsl:text>{&#10;</xsl:text>
    <xsl:text>    add_action("build",&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">        sigc::mem_fun(*this, &amp;</xsl:text><xsl:value-of select="$clazz_name"/><xsl:text disable-output-escaping="yes">::build));&#10;</xsl:text>
    <xsl:text>}&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>Glib::ustring&#10;</xsl:text>
    <xsl:value-of select="$clazz_name"/><xsl:text>::getSelected()&#10;</xsl:text>
    <xsl:text>{&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    auto iter = m_treeView-&gt;get_selection()-&gt;get_selected();&#10;</xsl:text>
    <xsl:text>    if (iter) {&#10;</xsl:text>
    <xsl:text>        auto row = *iter;&#10;</xsl:text>
    <xsl:text>        return row.get_value(m_listColumns.path);&#10;</xsl:text>
    <xsl:text>    }&#10;</xsl:text>
    <xsl:text>    else {&#10;</xsl:text>
    <xsl:text>        show_error("Please select entry.");&#10;</xsl:text>
    <xsl:text>    }&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    return "";&#10;</xsl:text>
    <xsl:text>}&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>void&#10;</xsl:text>
    <xsl:value-of select="$clazz_name"/><xsl:text>::build()&#10;</xsl:text>
    <xsl:text>{&#10;</xsl:text>
    <xsl:text>}&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:value-of select="$proj_name_capt"/><xsl:text>App *&#10;</xsl:text>
    <xsl:value-of select="$clazz_name"/><xsl:text>::getApplication()&#10;</xsl:text>
    <xsl:text>{&#10;</xsl:text>
    <xsl:text>    return m_application;&#10;</xsl:text>
    <xsl:text>}&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>void&#10;</xsl:text>
    <xsl:value-of select="$clazz_name"/><xsl:text>::load_config()&#10;</xsl:text>
    <xsl:text>{&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    m_settings = std::make_shared&lt;KeyConfig&gt;(BUILD_PACKAGE ".conf");&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>}&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">std::shared_ptr&lt;KeyConfig&gt;&#10;</xsl:text>
    <xsl:value-of select="$clazz_name"/><xsl:text>::getSettings()&#10;</xsl:text>
    <xsl:text>{&#10;</xsl:text>
    <xsl:text>    return m_settings;&#10;</xsl:text>
    <xsl:text>}&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>void&#10;</xsl:text>
    <xsl:value-of select="$clazz_name"/><xsl:text>::save_config()&#10;</xsl:text>
    <xsl:text>{&#10;</xsl:text>
    <xsl:text>    if (m_settings) {&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">        m_settings-&gt;saveConfig();&#10;</xsl:text>
    <xsl:text>    }&#10;</xsl:text>
    <xsl:text>}&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>void&#10;</xsl:text>
    <xsl:value-of select="$clazz_name"/><xsl:text>::on_hide()&#10;</xsl:text>
    <xsl:text>{&#10;</xsl:text>
    <xsl:text>    save_config();&#10;</xsl:text>
    <xsl:text>    Gtk::ApplicationWindow::on_hide();&#10;</xsl:text>
    <xsl:text>}&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>void&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes"></xsl:text><xsl:value-of select="$clazz_name"/><xsl:text disable-output-escaping="yes">::show_error(const Glib::ustring&amp; msg, Gtk::MessageType type)&#10;</xsl:text>
    <xsl:text>{&#10;</xsl:text>
    <xsl:text>    // this shoud automatically give some context&#10;</xsl:text>
    <xsl:text>    g_warning("show_error %s", msg.c_str());&#10;</xsl:text>
    <xsl:text>    Gtk::MessageDialog messagedialog(*this, msg, FALSE, type);&#10;</xsl:text>
    <xsl:text>    messagedialog.run();&#10;</xsl:text>
    <xsl:text>    messagedialog.hide();&#10;</xsl:text>
    <xsl:text>}&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>void&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes"></xsl:text><xsl:value-of select="$clazz_name"/><xsl:text disable-output-escaping="yes">::notify(bool err, const std::string&amp; str)&#10;</xsl:text>
    <xsl:text>{&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    //std::cout &lt;&lt; "Project::notify " &lt;&lt; (err ? "err" : "std") &lt;&lt; " " &lt;&lt; string &lt;&lt; std::endl;&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    insert(str, err ? m_tagErr : Glib::RefPtr&lt;Gtk::TextBuffer::Tag&gt;());&#10;</xsl:text>
    <xsl:text>}&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>void&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes"></xsl:text><xsl:value-of select="$clazz_name"/><xsl:text disable-output-escaping="yes">::insert(const Glib::ustring&amp; msg, const Glib::RefPtr&lt;Gtk::TextBuffer::Tag&gt;&amp; tag)&#10;</xsl:text>
    <xsl:text>{&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    auto buf= m_textView-&gt;get_buffer();&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    auto ins = buf-&gt;get_insert();&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    auto start = ins-&gt;get_iter();&#10;</xsl:text>
    <xsl:text>    Gtk::TextIter end;&#10;</xsl:text>
    <xsl:text>    if (tag) {&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">        end = buf-&gt;insert_with_tag(start, msg, tag);&#10;</xsl:text>
    <xsl:text>    }&#10;</xsl:text>
    <xsl:text>    else {&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">        end = buf-&gt;insert(start, msg);&#10;</xsl:text>
    <xsl:text>    }&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    m_textView-&gt;scroll_to(end);&#10;</xsl:text>
    <xsl:text>}&#10;</xsl:text>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>void&#10;</xsl:text>
    <xsl:value-of select="$clazz_name"/><xsl:text>::done(bool stat, int exit)&#10;</xsl:text>
    <xsl:text>{&#10;</xsl:text>
    <xsl:text>    Glib::ustring msg;&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    Glib::RefPtr&lt;Gtk::TextBuffer::Tag&gt;  tag;&#10;</xsl:text>
    <xsl:text>    if (exit == 0) {&#10;</xsl:text>
    <xsl:text>        tag = m_tagOk;&#10;</xsl:text>
    <xsl:text>        msg = "Completed successfully\n";&#10;</xsl:text>
    <xsl:text>    }&#10;</xsl:text>
    <xsl:text>    else {&#10;</xsl:text>
    <xsl:text>        tag = m_tagFail;&#10;</xsl:text>
    <xsl:text>        msg = Glib::ustring::sprintf("Failed with exit %d\n", exit);&#10;</xsl:text>
    <xsl:text>    }&#10;</xsl:text>
    <xsl:text>    insert(msg, tag);&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    // avoid overlapping cleanup&amp;startup&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">    Glib::signal_idle().connect( [&amp;] () -&gt; bool {&#10;</xsl:text>
    <xsl:text>        return false;&#10;</xsl:text>
    <xsl:text>    });&#10;</xsl:text>
    <xsl:text>}&#10;</xsl:text>
    <xsl:text>Glib::RefPtr&lt;Gtk::ListStore&gt;&#10;</xsl:text>
    <xsl:value-of select="$clazz_name"/><xsl:text>::buildModel()&#10;</xsl:text>
    <xsl:text>{&#10;</xsl:text>
    <xsl:text>    return Gtk::ListStore::create(m_listColumns);&#10;</xsl:text>
    <xsl:text>}&#10;</xsl:text>
  </xsl:template>
</xsl:stylesheet>
