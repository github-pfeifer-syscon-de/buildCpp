
incTestSrc = include_directories(
    '../src'
    , '..')
if xslt_deps.found()
# this us a helper to convert sources into a xslt template
src_test_src = files('Src2template.cpp'
                , '../src/Template.cpp')
src_test = executable('src2template'
    , src_test_src
    , dependencies: deps
    , include_directories : incTestSrc
    )


# this allows testing the template creation (includes some presets that might not be correct for you...)
template_test_src = files('TemplateTest.cpp'
                        , '../src/Template.cpp')
template_test = executable('templateTest'
                         , template_test_src
                         , dependencies: deps
                         , include_directories : incTestSrc
)
endif