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
#include <psc_Files.hpp>
#include <format>
#include <KeyConfig.hpp>
#include <cctype>
#include <cstdio>
#include "Template.hpp"
#ifdef  USE_XSLT
#include <xercesc/framework/StdOutFormatTarget.hpp>
#include <xercesc/parsers/XercesDOMParser.hpp>
#include <xercesc/framework/LocalFileFormatTarget.hpp>
#include <xercesc/framework/MemBufFormatTarget.hpp>
#include <xalanc/XalanTransformer/XercesDOMWrapperParsedSource.hpp>
#include <xalanc/XercesParserLiaison/XercesDOMSupport.hpp>
#include <xalanc/XalanTransformer/XercesDOMParsedSource.hpp>
#include <xalanc/XercesParserLiaison/FormatterToXercesDOM.hpp>
#include <xalanc/XalanSourceTree/XalanSourceTreeParserLiaison.hpp>


using xercesc::XMLPlatformUtils;
using xercesc::XMLString;
using xercesc::DOMImplementation;
using xercesc::DOMLSSerializer;
using xercesc::DOMImplementationLS;
using xercesc::XMLUni;
using xercesc::DOMLSOutput;
using xercesc::XMLFormatTarget;
using xercesc::StdOutFormatTarget;
using xercesc::MemBufFormatTarget;
using xercesc::XercesDOMParser;
using xercesc::DOMDocumentType;
using xercesc::XMLString;
using xercesc::LocalFileFormatTarget;
using xalanc::XalanTransformer;
using xalanc::XSLTResultTarget;
using xalanc::XalanDOMString;
using xalanc::XercesDOMSupport;
using xalanc::XercesParserLiaison;
using xalanc::XercesDOMWrapperParsedSource ;
using xalanc::FormatterToXercesDOM;
using xalanc::DOMDocumentFragmentType;



uint32_t crc32::table[256];

void
crc32::generate_table()
{
    if (table[1] == 0) {
        uint32_t polynomial = 0xEDB88320;
        for (uint32_t i = 0; i < 256; i++)
        {
            uint32_t c = i;
            for (size_t j = 0; j < 8; j++)
            {
                if (c & 1) {
                    c = polynomial ^ (c >> 1);
                }
                else {
                    c >>= 1;
                }
            }
            table[i] = c;
        }
    }
}

uint32_t
crc32::update(uint32_t initial, const void* buf, size_t len)
{
    generate_table();
    uint32_t c = initial ^ 0xFFFFFFFF;
    const uint8_t* u = static_cast<const uint8_t*>(buf);
    for (size_t i = 0; i < len; ++i)
    {
        c = table[(c ^ u[i]) & 0xFF] ^ (c >> 8);
    }
    return c ^ 0xFFFFFFFF;
}

namespace psc::xml {



Element::Element(DOMElement* element, Document *doc)
: m_element{element}
, m_doc{doc}
{
}

void
Element::setAttribute(const std::string& name, const std::string& value)
{
    m_element->setAttribute(m_doc->transcode(name), m_doc->transcode(value));
}

void
Element::appendChild(std::shared_ptr<Element> child)
{
    m_element->appendChild(child->getDOMElement());
}


Document::Document(const char* ns, const std::string& docElement)
{
    m_names.reserve(32);
    auto impl = DOMImplementationRegistry::getDOMImplementation(transcode(""));
    DOMDocumentType* doc_domDocument{nullptr};
    m_doc = impl->createDocument(transcode(""), transcode("proj"), doc_domDocument);
    m_doc->setXmlStandalone(true);
}

Document::Document()
{
    auto impl = DOMImplementation::getImplementation();
    m_doc = impl->createDocument();
    m_doc->setXmlStandalone(true);
}


Document::~Document()
{
    //for (auto& elem : m_elements ) {
    //    elem->getDOMElement()->release();
    //}
    for (XMLCh* ch : m_names) {
        XMLString::release(&ch);
    }
    m_doc->release();
}

std::shared_ptr<Element>
Document::getDocumentElement()
{
    if (!m_documentElement) {
        m_documentElement = std::make_shared<Element>(m_doc->getDocumentElement(), this);
    }
    return m_documentElement;
}

std::shared_ptr<Element>
Document::createElement( const std::string& name)
{
    auto elem = std::make_shared<Element>(m_doc->createElement(transcode(name)), this);
    return elem;
}

XMLCh*
Document::transcode(const char* xml)
{
    auto xmlCh = XMLString::transcode(xml);
    m_names.push_back(xmlCh);
    return xmlCh;
}

XMLCh*
Document::transcode(const std::string& xml)
{
    return transcode(xml.c_str());
}

std::string
Document::toString()
{
    auto impl = DOMImplementationRegistry::getDOMImplementation(transcode(""));
    DOMLSSerializer* serializer = ((DOMImplementationLS*)impl)->createLSSerializer();
    if (serializer->getDomConfig()->canSetParameter(XMLUni::fgDOMWRTFormatPrettyPrint, true))
        serializer->getDomConfig()->setParameter(XMLUni::fgDOMWRTFormatPrettyPrint, true);
    // The end-of-line sequence of characters to be used in the XML being written out.
    serializer->setNewLine(XMLString::transcode("\n"));
    // Create a new empty output destination object.
    auto output = impl->createLSOutput();

    //XMLFormatTarget *formatTarget = new StdOutFormatTarget();
    auto formatTarget = new MemBufFormatTarget();

    // Set the stream to our target.
    output->setByteStream(formatTarget);

    // Write the serialized output to the destination.
    serializer->write(m_doc, output);

    std::string str(reinterpret_cast<const char*>(formatTarget->getRawBuffer()));

    // Cleanup.
    serializer->release();
    delete formatTarget;
    output->release();
    return str;
}

} /* namespace psc::xml */

