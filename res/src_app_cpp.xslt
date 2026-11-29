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
      <xsl:text disable-output-escaping="yes">#include &lt;iostream&gt;&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">#include &lt;string_view&gt;&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">#include &lt;psc_i18n.hpp&gt;&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">#include &lt;locale.h&gt;&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>#include "</xsl:text><xsl:value-of select="$proj_name"/><xsl:text>_config.h"&#10;</xsl:text>
      <xsl:text>#include "</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>App.hpp"&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:value-of select="$proj_name_capt"/><xsl:text>App::</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>App(int argc, char **argv)&#10;</xsl:text>
      <xsl:text>: Gtk::Application(argc, argv, "</xsl:text><xsl:value-of select="@appid"/><xsl:text>")&#10;</xsl:text>
      <xsl:text>, m_exec{argv[0]}&#10;</xsl:text>
      <xsl:text>{&#10;</xsl:text>
      <xsl:text>#   ifdef DEBUG_BUILDCPPAPP&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    std::cout &lt;&lt; &quot;</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text disable-output-escaping="yes">App::</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text disable-output-escaping="yes">App&quot; &lt;&lt; std::endl;&#10;</xsl:text>
      <xsl:text>#   endif&#10;</xsl:text>
      <xsl:text>}&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>void&#10;</xsl:text>
      <xsl:value-of select="$proj_name_capt"/><xsl:text>App::on_activate()&#10;</xsl:text>
      <xsl:text>{&#10;</xsl:text>
      <xsl:text>#   ifdef DEBUG_BUILDCPPAPP&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    std::cout &lt;&lt; &quot;</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text disable-output-escaping="yes">App::on_activate&quot; &lt;&lt; std::endl;&#10;</xsl:text>
      <xsl:text>#   endif&#10;</xsl:text>
      <xsl:text>    auto builder = Gtk::Builder::create();&#10;</xsl:text>
      <xsl:text>    try {&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        builder-&gt;add_from_resource(get_resource_base_path() + "/</xsl:text><xsl:value-of select="$proj_name"/><xsl:text>-win.ui");&#10;</xsl:text>
    <xsl:text disable-output-escaping="yes">        builder-&gt;get_widget_derived("</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>Win", m_</xsl:text><xsl:value-of select="$proj_name"/><xsl:text>Window, this);&#10;</xsl:text>
      <xsl:text>        add_window(*m_</xsl:text><xsl:value-of select="$proj_name"/><xsl:text>Window);&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        m_</xsl:text><xsl:value-of select="$proj_name"/><xsl:text>Window-&gt;show();&#10;</xsl:text>
      <xsl:text>    }&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    catch (const Glib::Error &amp;ex) {&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        std::cerr &lt;&lt; "Unable to load </xsl:text><xsl:value-of select="$proj_name"/><xsl:text>-win: " &lt;&lt; ex.what() &lt;&lt; std::endl;&#10;</xsl:text>
      <xsl:text>    }&#10;</xsl:text>
      <xsl:text>}&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>void&#10;</xsl:text>
      <xsl:value-of select="$proj_name_capt"/><xsl:text>App::on_action_quit()&#10;</xsl:text>
      <xsl:text>{&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    m_</xsl:text><xsl:value-of select="$proj_name"/><xsl:text>Window-&gt;hide();&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>    // and we shoud delete appWindow if we were not going exit anyway&#10;</xsl:text>
      <xsl:text>    // Not really necessary, when Gtk::Widget::hide() is called, unless&#10;</xsl:text>
      <xsl:text>    // Gio::Application::hold() has been called without a corresponding call&#10;</xsl:text>
      <xsl:text>    // to Gio::Application::release().&#10;</xsl:text>
      <xsl:text>    quit();&#10;</xsl:text>
      <xsl:text>}&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">template&lt;typename T&gt; void&#10;</xsl:text>
      <xsl:value-of select="$proj_name_capt"/><xsl:text disable-output-escaping="yes">App::build(const std::string&amp; resName&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">                , const std::string&amp; compName&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">                , std::function&lt;void(const Glib::RefPtr&lt;T&gt;&amp; dialog, const Glib::RefPtr&lt;Gtk::Builder&gt;&amp; builder)&gt; function)&#10;</xsl:text>
      <xsl:text>{&#10;</xsl:text>
      <xsl:text>    try {&#10;</xsl:text>
      <xsl:text>#       ifdef DEBUG_BUILDCPPAPP&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        std::cout &lt;&lt; &quot;</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text disable-output-escaping="yes">App::build&quot; &lt;&lt; std::endl;&#10;</xsl:text>
      <xsl:text>#       endif&#10;</xsl:text>
      <xsl:text>        auto builder = Gtk::Builder::create();&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        builder-&gt;add_from_resource(get_resource_base_path() + "/" + resName);&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        auto dlgObj = builder-&gt;get_object(compName);&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        auto dialog = Glib::RefPtr&lt;T&gt;::cast_dynamic(dlgObj);&#10;</xsl:text>
      <xsl:text>        function(dialog, builder);&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        dialog-&gt;set_transient_for(*m_</xsl:text><xsl:value-of select="$proj_name"/><xsl:text>Window);&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        dialog-&gt;show_all();&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        dialog-&gt;run();&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        dialog-&gt;hide();&#10;</xsl:text>
      <xsl:text>    }&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    catch (const Glib::Error &amp;ex) {&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        std::cerr &lt;&lt; &quot;Unable to load &quot; &lt;&lt; resName &lt;&lt; &quot; error &quot; &lt;&lt; ex.what() &lt;&lt; std::endl;&#10;</xsl:text>
      <xsl:text>    }&#10;</xsl:text>
      <xsl:text>}&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>void&#10;</xsl:text>
      <xsl:value-of select="$proj_name_capt"/><xsl:text>App::on_action_about() {&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    build&lt;Gtk::AboutDialog&gt;("abt-dlg.ui", "abt-dlg", [this] (const Glib::RefPtr&lt;Gtk::AboutDialog&gt;&amp; dialog, const Glib::RefPtr&lt;Gtk::Builder&gt;&amp; builder)&#10;</xsl:text>
      <xsl:text>    {&#10;</xsl:text>
      <xsl:text>        auto icon = Gdk::Pixbuf::create_from_resource(get_resource_base_path() + "/</xsl:text><xsl:value-of select="$proj_name"/><xsl:text>.png");&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        dialog-&gt;set_logo(icon);&#10;</xsl:text>
      <xsl:text>    });&#10;</xsl:text>
      <xsl:text>}&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>void&#10;</xsl:text>
      <xsl:value-of select="$proj_name_capt"/><xsl:text>App::on_action_help()&#10;</xsl:text>
      <xsl:text>{&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    build&lt;Gtk::Dialog&gt;("help-dlg.ui", "help-dlg", [this] (const Glib::RefPtr&lt;Gtk::Dialog&gt;&amp; dialog, const Glib::RefPtr&lt;Gtk::Builder&gt;&amp; builder)&#10;</xsl:text>
      <xsl:text>    {&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        auto textObj = builder-&gt;get_object("text");&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        auto text = Glib::RefPtr&lt;Gtk::TextView&gt;::cast_dynamic(textObj);&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        //text-&gt;get_buffer()-&gt;set_text(getReadmeText());&#10;</xsl:text>
      <xsl:text>    });&#10;</xsl:text>
      <xsl:text>}&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">Glib::RefPtr&lt;Gtk::Builder&gt;&#10;</xsl:text>
      <xsl:value-of select="$proj_name_capt"/><xsl:text>App::get_menu_builder()&#10;</xsl:text>
      <xsl:text>{&#10;</xsl:text>
      <xsl:text>    return m_builder;&#10;</xsl:text>
      <xsl:text>}&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>Glib::StdStringView&#10;</xsl:text>
      <xsl:value-of select="$proj_name_capt"/><xsl:text>App::get_exec_path()&#10;</xsl:text>
      <xsl:text>{&#10;</xsl:text>
      <xsl:text>    return m_exec;&#10;</xsl:text>
      <xsl:text>}&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>void&#10;</xsl:text>
      <xsl:value-of select="$proj_name_capt"/><xsl:text>App::on_startup()&#10;</xsl:text>
      <xsl:text>{&#10;</xsl:text>
      <xsl:text>#ifdef DEBUG_BUILDCPPAPP&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    std::cout &lt;&lt; "</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text disable-output-escaping="yes">App::on_startup" &lt;&lt; std::endl;&#10;</xsl:text>
      <xsl:text>#endif&#10;</xsl:text>
      <xsl:text>    Gtk::Application::on_startup();&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    add_action("quit", sigc::mem_fun(*this, &amp;</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text disable-output-escaping="yes">App::on_action_quit));&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    add_action("about", sigc::mem_fun(*this, &amp;</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text disable-output-escaping="yes">App::on_action_about));&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    add_action("help", sigc::mem_fun(*this, &amp;</xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text disable-output-escaping="yes">App::on_action_help));&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>    m_builder = Gtk::Builder::create();&#10;</xsl:text>
      <xsl:text>    try {&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        m_builder-&gt;add_from_resource(get_resource_base_path() + "/app-menu.ui");&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        auto menuObj = m_builder-&gt;get_object("menubar");&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        auto menuBar = Glib::RefPtr&lt;Gio::Menu&gt;::cast_dynamic(menuObj);&#10;</xsl:text>
      <xsl:text>        if (menuBar)&#10;</xsl:text>
      <xsl:text>            set_menubar(menuBar);&#10;</xsl:text>
      <xsl:text>        else&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">            std::cerr &lt;&lt; "Cound not find/cast menubar!" &lt;&lt; std::endl;&#10;</xsl:text>
      <xsl:text>    }&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    catch (const Glib::FileError&amp; ex) {&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        std::cerr &lt;&lt; "Unable to load menubar: " &lt;&lt; ex.what() &lt;&lt; std::endl;&#10;</xsl:text>
      <xsl:text>    }&#10;</xsl:text>
      <xsl:text>}&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>int main(int argc, char** argv)&#10;</xsl:text>
      <xsl:text>{&#10;</xsl:text>
      <xsl:text>#   ifdef DEBUG_BUILDCPPAPP&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">    std::cout &lt;&lt; "main" &lt;&lt; std::endl;&#10;</xsl:text>
      <xsl:text>#   endif&#10;</xsl:text>
      <xsl:text>    char* loc = std::setlocale(LC_ALL, "");&#10;</xsl:text>
      <xsl:text>#   ifdef DEBUG_BUILDCPPAPP&#10;</xsl:text>
      <xsl:text>    if (loc == nullptr) {&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        std::cout &lt;&lt; "error setlocale " &lt;&lt; std::endl;&#10;</xsl:text>
      <xsl:text>    }&#10;</xsl:text>
      <xsl:text>    else {&#10;</xsl:text>
      <xsl:text disable-output-escaping="yes">        std::cout &lt;&lt; "setlocale " &lt;&lt; loc &lt;&lt; std::endl;&#10;</xsl:text>
      <xsl:text>    }&#10;</xsl:text>
      <xsl:text>#   endif&#10;</xsl:text>
      <xsl:text>#   ifndef __MINGW32__&#10;</xsl:text>
      <xsl:text>    // sync c++ (if we are not on windows)&#10;</xsl:text>
      <xsl:text>    std::locale::global(std::locale(loc));&#10;</xsl:text>
      <xsl:text>#   endif&#10;</xsl:text>
      <xsl:text>    //}&#10;</xsl:text>
      <xsl:text>    //bindtextdomain(PACKAGE, PACKAGE_LOCALE_DIR);&#10;</xsl:text>
      <xsl:text>    //textdomain(PACKAGE);&#10;</xsl:text>
      <xsl:text>    Glib::init();&#10;</xsl:text>
      <xsl:text>&#10;</xsl:text>
      <xsl:text>    </xsl:text><xsl:value-of select="$proj_name_capt"/><xsl:text>App app(argc, argv);&#10;</xsl:text>
      <xsl:text>    return app.run();&#10;</xsl:text>
      <xsl:text>}&#10;</xsl:text>
  </xsl:template>
</xsl:stylesheet>
