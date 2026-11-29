/* -*- Mode: c++; c-basic-offset: 4; tab-width: 4; coding: utf-8; -*-  */
/*
 * Copyright (C) 2026 RPf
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
#include "TemplateTest.hpp"

#include <giomm.h>
#include <glibmm.h>
#include <iostream>

#include "Template.hpp"
#include "TemplateTest.hpp"

TemplateTest::TemplateTest()
{
}

void
TemplateTest::test()
{
    std::string name{"buildTest"};
    auto home = Glib::get_home_dir();
    Template codeTemplate{home + "/csrc.git/buildCpp/buildDir/templtest"};
    auto fProjRoot = Gio::File::create_for_parse_name(home + "/csrc.git");
    auto fBuild = fProjRoot->get_child(name);
    if ( fBuild->query_exists()) {
        std::cout << "The target " << fBuild->get_path() << " exists, no data written!" << std::endl;
        return;
    }
    BuildData buildData(fBuild, name);
    buildData.setProjRoot(fProjRoot->get_path());
    buildData.setPrefix("/de/pfeifer_syscon/");
    buildData.setCopy("Copyright (C) 2026 RPf");

    codeTemplate.buildProj(buildData);
}


int
main(int argc, char* argv[])
{
    setlocale(LC_ALL, "en");      // make locale dependent, and make glib accept u8 const !!!
    Glib::init();
    Gio::init();

    TemplateTest templTest;
    templTest.test();
}