#endif
BuildData::BuildData(
    const Glib::RefPtr<Gio::File>& fBuild
    , const std::string& name)
: fBuild{fBuild}
, name{name}
, color{"#808080"}
{
    name_lower = StringUtils::lowerStd(name);
    const auto capt = std::toupper(name[0]);
    name_capt = std::string(1u, (char)capt) + name.substr(1);
}

void
BuildData::setProjRoot(const std::string& projRoot)
{
    this->projRoot = projRoot;
}

void
BuildData::setPrefix(const std::string& prefix)
{
    this->prefix = prefix;
}

void
BuildData::setCopy(const std::string& copy)
{
    this->copy = copy;
}

void
BuildData::setColor(const std::string& color)
{
    this->color = color;
}
#ifdef  USE_XSLT
std::shared_ptr<psc::xml::Document>
BuildData::getProjDocument()
{
    if (!this->projDocument) {
        if (projRoot.empty()) {
            throw std::invalid_argument("BuildData::getProjDocument projRoot is empty.");
        }
        if (prefix.empty()) {
            throw std::invalid_argument("BuildData::getProjDocument prefix is empty.");
        }
        if (projRoot.empty()) {
            throw std::invalid_argument("BuildData::getProjDocument copy is empty.");
        }
        auto doc = std::make_shared<psc::xml::Document>("", "proj");
        auto proj = doc->getDocumentElement();
        proj->setAttribute("name", name);
        proj->setAttribute("name_lower", name_lower.c_str());
        proj->setAttribute("name_capt", name_capt.c_str());
        auto res = doc->createElement("res");
        proj->appendChild(res);
        auto resPrefix = prefix + name_lower;
        res->setAttribute("prefix", resPrefix);
        res->setAttribute("color", color);
        auto src = doc->createElement("src");
        proj->appendChild(src);
        src->setAttribute("copy", copy);
        auto appid = resPrefix.substr(1);
        Template::replace(appid, "/", ".");
        src->setAttribute("appid", appid.c_str());
        std::cout << "xml: " << doc->toString() << std::endl;
        this->projDocument = doc;
    }
    return this->projDocument;
}

Template::Template(Glib::StdStringView execPath)
: m_execPath{execPath.c_str()}
{
    XMLPlatformUtils::Initialize();
    XalanTransformer::initialize();
}

Template::~Template()
{
    //xsltCleanupGlobals();
    //xmlCleanupParser();

    //XalanTransformer::terminate();
    //XMLPlatformUtils::Terminate();
    //XalanTransformer::ICUCleanUp();
}

bool
Template::buildProj(BuildData& buildData)
{
    if (!buildData.fBuild->query_exists()) {
        buildData.fBuild->make_directory();
    }
    auto mesonXslt = loadTemplate("meson_build.xslt");
    auto fMesonBuild = buildData.fBuild->get_child("meson.build");
    if (!transform(mesonXslt, buildData.getProjDocument(), fMesonBuild, true)) {
        return false;
    }
    if (!buildRes(buildData)) {
        return false;
    }
    if (!buildSrc(buildData)) {
        return false;
    }
    return true;
}

