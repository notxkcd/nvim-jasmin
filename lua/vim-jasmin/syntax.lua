-- Lua syntax file for Jasmin
-- Originally by Nathaniel Shead
-- Converted and modernized by Gemini

local M = {}

function M.setup()
    -- quit when a syntax file was already loaded
    if vim.b.current_syntax == 'jasmin' then
        return
    end

    -- simple directives
    vim.cmd('syn match jasminDirective "^\s*\.catch"')
    vim.cmd('syn match jasminDirective "^\s*\.class"')
    vim.cmd('syn match jasminDirective "^\s*\.end method"')
    vim.cmd('syn match jasminDirective "^\s*\.implements"')
    vim.cmd('syn match jasminDirective "^\s*\.interface"')
    vim.cmd('syn match jasminDirective "^\s*\.limit\s\%(stack\|locals\)"')
    vim.cmd('syn match jasminDirective "^\s*\.line"')
    vim.cmd('syn match jasminDirective "^\s*\.method"')
    vim.cmd('syn match jasminDirective "^\s*\.source"')
    vim.cmd('syn match jasminDirective "^\s*\.super"')
    vim.cmd('syn match jasminDirective "^\s*\.throws"')

    -- generic instructions
    vim.cmd('syn match jasminInstruction "[A-Za-z0-9_]+"')

    -- labels and operators
    vim.cmd('syn match jasminLabelRef  "[^0-9=:\."[:space:]-][^=:\."[:space:]-]*" contained')
    vim.cmd('syn match jasminLabel     "^[^0-9=:\."[:space:]-][^=:\."[:space:]-]*:"me=e-1')
    vim.cmd('syn match jasminOperator  "[()=:]"')

    -- directives which have special syntax (TODO: catch)
    vim.cmd('syn region jasminField matchgroup=jasminDirective start="^\s*\.field" end="$" keepend contains=jasminAccess,jasminType,jasminComment')
    vim.cmd('syn region jasminVar matchgroup=jasminDirective start="^\s*\.var\s*\d\+" end="$" keepend contains=jasminVarIs,jasminVarFrom,jasminVarTo,jasminComment')

    vim.cmd('syn region jasminVarIs   matchgroup=jasminVarKW start="\<is\>" end="\%(\<from\>\)\@=" keepend contained contains=jasminType')
    vim.cmd('syn region jasminVarFrom matchgroup=jasminVarKW start="\<from\>" end="\%(\<to\>\)\@=" keepend contained contains=jasminLabelRef')
    vim.cmd('syn region jasminVarTo   matchgroup=jasminVarKW start="\<to\>" end="$" keepend contained contains=jasminLabelRef,jasminComment')

    -- special instructions (TODO: (multi)(a)newarray, lookupswitch, tableswitch)
    vim.cmd('syn region jasminLabelInstruction matchgroup=jasminInstruction start="^\s*\%(goto\w*\|if\w*\|jsr\w*\)\s\+" end="$" keepend contains=jasminComment,jasminLabelRef')
    vim.cmd('syn region jasminClassInstruction matchgroup=jasminInstruction start="^\s*\%(new\|anewarray\|checkcast\|instanceof\)\" end="$" keepend contains=jasminComment,jasminMethod')
    vim.cmd('syn region jasminStaticInstruction matchgroup=jasminInstruction start="^\s*\%(\%(get\|put\)\%(field\|static\)\)\\s\+" end="$" keepend contains=jasminStaticImpl')
    vim.cmd('syn region jasminStaticImpl matchgroup=jasminMethod start="\S\+\s\+" end="$" keepend contains=jasminComment,jasminType contained')

    -- constants
    vim.cmd('syn match jasminNumber "\<[+-]\=\d\+"')
    vim.cmd('syn match jasminNumber "\<[+-]\=0[xX]\x\+"')
    vim.cmd('syn match jasminNumber "\<[+-]\=\d\+\.\%(\\d\+\)\\|[+-]\=\.\d\+"')
    vim.cmd('syn match jasminString ".\{-""')

    -- types and methods
    vim.cmd('syn match  jasminType "\%(\[\)*\%([ZBSICFDV]\|L.\{-};\)" contained contains=jasminMethod')
    vim.cmd('syn match  jasminMethod "\s\h\w*\%(/\h\w*)*" contained')
    vim.cmd('syn region jasminMethod matchgroup=jasminType start="\%(\[\)*L" end=";" contained')

    vim.cmd('syn match  jasminMethodParams "(.\{-}).*" contains=jasminType,jasminMethod,jasminOperator,jasminComment')
    vim.cmd('syn region jasminMethodInvoke matchgroup=jasminMethod start="\s\S*(\@=" end="$" contains=jasminMethodParams')

    -- access modifiers
    vim.cmd('syn keyword jasminAccess public private protected final super interface abstract static volatile transient')

    -- comments
    vim.cmd('syn region jasminComment start=\'\%(\|^\s\+\);\' end=\'$\' keepend')


    -- define the default highlighting
    vim.cmd('hi def link jasminDirective Constant')
    vim.cmd('hi def link jasminLabelRef  Identifier')
    vim.cmd('hi def link jasminLabel     Identifier')

    vim.cmd('hi def link jasminOperator  Operator')
    vim.cmd('hi def link jasminNumber    Number')
    vim.cmd('hi def link jasminString    String')

    vim.cmd('hi def link jasminAccess    StorageClass')
    vim.cmd('hi def link jasminType      Type')
    vim.cmd('hi def link jasminMethod    Function')
    vim.cmd('hi def link jasminVarKW     Keyword')

    vim.cmd('hi def link jasminComment   Comment')

    -- set the current syntax type appropriately
    vim.b.current_syntax = 'jasmin'
end

return M