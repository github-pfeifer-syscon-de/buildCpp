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
#pragma once

#include <glibmm-2.4/glibmm.h>
#include <giomm-2.4/giomm.h>
#include <memory>
#include <string>
#include <stdint.h>
#include <format>
#include <StringUtils.hpp>
#include "buildcpp_config.h"
#ifdef USE_XSLT
#include <xercesc/dom/DOM.hpp>
#include <xalanc/Include/PlatformDefinitions.hpp>
#include <xalanc/XalanSourceTree/XalanSourceTreeDocument.hpp>
#include <xalanc/XalanTransformer/XercesDOMParsedSource.hpp>
#include <xalanc/XalanTransformer/XalanTransformer.hpp>

using xercesc::DOMImplementationRegistry;
using xalanc::XalanSourceTreeDocument;
using xalanc::XercesDOMParsedSource;
using xercesc::DOMDocument;
using xalanc::XSLTInputSource;
using xercesc::DOMElement;

class KeyConfig;

namespace psc::xml
{

class Document;

class Element
{
public:
    Element(DOMElement* element, Document *doc);
    explicit Element(const Element& doc) = delete;
    ~Element() = default;

    void setAttribute(const std::string& name, const std::string& value);
    void appendChild(std::shared_ptr<Element> child);
    DOMElement* getDOMElement() {
        return m_element;
    }
protected:
    DOMElement* m_element;
    Document* m_doc;
};

using PtrElement = std::shared_ptr<Element>;

// this is used to lower the needs for explicit memory management
class Document
{
public:
    Document(const char* ns, const std::string& docElement);
    explicit Document();
    explicit Document(const Document& doc) = delete;
    ~Document();
    std::shared_ptr<Element> getDocumentElement();
    std::shared_ptr<Element> createElement(const std::string& name);

    std::string toString();
    XMLCh* transcode(const char* xml);
    XMLCh* transcode(const std::string& xml);
    DOMDocument* getDOMDocument() {
        return m_doc;
    }
protected:

    std::vector<XMLCh*> m_names;
    DOMDocument* m_doc;
    std::shared_ptr<Element> m_documentElement;
};

} /* namespace psc::xml */

// see https://gist.github.com/timepp/1f678e200d9e0f2a043a9ec6b3690635
struct crc32
{
    static uint32_t table[256];
    static void generate_table();
    static uint32_t update(uint32_t initial, const void* buf, size_t len);

};


// usage: the following code generates crc for 2 pieces of data
// uint32_t table[256];
// crc32::generate_table(table);
// uint32_t crc = crc32::update(table, 0, data_piece1, len1);
// crc = crc32::update(table, crc, data_piece2, len2);
// output(crc);
#endif
struct BuildData
{
    BuildData(
        const Glib::RefPtr<Gio::File>& fBuild
        , const std::string& name);
    virtual ~BuildData() = default;

    Glib::RefPtr<Gio::File> fBuild;
    std::string name;
    std::string name_lower;
    std::string name_capt;
    std::string projRoot;
    std::string prefix;
    std::string copy;
    std::string color;
    void setProjRoot(const std::string& projRoot);
    void setPrefix(const std::string& prefix);
    void setCopy(const std::string& copy);
    void setColor(const std::string& color);

#ifdef USE_XSLT
    std::shared_ptr<psc::xml::Document> getProjDocument();
protected:
    std::shared_ptr<psc::xml::Document> projDocument;
#endif
};

#ifdef USE_XSLT
class Template
{
public:
    Template(Glib::StdStringView execPath);
    explicit Template(const Template& other) = delete;
    virtual ~Template();

    bool buildProj(BuildData& buildData);
    bool buildRes(BuildData& buildData);
    bool buildSrc(BuildData& buildData);
    bool transform(
          const Glib::RefPtr<Gio::File>& xslt
        , const std::shared_ptr<psc::xml::Document>& doc
        , const Glib::RefPtr<Gio::File>& file
        , bool text);
    static bool replace(std::string& line, const std::string& from, const std::string& to);
    Glib::RefPtr<Gio::File> loadTemplate(const std::string& templateName);

protected:
    // the intention is to get res for testing run
    Glib::RefPtr<Gio::File> getResSrcPath(Glib::StdStringView execPath);
    Glib::RefPtr<Gio::File> getGlobalDataPath();
    std::string m_execPath;
};
#else
class Template {
public:
    Template(Glib::StdStringView execPath) {
    }
    explicit Template(const Template& other) = delete;
    virtual ~Template() = default;
    bool buildProj(BuildData& buildData){
        return false;
    }
};
#endif  // USE_XSLT