bool
Template::buildRes(BuildData& buildData)
{
    auto fRes = buildData.fBuild->get_child("res");
    if (!fRes->query_exists()) {
        fRes->make_directory();
    }
    auto mesonXslt = loadTemplate("res_meson_build.xslt");
    auto fMesonRes = fRes->get_child("meson.build");
    if (!transform(mesonXslt, buildData.getProjDocument(), fMesonRes, true)) {
        return false;
    }
    auto gresXslt = loadTemplate("res_gresources.xslt");
    auto fGresXml = fRes->get_child("gresources.xml");
    if (!transform(gresXslt, buildData.getProjDocument(), fGresXml, false)) {
        return false;
    }
    auto desktopXslt = loadTemplate("res_desktop.xslt");
    auto fDesktop = fRes->get_child(buildData.name + ".desktop");
    if (!transform(desktopXslt, buildData.getProjDocument(), fDesktop, true)) {
        return false;
    }
    auto winUiXslt = loadTemplate("res_win_ui.xslt");
    auto fWinUi = fRes->get_child(buildData.name + "-win.ui");
    if (!transform(winUiXslt, buildData.getProjDocument(), fWinUi, false)) {
        return false;
    }
    auto iconSvgXslt =loadTemplate("res_icon_svg.xslt");
    auto fIconSvg = fRes->get_child(buildData.name + ".svg");
    if (!transform(iconSvgXslt, buildData.getProjDocument(), fIconSvg, false)) {
        return false;
    }
    auto menuXslt =loadTemplate("res_menu.xslt");
    auto fMenuUi = fRes->get_child("app-menu.ui");
    if (!transform(menuXslt, buildData.getProjDocument(), fMenuUi, false)) {
        return false;
    }
    auto pngIcon = fRes->get_child(buildData.name + ".png");
    auto pixmap = Cairo::ImageSurface::create(Cairo::FORMAT_ARGB32, 64, 64);
    Cairo::RefPtr<Cairo::Context> cr = Cairo::Context::create(pixmap);
    /* Erase pixmap */
    Gdk::RGBA fill(buildData.color);
    cr->set_source_rgb(fill.get_red(), fill.get_green(), fill.get_blue());
    cr->rectangle(0, 0, pixmap->get_width(), pixmap->get_height());
    cr->paint();
    pixmap->write_to_png(pngIcon->get_parse_name());
    return true;
}

bool
Template::buildSrc(BuildData& buildData)
{
    auto fSrc = buildData.fBuild->get_child("src");
    if (!fSrc->query_exists()) {
        fSrc->make_directory();
    }
    auto mesonXslt = loadTemplate("src_meson_build.xslt");
    auto fMesonSrc = fSrc->get_child("meson.build");
    if (!transform(mesonXslt, buildData.getProjDocument(), fMesonSrc, true)) {
        return false;
    }
    auto appHppXslt = loadTemplate("src_app_hpp.xslt");
    auto fAppHpp = fSrc->get_child(buildData.name_capt + "App.hpp");
    if (!transform(appHppXslt, buildData.getProjDocument(), fAppHpp, true)) {
        return false;
    }
    auto appCppXslt = loadTemplate("src_app_cpp.xslt");
    auto fAppCpp = fSrc->get_child(buildData.name_capt + "App.cpp");
    if (!transform(appCppXslt, buildData.getProjDocument(), fAppCpp, true)) {
        return false;
    }
    auto winHppXslt = loadTemplate("src_win_hpp.xslt");
    auto fWinHpp = fSrc->get_child(buildData.name_capt + "Win.hpp");
    if (!transform(winHppXslt, buildData.getProjDocument(), fWinHpp, true)) {
        return false;
    }
    auto winCppXslt = loadTemplate("src_win_cpp.xslt");
    auto fWinCpp = fSrc->get_child(buildData.name_capt + "Win.cpp");
    return transform(winCppXslt, buildData.getProjDocument(), fWinCpp, true);
}

bool
Template::replace(std::string& line, const std::string& from, const std::string& to)
{
    bool found{};
    std::string::size_type pos{};
    while (true) {
        pos = line.find(from, pos);
        if (pos == line.npos) {
            break;
        }
        line.replace(pos, from.length(), to);
        pos += to.length();
        found = true;
    }
    return found;
}

