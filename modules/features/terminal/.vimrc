" =====================
" ||  ==> VIMRC <==  ||
" =====================

" =============================================================
" GENERAL SETTINGS
" =============================================================

syntax on
set nocompatible
set number
set relativenumber
set cursorline
set cursorlineopt=number
set numberwidth=2
set history=500
set encoding=utf-8
set mouse=a
set autoread
set nowrap
set nobackup
set nowb
set noswapfile
au FocusGained,BufEnter * silent! checktime
au BufRead,BufNewFile /tmp/zsh* set filetype=zsh
filetype plugin on
filetype indent on
command! Q qa
command! W w
packadd! comment
packadd! hlyank
  let g:hlyank_hlgroup = 'Yank'
set viminfo+=n~/.local/state/vim/info
if $TERM == 'linux' | set t_Co=16 | endif
set wildmenu
set lazyredraw
set ruler
set hidden
set belloff=all
set noerrorbells
set novisualbell
set t_vb=
set tm=1000
set list
set fillchars=vert:│,fold:▼,foldopen:▼,foldclose:►,eob:\ ,lastline:@
set listchars=tab:▸\ ,trail:-,nbsp:␣
set ww=b,s,<,>,[,] "sets what characters can wrap text from first/last char of line to last/first of the previous/next.
set foldcolumn=1
set confirm
set noequalalways
set switchbuf=useopen,usetab,newtab
set helpheight=30

set notermguicolors
colorscheme default

" === Set cursor shape based on mode ===
let &t_SI .= "\<Esc>[6 q" " Insert mode: steady vertical bar
let &t_SR .= "\<Esc>[4 q" " Replace mode: steady underline
let &t_EI .= "\<Esc>[2 q" " Normal mode: steady block

augroup CmdlineCursorFix
  autocmd!
  autocmd VimEnter * call echoraw(&t_EI)
  autocmd CmdlineEnter * call echoraw(&t_SI)
  autocmd CmdlineLeave * call echoraw(&t_EI)
  autocmd CmdWinEnter * call echoraw(&t_EI)
augroup END

" === Tabs & Indentation ===
set tabstop=2
set shiftwidth=2
set expandtab
set autoindent
set smartindent

" === Search ===
set hlsearch
set incsearch
set ignorecase
set smartcase

" =============================================================
" FILE EXPLORER
" =============================================================

" === Setting Newtrw Options ===
let g:netrw_banner = 0          " Hide top banner
let g:netrw_liststyle = 3       " Use tree view
let g:netrw_browse_split = 3    " Open files in new tab
let g:netrw_winsize = 18        " Set width to 20%
let g:netrw_dirhistmax = 0

" === Custom Styling ===
function! s:NetrwStyle() abort
  setlocal cursorlineopt=screenline
  setlocal statusline=%#StModeMld#%=[\ NETRW\ ]%=

  setlocal conceallevel=2
  setlocal concealcursor=nvic
  syntax match netrwTreeBar /|/ containedin=ALL conceal cchar=│
  hi! Conceal ctermfg=5 ctermbg=NONE
  if &t_Co >= 16 | hi! Conceal ctermfg=8 ctermbg=NONE | endif
endfunction

augroup NetrwCursorChange
  autocmd!
  autocmd FileType netrw call s:NetrwStyle()

  autocmd FileType netrw silent !echo -ne '\033[6 q\033]12;black\007'
  autocmd BufEnter * if &filetype == 'netrw' | silent !echo -ne '\033[6 q\033]12;black\007'
  autocmd BufLeave * if &filetype == 'netrw' | silent !echo -ne '\033[2 q\033]12;112\007'
  autocmd VimLeave * silent !echo -ne '\033[2 q\033]12;112\007'
augroup END

" =============================================================
" STATUSLINE
" =============================================================

set laststatus=2
set noshowmode

