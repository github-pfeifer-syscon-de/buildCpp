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

#include <iostream>
#include <glibmm.h>
#include <giomm.h>

#include "Src2template.hpp"
#include "Template.hpp"


Src2template::Src2template()
{
}

void
Src2template::build(const std::string& src, const std::string& dest)
{
    auto fSrc = Gio::File::create_for_path(src);
    auto fDest = Gio::File::create_for_path(dest);
    std::cout << "Src " << fSrc->get_path()
        << " exits " << std::boolalpha << fSrc->query_exists() << std::endl;
    std::cout << "Dest " << fDest->get_path()
        << " exits " << std::boolalpha << fDest->query_exists() << std::endl;
    auto inStrm = fSrc->read();
    auto dataInStrm = Gio::DataInputStream::create(inStrm);
    if (fDest->query_exists()) {
        fDest->remove();
    }
    auto outStrm = fDest->create_file(Gio::FILE_CREATE_REPLACE_DESTINATION);
    auto dataOutStrm = Gio::DataOutputStream::create(outStrm);
    dataOutStrm->write("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"
    "<xsl:stylesheet version=\"1.0\" xmlns:xsl=\"http://www.w3.org/1999/XSL/Transform\"\n"
    "                xmlns:xls=\"http://www.w3.org/1999/XSL/Transform\">\n"
    "  <xsl:output method=\"text\" omit-xml-declaration=\"yes\"/>\n"
    "\n"
    "  <xsl:template match=\"/\">\n"
    "    <xsl:apply-templates/>\n"
    "  </xsl:template>\n"
    "\n"
    "  <xsl:template match=\"proj\">\n"
    "    <xsl:apply-templates select=\"src\">\n"
    "      <xsl:with-param name=\"proj_name\">\n"
    "        <xsl:value-of select=\"@name\"/>\n"
    "      </xsl:with-param>\n"
    "      <xsl:with-param name=\"proj_name_lower\">\n"
    "        <xsl:value-of select=\"@name_lower\"/>\n"
    "      </xsl:with-param>\n"
    "      <xsl:with-param name=\"proj_name_capt\">\n"
    "        <xsl:value-of select=\"@name_capt\"/>\n"
    "      </xsl:with-param>\n"
    "    </xsl:apply-templates>\n"
    "  </xsl:template>\n"
    "  <xsl:template match=\"src\">\n"
    "    <xls:param name=\"proj_name_capt\"/>\n"
    "    <xls:param name=\"proj_name_lower\"/>\n"
    "    <xls:param name=\"proj_name\"/>\n\n");

    std::string line;
    while (dataInStrm->read_line(line)) {
        std::cout << line << std::endl;
        bool found = Template::replace(line, "&", "&amp;");
        found |= Template::replace(line, "<", "&lt;");
        found |= Template::replace(line, ">", "&gt;");
        auto lineOut = startText(found);
        if (line.find(" * Copyright (C)") != std::string::npos) {
            lineOut += " * " + endText() + "<xsl:value-of select=\"@copy\"/>" + startText(found);
        }
        else {
            Template::replace(line, "BuildCpp", endText() + "<xsl:value-of select=\"$proj_name_capt\"/>" + startText(found));
            Template::replace(line, "buildcpp", endText() + "<xsl:value-of select=\"$proj_name_lower\"/>" + startText(found));
            Template::replace(line, "buildCpp", endText() + "<xsl:value-of select=\"$proj_name\"/>" + startText(found));

            lineOut += line;
        }
        lineOut += "&#10;" + endText() + "\n";
        dataOutStrm->write(lineOut);
    }
    dataOutStrm->write("  </xsl:template>\n"
                        "</xsl:stylesheet>\n");

    dataInStrm->close();
    dataOutStrm->close();
}

std::string
Src2template::startText(bool found)
{
    std::string lineOut = "<xsl:text";
    if (found) {
        lineOut += " disable-output-escaping=\"yes\"";
    }
    lineOut += '>';
    return lineOut;
}

std::string
Src2template::endText()
{
    return "</xsl:text>";
}



int
main(int argc, char* argv[])
{
    setlocale(LC_ALL, "en");      // make locale dependent, and make glib accept u8 const !!!
    Glib::init();
    Gio::init();

    Src2template src2template;
    if (false) {
    src2template.build("../../src/BuildCppApp.cpp"
                , "../../res/src_app_cpp.xslt");
    src2template.build("../../src/BuildCppWin.hpp"
                , "../../res/src_win_hpp.xslt");
    src2template.build("../../src/BuildCppWin.cpp"
                , "../../res/src_win_cpp.xslt");
    }
    return 0;
}