bool
Template::transform(
      const Glib::RefPtr<Gio::File>& xsltFile
    , const std::shared_ptr<psc::xml::Document>& xmlInput
    , const Glib::RefPtr<Gio::File>& output
    , bool text)
{
    // build input
    XercesParserLiaison theParserLiaison;
    XercesDOMSupport theDOMSupport(theParserLiaison);
    const XercesDOMWrapperParsedSource parsedSource(
                                  xmlInput->getDOMDocument(),
                                  theParserLiaison,
                                  theDOMSupport,
                                  XalanDOMString(""));    // XalanDOMString(xslt.getSystemId())

    //XalanDOMString domStr(XMLString::transcode(src.c_str()));
    //auto xslt = XSLTInputSource(domStr);
    //xslt.setSystemId(XMLString::transcode(templateName.c_str()));
    //return xslt;
    auto xsltPath = xsltFile->get_path();
    XSLTInputSource xslt(XMLString::transcode(xsltPath.c_str()));

    //auto path = file->get_path();
    //std::cout << "Template::transform " << path << std::endl;
    //XSLTResultTarget target(path.c_str());

    // this might be an option for xml-output ...
    // build output
    //auto targetDoc = std::make_shared<psc::xml::Document>("", "abc");
    // Now create a FormatterListener which can be used by the transformer
    // to send each output node to the new Xerces document
    //std::cout << "Template::transform doc " << targetDoc->getDOMDocument()
    //    << " docElm " << targetDoc->getDOMDocument()->getDocumentElement() << std::endl;
    //FormatterToXercesDOM target(targetDoc->getDOMDocument(), targetDoc->getDOMDocument()->getDocumentElement());
    //XSLTResultTarget target(std::cout);
    auto outPath = output->get_path();
    XSLTResultTarget target(XMLString::transcode(outPath.c_str()));
    XalanTransformer theXalanTransformer;
    theXalanTransformer.setErrorStream(&std::cout);
    auto result = theXalanTransformer.transform(parsedSource, xslt, target);
    if (result != 0) {
        std::cout << "Transfrom result " << result << "\n"
                  << " error " << theXalanTransformer.getLastError() << std::endl;
        return false;
    }
    //else {
    //    std::cout << "Transfrom result " << targetDoc->toString() << std::endl;
    //    return true;
    //}

    //auto content = result->toString();
    //if (text) {
    //    auto pos = content.find('\n');  // the libxslt refuses to honor  "omit-xml-declaration"
    //    if (pos != content.npos) {
    //        content.erase(0, ++pos);
    //    }
    //    replace(content, "&lt;", "<");
    //    replace(content, "&gt;", ">");
    //    replace(content, "&amp;", "&");
    //    replace(content, "&quot;", "\"");
    //}
    //auto tag = std::format("W/{}-{:08X}", 12345, crc32::update(0u, reinterpret_cast<const void*>(content.data()), content.length()));
    //file->replace_contents(content.c_str(), content.size(), "",  tag);

    return true;
}


// the intention is to get res for testing run
Glib::RefPtr<Gio::File>
Template::getResSrcPath(Glib::StdStringView execPath)
{
    auto resConfig = Gio::File::create_for_path(psc::util::Files::getSrcRelativeDir(execPath, PACKAGE_SRC_DIR));
    return resConfig;
}

Glib::RefPtr<Gio::File>
Template::getGlobalDataPath()
{
   auto globalConfig = Gio::File::create_for_path(PACKAGE_DATA_DIR);
   return globalConfig;
}

Glib::RefPtr<Gio::File>
Template::loadTemplate(const std::string& templateName)
{
    // this effort is done to run from source dir (without installed package data)
    auto resPath = getResSrcPath(m_execPath);
    auto templateFile = resPath->get_child(templateName);
    if (!templateFile->query_exists()) {
        auto globalPath = getGlobalDataPath();
         templateFile = globalPath->get_child(templateName);
        if (!templateFile->query_exists()) {
            std::cout << "Template::loadTemplate the file "<< templateName << " was not found in locations"
                      << " global " << globalPath->get_path()
                      << " res " << resPath->get_path()
                      << " maybe the used prefix for configure was wrong?" << std::endl;
            return Glib::RefPtr<Gio::File>();
        }
    }
    return templateFile;
    //char* content;
    //gsize content_len;
    //templateFile->load_contents(content, content_len);
    //std::string src(content, content_len);
    // build stylesheet
    //auto xsltDoc = std::make_shared<psc::xml::XmlDocument>(styleSheet);
}
#endif