function! Statusline()

  if $__ASCIILIMIT == 1 " limit character set to extended ascii (code page 347)
    let l:sep1='▒' | let l:sep2='▒' | let l:sep3=' │ '
  else
    let l:sep1='' | let l:sep2='' | let l:sep3='  '
  endif

  if &t_Co <= 8 " set colors depending on console's display capability
    let l:bg1='0'   | let l:bg2='0'   | let l:deets='6'
  elseif &t_Co <= 16
    let l:bg1='8'   | let l:bg2='8'   | let l:deets='14'
  else
    let l:bg1='61' | let l:bg2='8' | let l:deets='14'
  endif

  let l:mode = mode()  | let l:curmode='UNKNOWN' | let l:colorA='4' | let l:colorB='15' " initialize variables
  if l:mode==#'n'      | let l:curmode='NORMAL'  | let l:colorA='4' | let l:colorB='12' | endif
  if l:mode==#'i'      | let l:curmode='INSERT'  | let l:colorA='2' | let l:colorB='10' | endif
  if l:mode==#'R'      | let l:curmode='REPLACE' | let l:colorA='1' | let l:colorB='9'  | endif
  if l:mode==#'v'      | let l:curmode='VISUAL'  | let l:colorA='5' | let l:colorB='13' | endif
  if l:mode==#'V'      | let l:curmode='V-LINE'  | let l:colorA='5' | let l:colorB='13' | endif
  if l:mode==#"\<C-v>" | let l:curmode='V-BLOCK' | let l:colorA='5' | let l:colorB='13' | endif
  if l:mode==#'c'      | let l:curmode='COMMAND' | let l:colorA='3' | let l:colorB='11' | endif

  execute "hi StMode    ctermbg=" . l:colorA . " ctermfg=15              cterm=bold"
  execute "hi StModeMld ctermbg=" . l:colorA . " ctermfg=" . l:colorB . "cterm=bold"
  execute "hi StModeAlt ctermfg=" . l:colorA . " ctermbg=" . l:bg1
  execute "hi StFile    ctermfg=15               ctermbg=" . l:bg2
  execute "hi StFileAlt ctermfg=" . l:deets . "  ctermbg=" . l:bg2
  execute "hi StSepA    ctermfg=" . l:colorA . " ctermbg=" . l:bg2
  execute "hi StSepB    ctermfg=" . l:colorA . " ctermbg=" . l:bg1
  execute "hi StSepC    ctermfg=" . l:bg1 . "    ctermbg=" . l:bg2
  if &t_Co <= 16 | hi! StModeAlt ctermfg=15 | endif

  let l:stl = ''
  let l:stl ..= '%#StMode# ' . l:curmode . ' '        " Mode Indicator
  let l:stl ..= '%#StSepA#' . l:sep1 . '%#StFileAlt# '
  let l:stl ..= '%n'                                  " Buffer Number
  let l:stl ..= '%#StFile#' . l:sep3
  let l:stl ..= '%<%f %m%r%w %='                      " File Name, Read/Wtrite/Mod/Preview flags
  let l:stl ..= '%#StSepC#' . l:sep2 . '%#StModeAlt# '
  let l:stl ..= '%Y [%{&fenc!=""?&fenc:&enc}] '       " File Type, Charater Encoding
  let l:stl ..= '%#StSepB#' . l:sep2 . '%#StMode# '
  let l:stl ..= '%p%% %l:%c '                         " File Percent, Line:Column

  return l:stl
endfunction

call Statusline()
autocmd ColorScheme * call Statusline()

set statusline=%!Statusline()

" =============================================================
" TABLINE & TABPANEL
" =============================================================

set showtabline=2

function TablineColors()
  hi! TabLineFill  ctermfg=6  ctermbg=8   cterm=none
  hi! TabLine      ctermfg=6  ctermbg=8   cterm=none
  hi! TabLineSel   ctermfg=7  ctermbg=0   cterm=bold
  hi! TabLineClose ctermfg=1  ctermbg=8   cterm=bold
endfunction

call TablineColors()
autocmd ColorScheme * call TablineColors()

" =============================================================
" FUNCTIONS
" =============================================================

function! SyntaxDebug()
  let l:stack = synstack(line('.'), col('.'))
  if empty(l:stack) | echo "No active syntax groups." | return | endif

  for l:id in l:stack
    let l:name = synIDattr(l:id, 'name')
    execute 'hi ' . l:name
    execute 'syntax list ' . l:name
    echoh String | echo "========================================" | echoh None
  endfor
endfunction

" =============================================================
" CUSTOM KEYBINDS
" =============================================================

