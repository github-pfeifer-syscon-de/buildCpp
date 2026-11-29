/* -*- Mode: c++; c-basic-offset: 4; tab-width: 4; coding: utf-8; -*-  */
/*
 * Copyright (C) 2020 rpf
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <http://www.gnu.org/licenses/>.
 */

#include <iostream>
#include <Log.hpp> // formatter Glib::Error
#include <StringUtils.hpp>
#include <psc_Files.hpp>

#include "buildcpp_config.h"
#ifdef USE_XSLT
#include "Template.hpp"
#endif
#include "BuildCppApp.hpp"
#include "BuildCppWin.hpp"

BuildCppWin::BuildCppWin(BaseObjectType* cobject, const Glib::RefPtr<Gtk::Builder>& builder, BuildCppApp *application)
: Gtk::ApplicationWindow(cobject)       //Calls the base class constructor
, m_application{application}
, m_cancel{Gio::Cancellable::create()}
{
    set_title("BuildCpp");
    auto pix = Gdk::Pixbuf::create_from_resource(m_application->get_resource_base_path() + "/buildcpp.png");
    set_icon(pix);
    builder->get_widget("text_view", m_textView);
    builder->get_widget("tree_view", m_treeView);
    //Gtk::Button* btn_build{};
    //builder->get_widget("btn_build", btn_build);

    load_config();
    activate_actions();

    m_treeView->append_column("Path", m_listColumns.path);
    m_treeView->append_column("Last", m_listColumns.last);
    m_treeView->append_column("Diff", m_listColumns.diff);
    m_treeView->set_model(findPaths());

    m_tagErr = m_textView->get_buffer()->create_tag();
    m_tagErr->property_foreground_rgba().set_value(Gdk::RGBA("#e0c040"));
    m_tagOk = m_textView->get_buffer()->create_tag();
    m_tagOk->property_foreground_rgba().set_value(Gdk::RGBA("#40e040"));
    m_tagFail = m_textView->get_buffer()->create_tag();
    m_tagFail->property_foreground_rgba().set_value(Gdk::RGBA("#e04040"));
    //btn_build->signal_clicked().connect(sigc::mem_fun(*this, &BuildCppWin::build));

    // not working see CalcTextView
    //set_events(Gdk::KEY_PRESS_MASK);
    //m_textView->signal_key_press_event().connect(sigc::mem_fun(*this, &BuildCppWin::key_pressed));
    show_all_children();
}

void
BuildCppWin::activate_actions()
{
    add_action("build",
        sigc::mem_fun(*this, &BuildCppWin::build));
    add_action("git",
        sigc::mem_fun(*this, &BuildCppWin::git));   // &BuildCppWin::git
#   ifdef USE_XSLT
    add_action("add",
        sigc::mem_fun(*this, &BuildCppWin::create));   // &BuildCppWin::git
#   endif
}

PtrProject
BuildCppWin::getProject()
{
    auto iter = m_treeView->get_selection()->get_selected();
    if (iter) {
        auto row = *iter;
        return row.get_value(m_listColumns.proj);
    }
    else {
        show_error("Please select project.");
    }
    return std::shared_ptr<Project>();
}

void
BuildCppWin::build()
{
    auto proj = getProject();
    if (proj) {
        auto cmds = proj->getBuildCmds(m_settings);
        m_commands.splice(m_commands.end(), cmds);
        runNext();
    }
}

void
BuildCppWin::git()
{
    auto proj = getProject();
    if (proj) {
        auto cmds = proj->getGitCmds(m_settings);
        m_commands.splice(m_commands.end(), cmds);
        runNext();
    }
}

void
BuildCppWin::create()
{
#   ifdef USE_XSLT
    auto projName = askProjetctName();
    if (projName.empty()) {
        return;
    }
    auto projRoot = m_settings->getString(MAIN_GRP, PROJ_ROOT_KEY);
    auto fProjRoot = Gio::File::create_for_parse_name(projRoot);
    auto fBuild = fProjRoot->get_child(projName);
    if (fBuild->query_exists()) {
        if (!askOverwrite(fBuild)) {
            return;
        }
    }
    Template codeTemplate{m_application->get_exec_path()};
    BuildData buildData(fBuild, projName);
    buildData.setProjRoot(m_settings->getString(MAIN_GRP, PROJ_ROOT_KEY));
    buildData.setPrefix(m_settings->getString(MAIN_GRP, PREFIX_KEY));
    buildData.setCopy(m_settings->getString(MAIN_GRP, COPY_KEY));
    bool result = codeTemplate.buildProj(buildData);
    notify(!result, Glib::ustring::sprintf("Creating template %s %s", projName, (result ? "successful" : "failed")));
#   endif
}


Glib::RefPtr<Gtk::ListStore>
BuildCppWin::findPaths()
{
    auto buildRoot = m_settings->getString(MAIN_GRP, PROJ_ROOT_KEY);
    Glib::RefPtr<Gio::File> fBuildRoot;
    bool saveConfig{};
    if (buildRoot.empty()) {
        auto home = Glib::get_home_dir();
        auto fHome = Gio::File::create_for_path(home);
        fBuildRoot = fHome->get_child(Project::DEFAULT_BUILD_ROOT);
        m_settings->setString(MAIN_GRP, PROJ_ROOT_KEY, fBuildRoot->get_path());
        saveConfig = true;
    }
    else {
        fBuildRoot = Gio::File::create_for_path(buildRoot);
    }
    auto packDb = m_settings->getString(MAIN_GRP, PACMAN_DB_KEY);
    if (packDb.empty()) {
        m_settings->setString(MAIN_GRP, PACMAN_DB_KEY, "/var/local/pacman/custom.db.tar.gz");
        saveConfig = true;
    }
    auto askpass = m_settings->getString(MAIN_GRP, ASKPASS_KEY);
    if (askpass.empty()) {
        m_settings->setString(MAIN_GRP, ASKPASS_KEY, PREFIX_DIR "/bin/askpasscpp");
        saveConfig = true;
    }
    auto prefix = m_settings->getString(MAIN_GRP, PREFIX_KEY);
    if (prefix.empty()) {
        m_settings->setString(MAIN_GRP, PREFIX_KEY, "/de/pfeifer_syscon/");
        saveConfig = true;
    }
    auto copy = m_settings->getString(MAIN_GRP, COPY_KEY);
    if (copy.empty()) {
        m_settings->setString(MAIN_GRP, COPY_KEY, "Copyright (C) 2026 rpf");
        saveConfig = true;
    }
    if (saveConfig) {
        save_config();
    }
    auto list = Gtk::ListStore::create(m_listColumns);
    Project::findPaths(fBuildRoot, list,m_listColumns, m_cancel);
    return list;
}


