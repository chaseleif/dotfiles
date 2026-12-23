" if backspace/del doesn't work right
" set t_kb=
" fix home/end messing up
" set <Home>=[7~
" set <End>=[8~
" make home/end go to start/end of file
" nnoremap (ctrl+v)(ctrl+home) to gg (beginning of file)
nnoremap [7^ gg
" nnoremap (ctrl+v)(ctrl+end) to G (end of file)
nnoremap [8^ G$
" mwheel scroll
set mouse=a
":help statusline
" status bar is line above insert/mode row
set laststatus=2
" status line text
highlight User1 cterm=bold ctermfg=DarkGreen ctermbg=Black
highlight User2 cterm=bold ctermfg=DarkBlue ctermbg=Black
" fillchar color (standout so reversed)
highlight StatusLine ctermfg=Black ctermbg=DarkBlue
highlight StatusLineNC ctermfg=Black ctermbg=DarkBlue
highlight VertSplit ctermfg=Black ctermbg=DarkBlue
" fill chars for active/inactive/vert
set fillchars+=stl:.,stlnc:.,vert:.
" let &fillchars .= ',vert:' . nr2char(0xA0)
" use non-breaking spaces \u00a0 to prevent filling in with fill chars
" [spaces] or [ tabs ]
let &statusline .= '%1*%{&expandtab ? "[spaces]" : "[\u00a0tabs\u00a0]"}%*'
" filepath/filename line:col
let &statusline .= "%1*\u00a0%F %l:%c\u00a0%*"
" split lhs and rhs with User2 color
let &statusline .= '%='
" rhs is just a non-breaking space, specify User2 color for vsplit
let &statusline .= "%2*\u00a0%*"
" with the taghelper plugin: https://github.com/mgedmin/taghelper.vim.git
" let &statusline .= "%1*%{taghelper#curtag()}%*"
set number
set tabstop=2
set softtabstop=0
set shiftwidth=2
set expandtab
set hlsearch
syntax enable
hi Comment ctermfg=LightBlue
hi Constant ctermfg=Magenta
hi Identifier ctermfg=Cyan cterm=bold
hi LineNr ctermfg=Yellow
hi PreProc ctermfg=LightBlue
hi Statement ctermfg=Yellow
hi Type ctermfg=LightGreen
set colorcolumn=81
hi ColorColumn ctermbg=DarkBlue
filetype plugin indent off
hi Search cterm=NONE ctermbg=DarkGray ctermfg=LightGreen

hi DiffAdd ctermfg=White ctermbg=DarkGreen
hi DiffChange ctermfg=None ctermbg=None
hi DiffDelete ctermfg=LightBlue ctermbg=Red
hi DiffText ctermfg=Yellow ctermbg=Red

nnoremap <silent> zx :syntax sync fromstart<CR>
nnoremap <silent> t :setlocal expandtab!<CR>

function TabsOrSpaces()
  if getfsize(bufname("%")) > 256000
    return
  endif
  let numTabs=len(filter(getbufline(bufname("%"), 1, 250), 'v:val =~ "^\\t"'))
  let numSpaces=len(filter(getbufline(bufname("%"), 1, 250), 'v:val =~ "^ "'))
  if numTabs > numSpaces
    setlocal noexpandtab tabstop=2
  endif
endfunction

if !exists("autocommands_loaded")
  let autocommands_loaded = 1
  autocmd BufReadPost * call TabsOrSpaces()
  autocmd FileType make setlocal noexpandtab tabstop=2
  autocmd BufNewFile,BufRead *.ebuild setlocal noexpandtab tabstop=2
  autocmd BufWritePost * if getline(1) =~ '^#!.*'
    \ | silent execute '!chmod +x ' . shellescape(expand('%')) | endif
endif