" === General ===
nnoremap <Space> :noh<CR>
nnoremap Y y$
nnoremap U <C-r>
nnoremap <C-s> :w<CR>
inoremap <C-s> <Esc>:w<CR>a
nnoremap <M-v> <C-v>
noremap <C-f> :Lexplore!<CR>
"Open cmdline buffer
nnoremap <C-q> q:
autocmd CmdwinEnter * nnoremap <buffer> <C-q> :q<CR>
"switch window focus
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
"move line up/down using [number]+alt+j/k
nnoremap <expr> <M-j> 'mz:<C-u>execute "m+".'.v:count1.'<CR>`z'
nnoremap <expr> <M-k> 'mz:<C-u>execute "m-".'.(v:count1+1).'<CR>`z'
vnoremap <expr> <M-j> ":m'>+".v:count1."<CR>`<my`>mzgv`yo`z"
vnoremap <expr> <M-k> ":m'<-".(v:count1+1)."<CR>`>my`<mzgv`yo`z"

vnoremap < <gv
vnoremap > >gv
"inc/decrement integer
vnoremap <C-a> <C-a>gv
vnoremap <C-x> <C-x>gv

" === Leader Binds ===
nnoremap ,z :call SyntaxDebug()<CR>

" =============================================================
" HIGHLIGHTING CONFIGURATION
" =============================================================

" === Defaults ===
hi! LineNr          ctermfg=4
hi! VertSplit       ctermfg=7    ctermbg=NONE cterm=NONE
hi! CursorLineNr    ctermfg=7    cterm=NONE
hi! CursorLine      ctermfg=0    ctermbg=7    cterm=NONE
hi! Folded          ctermfg=3    ctermbg=NONE
hi! FoldColumn      ctermfg=3    ctermbg=NONE
hi! Yank            ctermfg=7    ctermbg=3    term=reverse  gui=reverse

hi! Comment         ctermfg=4    term=bold
hi! Normal          ctermfg=7    ctermbg=NONE

" === ANSI-16 ===
if &t_Co >= 16
  hi! LineNr          ctermfg=8
  hi! VertSplit       ctermfg=15   ctermbg=NONE    cterm=NONE
  hi! Search          ctermfg=0    ctermbg=11      term=reverse
  hi! CursorLine      ctermfg=NONE ctermbg=8       cterm=NONE
  hi! Folded          ctermfg=11
  hi! FoldColumn      ctermfg=11
  hi! Visual          ctermfg=NONE ctermbg=8
  hi! NonText         ctermfg=8
  hi! Yank            ctermfg=0    ctermbg=11

  hi! Ignore          ctermfg=8
  hi! Error           ctermfg=15   ctermbg=9       term=reverse
  hi! Todo            ctermfg=0    ctermbg=11      term=standout
  hi! SpecialKey      ctermfg=8
  hi! Comment         ctermfg=8    cterm=italic    term=bold
  hi! Underlined      ctermfg=12   cterm=underline
  hi! Constant        ctermfg=13
    hi! String          ctermfg=10
    hi! Character       ctermfg=9
    hi! Number          ctermfg=13
    hi! Boolean         ctermfg=13
    hi! Float           ctermfg=13
  hi! Identifier      ctermfg=9    cterm=bold
    hi! Function        ctermfg=12
  hi! Statement       ctermfg=9
    hi! Conditional     ctermfg=13
    hi! Repeat          ctermfg=11
    hi! Label           ctermfg=11
    hi! Operator        ctermfg=12
    hi! Keyword         ctermfg=13
    hi! Exception       ctermfg=9
  hi! PreProc         ctermfg=11
    hi! Include         ctermfg=12
    hi! Define          ctermfg=10
    hi! Macro           ctermfg=9
    hi! PreCondit       ctermfg=11
  hi! Type            ctermfg=11
    hi! StorageClass    ctermfg=11
    hi! Structure       ctermfg=13
    hi! Typedef         ctermfg=11
  hi! Special         ctermfg=6
    hi! SpecialChar     ctermfg=5
    hi! Tag             ctermfg=11
    hi! Delimiter       ctermfg=5
    hi! SpecialComment  ctermfg=14
    hi! Debug           ctermfg=9
endif

" === Tru-Term ===
if &t_Co >= 256
  hi! Visual          ctermfg=NONE      ctermbg=61
  hi! MatchParen      ctermbg=61
  hi! Question        ctermfg=208
  hi! Yank            ctermfg=15        ctermbg=208

  "constant
  hi! Constant        ctermfg=208
    hi! Number          ctermfg=208
    hi! Boolean         ctermfg=208
    hi! Float           ctermfg=208
  "special
    hi! SpecialChar     ctermfg=166
    hi! Delimiter       ctermfg=166
endif


" ==================
" -> SHELL-SYNTAX <-
" ==================