BuildCppApp *
BuildCppWin::getApplication()
{
    return m_application;
}

void
BuildCppWin::load_config()
{
    m_settings = std::make_shared<KeyConfig>(BUILD_PACKAGE ".conf");

}

std::shared_ptr<KeyConfig>
BuildCppWin::getSettings()
{
    return m_settings;
}

void
BuildCppWin::save_config()
{
    if (m_settings) {
        m_settings->saveConfig();
    }
}


void
BuildCppWin::on_hide()
{
    save_config();
    Gtk::ApplicationWindow::on_hide();
}

void
BuildCppWin::show_error(const Glib::ustring& msg, Gtk::MessageType type)
{
    // this shoud automatically give some context
    g_warning("show_error %s", msg.c_str());
    Gtk::MessageDialog messagedialog(*this, msg, FALSE, type);
    messagedialog.run();
    messagedialog.hide();
}

Glib::ustring
BuildCppWin::askProjetctName()
{
    Gtk::MessageDialog messagedialog(*this, "Project name", FALSE, Gtk::MessageType::MESSAGE_QUESTION, Gtk::BUTTONS_OK_CANCEL);
    messagedialog.set_secondary_text("Use camel case e.g. buildTest as name will be used with lower-/uppercase variations.");
    auto projNameEntry = Gtk::make_managed<Gtk::Entry>();
    messagedialog.get_message_area()
        ->pack_end(*projNameEntry, true, true,4);
    projNameEntry->set_visible(true);
    auto ret = messagedialog.run();
    auto projName = projNameEntry->get_text();
    messagedialog.hide();
    if (ret == Gtk::RESPONSE_OK) {
        return projName;
    }
    return "";
}

bool
BuildCppWin::askOverwrite(const Glib::RefPtr<Gio::File>& outDir)
{
    auto title = Glib::ustring::sprintf("Overwrite <a href='file://%s'>%s</a>?", outDir->get_path(), outDir->get_path());
    Gtk::MessageDialog messagedialog(*this, title, true, Gtk::MessageType::MESSAGE_QUESTION, Gtk::BUTTONS_YES_NO);
    messagedialog.set_secondary_text("The directory exists!");
    auto ret = messagedialog.run();
    messagedialog.hide();
    return (ret == Gtk::RESPONSE_YES);
}

void
BuildCppWin::runNext()
{
    PtrProjectCmd projectCmd;
    while (true) {  // work on sync commands
        if (m_commands.empty()) {
            m_asyncCmd.reset(); // also drop reference
            m_launcher.reset(); // recreate for each chain of commands
            return;
        }
        projectCmd = m_commands.front();
        m_commands.pop_front();
        auto syncCmd = std::dynamic_pointer_cast<SyncCmd>(projectCmd);
        if (syncCmd) {
            if (!syncCmd->run()) {
                show_error("Error running command!");
                m_commands.clear(); // break exec
            }
            continue;
        }
        else {
            break;
        }
    }
    if (!m_launcher) {
        m_launcher = std::make_shared<Launcher>(this);
    }
    // important: keep pointer referenced
    m_asyncCmd = std::dynamic_pointer_cast<AsyncCmd>(projectCmd);
    m_asyncCmd->prepare();
    notify(false, Glib::ustring::sprintf("Run %s\n", m_asyncCmd->getName()));
    m_launcher->run(m_asyncCmd);
}

void
BuildCppWin::notify(bool err, const std::string& str)
{
    //std::cout << "Project::notify " << (err ? "err" : "std") << " " << string << std::endl;
    insert(str, err ? m_tagErr : Glib::RefPtr<Gtk::TextBuffer::Tag>());
}

void
BuildCppWin::insert(const Glib::ustring& msg, const Glib::RefPtr<Gtk::TextBuffer::Tag>& tag)
{
    auto buf= m_textView->get_buffer();
    auto ins = buf->get_insert();
    auto start = ins->get_iter();
    Gtk::TextIter end;
    if (tag) {
        end = buf->insert_with_tag(start, msg, tag);
    }
    else {
        end = buf->insert(start, msg);
    }
    m_textView->scroll_to(end);
}

void
BuildCppWin::done(bool stat, int exit)
{
    Glib::ustring msg;
    Glib::RefPtr<Gtk::TextBuffer::Tag>  tag;
    if (exit == 0) {
        tag = m_tagOk;
        msg = "Completed successfully\n";
    }
    else {
        tag = m_tagFail;
        msg = Glib::ustring::sprintf("Failed with exit %d\n", exit);
        m_commands.clear();     // stop executing
    }
    insert(msg, tag);
    // avoid overlapping cleanup&startup
    Glib::signal_idle().connect( [&] () -> bool {
        runNext();
        return false;
    });
}