if &t_Co >= 16
  "constant
  hi! shEcho          ctermfg=9
  "identifier
  hi! shVariable      ctermfg=7
  "statement
  hi! shStatement     ctermfg=12
    hi! shLoop          ctermfg=11
    hi! bashStatement   ctermfg=13
  hi! shQuote         ctermfg=10
  hi! shCurlyIn       ctermfg=12
  hi! shTestOpr       ctermfg=12
  hi! shOperator      ctermfg=5
    hi! shDerefOp       ctermfg=14
  "preproc
  hi! shArithRegion   ctermfg=14
  "special
  hi! shCommandSub    ctermfg=9
  hi! shArithmetic    ctermfg=12
  hi! shVarAssign     ctermfg=12
endif

if &t_Co >= 256
  "statement
  hi! shOperator      ctermfg=166
endif

" =============================================================
" CLIPBOARD INTERGRATION
" =============================================================

set clipboard=unnamedplus

" === Wayland Clipboard ===
if !exists('g:loaded_wayland_clipboard') && executable('wl-copy') && $XDG_SESSION_TYPE == 'wayland'
  let g:loaded_wayland_clipboard = 1 | let g:WLC_plus_to_w = exists('g:wayland_clipboard_plus_to_w') ? g:wayland_clipboard_plus_to_w : !has('clipboard') || empty($DISPLAY)
  if exists('g:wayland_clipboard_no_plus_to_w') | let g:WLC_plus_to_w = 0 | endif | if g:WLC_plus_to_w | nnoremap "+ "w | vnoremap "+ "w | endif
  let g:WLC_copy_command = exists('g:wayland_clipboard_copy_command') ? g:wayland_clipboard_copy_command : 'wl-copy' | let g:WLC_copy_args = exists('g:wayland_clipboard_copy_args') ? g:wayland_clipboard_copy_args : []
  function! g:WLC_unnamedplus()
    return &clipboard =~ 'unnamedplus' || (exists('g:wayland_clipboard_unnamedplus') && g:wayland_clipboard_unnamedplus)
  endfunction
  function! g:WLC_WaylandYank()
    if v:event['regname'] == '+' || (v:event['regname'] == 'w' && g:WLC_plus_to_w) || (v:event['regname'] == '' && g:WLC_unnamedplus())
      let job = job_start([g:WLC_copy_command] + g:WLC_copy_args, { "in_io": "pipe", "out_io": "null", "err_io": "null", "stoponexit": "", })
      call ch_sendraw(job, getreg(v:event['regname'])) | call ch_close(job) | let g:WLC_last_job = job | endif
  endfunction
  augroup waylandyank | autocmd! | autocmd TextYankPost * call g:WLC_WaylandYank() | augroup END
  let g:WLC_paste_command = exists('g:wayland_clipboard_paste_command') ? g:wayland_clipboard_paste_command : 'wl-paste --no-newline'
  let g:WLC_paste_args = exists('g:wayland_clipboard_paste_args') ? g:wayland_clipboard_paste_args : [] | let g:WLC_paste_args_str = empty(g:WLC_paste_args) ? '' : ' ' . join(g:WLC_paste_args)
  function! g:WLC_clipboard_to_unnamed()
    silent let @"=substitute(system(g:WLC_paste_command . g:WLC_paste_args_str), "\r", '', 'g')
  endfunction
  function! g:WLC_put(p, fallback)
    if a:fallback | return a:p | endif | call g:WLC_clipboard_to_unnamed()
    return '""' . a:p
  endfunction
  function! g:WLC_ctrl_r(cr)
    call g:WLC_clipboard_to_unnamed()
    return a:cr . '"'
  endfunction
  nnoremap <expr> <silent> "+p g:WLC_put('p', v:false) | nnoremap <expr> <silent> p g:WLC_put('p', !g:WLC_unnamedplus()) | vnoremap <expr> <silent> "+p g:WLC_put('p', v:false)
  nnoremap <expr> <silent> "+P g:WLC_put('P', v:false) | nnoremap <expr> <silent> P g:WLC_put('P', !g:WLC_unnamedplus()) | vnoremap <expr> <silent> "+P g:WLC_put('P', v:false)
  vnoremap <expr> <silent> p g:WLC_put('p', !g:WLC_unnamedplus()) | inoremap <expr> <silent> <C-R><C-R>+ g:WLC_ctrl_r("\<C-R>\<C-R>") | inoremap <expr> <silent> <C-R><C-O>+ g:WLC_ctrl_r("\<C-R>\<C-O>")
  vnoremap <expr> <silent> P g:WLC_put('P', !g:WLC_unnamedplus()) | inoremap <expr> <silent> <C-R><C-P>+ g:WLC_ctrl_r("\<C-R>\<C-P>") | inoremap <expr> <silent> <C-R>+ g:WLC_ctrl_r("\<C-R>")
endif

" === X11 Clipboard ===
if !exists('g:loaded_wayland_clipboard') && !exists('g:loaded_X11_clipboard') && executable('xclip') && $XDG_SESSION_TYPE == 'x11'
  let g:loaded_X11_clipboard = 1 | let g:XCB_plus_to_w = exists('g:X11_clipboard_plus_to_w') ? g:X11_clipboard_plus_to_w : !has('clipboard') || empty($DISPLAY)
  if exists('g:X11_clipboard_no_plus_to_w') | let g:XCB_plus_to_w = 0 | endif | if g:XCB_plus_to_w | nnoremap "+ "w | vnoremap "+ "w | endif
  let g:XCB_copy_command = exists('g:X11_clipboard_copy_command') ? g:X11_clipboard_copy_command : 'xclip' | let g:XCB_copy_args = exists('g:X11_clipboard_copy_args') ? g:X11_clipboard_copy_args : ['-selection', 'clipboard']
  function! g:XCB_unnamedplus()
    return &clipboard =~ 'unnamedplus' || (exists('g:X11_clipboard_unnamedplus') && g:X11_clipboard_unnamedplus)
  endfunction
  function! g:XCB_X11Yank()
    if v:event['regname'] == '+' || (v:event['regname'] == 'w' && g:XCB_plus_to_w) || (v:event['regname'] == '' && g:XCB_unnamedplus())
      let job = job_start([g:XCB_copy_command] + g:XCB_copy_args, { "in_io": "pipe", "out_io": "null", "err_io": "null", "stoponexit": "", })
      call ch_sendraw(job, getreg(v:event['regname'])) | call ch_close(job) | let g:XCB_last_job = job | endif
  endfunction
  augroup X11yank | autocmd! | autocmd TextYankPost * call g:XCB_X11Yank() | augroup END
  let g:XCB_paste_command = exists('g:X11_clipboard_paste_command') ? g:X11_clipboard_paste_command : 'xclip -selection clipboard -o'
  let g:XCB_paste_args = exists('g:X11_clipboard_paste_args') ? g:X11_clipboard_paste_args : [] | let g:XCB_paste_args_str = empty(g:XCB_paste_args) ? '' : ' ' . join(g:XCB_paste_args)
  function! g:XCB_clipboard_to_unnamed()
    silent let @"=substitute(system(g:XCB_paste_command . g:XCB_paste_args_str), "\r", '', 'g')
  endfunction
  function! g:XCB_put(p, fallback)
    if a:fallback | return a:p | endif | call g:XCB_clipboard_to_unnamed()
    return '""' . a:p
  endfunction
  function! g:XCB_ctrl_r(cr)
    call g:XCB_clipboard_to_unnamed()
    return a:cr . '"'
  endfunction
  nnoremap <expr> <silent> "+p g:XCB_put('p', v:false) | nnoremap <expr> <silent> p g:XCB_put('p', !g:XCB_unnamedplus()) | vnoremap <expr> <silent> "+p g:XCB_put('p', v:false)
  nnoremap <expr> <silent> "+P g:XCB_put('P', v:false) | nnoremap <expr> <silent> P g:XCB_put('P', !g:XCB_unnamedplus()) | vnoremap <expr> <silent> "+P g:XCB_put('P', v:false)
  vnoremap <expr> <silent> p g:XCB_put('p', !g:XCB_unnamedplus()) | inoremap <expr> <silent> <C-R><C-R>+ g:XCB_ctrl_r("\<C-R>\<C-R>") | inoremap <expr> <silent> <C-R><C-O>+ g:XCB_ctrl_r("\<C-R>\<C-O>")
  vnoremap <expr> <silent> P g:XCB_put('P', !g:XCB_unnamedplus()) | inoremap <expr> <silent> <C-R><C-P>+ g:XCB_ctrl_r("\<C-R>\<C-P>") | inoremap <expr> <silent> <C-R>+ g:XCB_ctrl_r("\<C-R>")
endif
