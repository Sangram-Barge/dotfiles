" =============================================================================
" ~/.vimrc  -  plain Vim, no plugins required (optional plugin section at end)
" Save as ~/.vimrc and restart Vim.
" =============================================================================

set nocompatible
filetype plugin indent on
syntax enable

" -----------------------------------------------------------------------------
" Leader key  (press SPACE, then a key)
" -----------------------------------------------------------------------------
let mapleader = " "
let maplocalleader = ","

" -----------------------------------------------------------------------------
" General behaviour
" -----------------------------------------------------------------------------
set encoding=utf-8
set hidden                      " switch buffers without saving
set autoread                    " reload files changed outside vim
set updatetime=300
set timeoutlen=500 ttimeoutlen=10
set backspace=indent,eol,start
set mouse=a                     " mouse support
set history=1000
set noswapfile
set nobackup
set undofile                    " persistent undo across sessions
if !isdirectory($HOME . '/.vim/undo') | call mkdir($HOME . '/.vim/undo', 'p') | endif
set undodir=$HOME/.vim/undo//

" System clipboard (macOS / Linux with +clipboard)
if has('clipboard')
  set clipboard=unnamed
  if has('unnamedplus') && !has('mac') | set clipboard=unnamedplus | endif
endif

" -----------------------------------------------------------------------------
" Visual clues
" -----------------------------------------------------------------------------
set number                      " absolute number on current line...
set relativenumber              " ...relative numbers elsewhere (great for 5j, 3k)
set cursorline                  " highlight current line
set colorcolumn=80,120          " rulers
set signcolumn=yes              " stable gutter (no jumping)
set scrolloff=8                 " keep context above/below cursor
set sidescrolloff=8
set showmatch                   " flash matching bracket
set matchtime=2
set laststatus=2                " always show status line
set showcmd                     " show partial commands
set ruler
set wildmenu                    " tab-completion menu for : commands
set wildmode=longest:full,full
set display+=lastline
set shortmess+=c
set noerrorbells visualbell t_vb=

" Show invisible characters
set list
set listchars=tab:▸\ ,trail:·,extends:›,precedes:‹,nbsp:␣

"Wrapping
set wrap
set linebreak                   " wrap at word boundaries
set breakindent
set showbreak=↪\ 

" True colour + colorscheme
if has('termguicolors')
  set termguicolors
endif
set background=dark
try
  colorscheme desert
catch
  colorscheme default
endtry

" Make visual aids stand out regardless of colorscheme
augroup CustomHighlights
  autocmd!
  autocmd ColorScheme * highlight CursorLine   cterm=NONE ctermbg=236 guibg=#2a2a2a
  autocmd ColorScheme * highlight CursorLineNr cterm=bold ctermfg=214 guifg=#ffaf00
  autocmd ColorScheme * highlight LineNr       ctermfg=244 guifg=#808080
  autocmd ColorScheme * highlight ColorColumn  ctermbg=237 guibg=#303030
  autocmd ColorScheme * highlight SpecialKey   ctermfg=238 guifg=#444444
  autocmd ColorScheme * highlight NonText      ctermfg=238 guifg=#444444
  autocmd ColorScheme * highlight Search       ctermfg=0 ctermbg=220 guifg=#000000 guibg=#ffd700
  autocmd ColorScheme * highlight IncSearch    ctermfg=0 ctermbg=208 guifg=#000000 guibg=#ff8700
  autocmd ColorScheme * highlight MatchParen   cterm=bold ctermbg=none ctermfg=red guifg=#ff5555 guibg=NONE gui=bold
  autocmd ColorScheme * highlight Visual       ctermbg=24 guibg=#264f78
  autocmd ColorScheme * highlight TrailingWS   ctermbg=red guibg=#aa3333
augroup END
doautocmd ColorScheme

" Highlight trailing whitespace
augroup TrailingWhitespace
  autocmd!
  autocmd BufWinEnter * if &buftype == '' | call matchadd('TrailingWS', '\s\+$') | endif
augroup END

" Only show cursorline in the active window
augroup ActiveWindowCursorline
  autocmd!
  autocmd WinEnter,BufEnter * setlocal cursorline
  autocmd WinLeave * setlocal nocursorline
augroup END

" Absolute numbers in insert mode, relative in normal mode
augroup NumberToggle
  autocmd!
  autocmd InsertEnter * if &number | setlocal norelativenumber | endif
  autocmd InsertLeave * if &number | setlocal relativenumber | endif
augroup END

" Cursor shape: bar in insert, block in normal, underline in replace
let &t_SI = "\e[6 q"
let &t_EI = "\e[2 q"
let &t_SR = "\e[4 q"

" Briefly flash yanked text is not built in; keep it simple with a message
set report=0

" -----------------------------------------------------------------------------
" Status line  (mode | file | flags ... filetype | encoding | line:col | %)
" -----------------------------------------------------------------------------
function! ModeName() abort
  let l:m = mode()
  return get({'n':'NORMAL','i':'INSERT','v':'VISUAL','V':'V-LINE',"\<C-v>":'V-BLOCK',
        \ 'R':'REPLACE','c':'COMMAND','t':'TERMINAL'}, l:m, l:m)
endfunction

set statusline=
set statusline+=\ %{ModeName()}\ \|
set statusline+=\ %f\ %m%r%h%w
set statusline+=%=
set statusline+=%y\ \|\ %{&fileencoding?&fileencoding:&encoding}\ \|\ %l:%c\ \|\ %p%%\ 

" -----------------------------------------------------------------------------
" Indentation
" -----------------------------------------------------------------------------
set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set smartindent
set autoindent
set shiftround

augroup FileTypeIndent
  autocmd!
  autocmd FileType go                setlocal noexpandtab tabstop=4 shiftwidth=4
  autocmd FileType java              setlocal expandtab tabstop=4 shiftwidth=4
  autocmd FileType c,cpp,rust        setlocal expandtab tabstop=4 shiftwidth=4
  autocmd FileType python            setlocal expandtab tabstop=4 shiftwidth=4
  autocmd FileType yaml,json,html,css,javascript,typescript,sh,vim,lua
        \ setlocal expandtab tabstop=2 shiftwidth=2
  autocmd FileType make              setlocal noexpandtab
  autocmd FileType markdown,gitcommit setlocal spell textwidth=80
augroup END

" -----------------------------------------------------------------------------
" Search
" -----------------------------------------------------------------------------
set hlsearch                    " highlight all matches
set incsearch                   " live search as you type
set ignorecase
set smartcase                   " case-sensitive only if you type a capital

" -----------------------------------------------------------------------------
" Folding
" -----------------------------------------------------------------------------
set foldmethod=indent
set foldlevelstart=99           " start with everything open
set foldnestmax=4

" -----------------------------------------------------------------------------
" Splits
" -----------------------------------------------------------------------------
set splitright
set splitbelow

" -----------------------------------------------------------------------------
" Built-in file explorer (netrw) tweaks
" -----------------------------------------------------------------------------
let g:netrw_banner = 0
let g:netrw_liststyle = 3       " tree view
let g:netrw_winsize = 25

" =============================================================================
" SHORTCUT MAP
" =============================================================================
"
"  <Space>w      save                       <Space>q    quit window
"  <Space>Q      quit all (no save)         <Space>x    save + quit
"  <Space>h      clear search highlight     <Space>e    toggle file explorer
"  <Space>n      toggle line numbers        <Space>r    toggle relative numbers
"  <Space>l      toggle invisible chars     <Space>p    toggle paste mode
"  <Space>s      toggle spell check         <Space>z    toggle wrap
"  <Space>cc     toggle cursor column       <Space>ev   edit vimrc
"  <Space>sv     reload vimrc               <Space>tw   strip trailing whitespace
"  <Space>b      list buffers & pick        <Space>f    find file (:find)
"  <Space>/      search in project (grep)   <Space>t    open terminal (split)
"  Ctrl-h/j/k/l  move between splits        Ctrl-arrows resize splits
"  Tab / S-Tab   next / previous buffer     <Space>d    delete buffer
"  J / K (visual) move selected lines down / up
"  < / > (visual) indent and keep selection
"  jk (insert)   escape                     Y           yank to end of line
"  n / N         next/prev match, centered  <Space>y    yank to system clipboard
"  gcc (via comment fn below): <Space>c  comment/uncomment line (n & v)
" =============================================================================

" Save / quit
nnoremap <leader>w  :w<CR>
nnoremap <leader>q  :q<CR>
nnoremap <leader>Q  :qa!<CR>
nnoremap <leader>x  :x<CR>

" Fast escape from insert mode
inoremap jk <Esc>

" Clear search highlight
nnoremap <silent> <leader>h :nohlsearch<CR>

" Make Y behave like D and C
nnoremap Y y$

" Keep search results centered
nnoremap n nzzzv
nnoremap N Nzzzv
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz

" Move by visual line when wrapped
nnoremap <expr> j v:count == 0 ? 'gj' : 'j'
nnoremap <expr> k v:count == 0 ? 'gk' : 'k'

" Window navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Window resizing
nnoremap <C-Up>    :resize +2<CR>
nnoremap <C-Down>  :resize -2<CR>
nnoremap <C-Left>  :vertical resize -2<CR>
nnoremap <C-Right> :vertical resize +2<CR>

" Splits
nnoremap <leader>v :vsplit<CR>
nnoremap <leader>- :split<CR>

" Buffers
nnoremap <Tab>   :bnext<CR>
nnoremap <S-Tab> :bprevious<CR>
nnoremap <leader>b :ls<CR>:buffer<Space>
nnoremap <leader>d :bdelete<CR>

" Find files / grep
set path+=**
nnoremap <leader>f :find<Space>
nnoremap <leader>/ :silent grep! -r "" . <Bar> copen<S-Left><S-Left><Left><Left><Left>

" Quickfix navigation
nnoremap ]q :cnext<CR>
nnoremap [q :cprev<CR>

" File explorer
nnoremap <silent> <leader>e :Lexplore<CR>

" Terminal
nnoremap <leader>t :botright terminal<CR>

" Move selected lines up/down
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

" Keep selection after indenting
vnoremap < <gv
vnoremap > >gv

" System clipboard yank / paste
nnoremap <leader>y "+y
vnoremap <leader>y "+y
nnoremap <leader>P "+p

" Toggles
nnoremap <silent> <leader>n  :set number!<CR>
nnoremap <silent> <leader>r  :set relativenumber!<CR>
nnoremap <silent> <leader>l  :set list!<CR>
nnoremap <silent> <leader>p  :set paste!<CR>
nnoremap <silent> <leader>s  :setlocal spell!<CR>
nnoremap <silent> <leader>z  :setlocal wrap!<CR>
nnoremap <silent> <leader>cc :set cursorcolumn!<CR>

" Edit / reload vimrc
nnoremap <leader>ev :edit $MYVIMRC<CR>
nnoremap <leader>sv :source $MYVIMRC<CR>:echo "vimrc reloaded"<CR>

" Strip trailing whitespace
function! StripTrailingWhitespace() abort
  let l:pos = getpos('.')
  keeppatterns %s/\s\+$//e
  call setpos('.', l:pos)
endfunction
nnoremap <silent> <leader>tw :call StripTrailingWhitespace()<CR>

" Simple comment toggle (normal + visual)
function! ToggleComment() range abort
  let l:map = {'vim':'"', 'python':'#', 'sh':'#', 'bash':'#', 'zsh':'#', 'yaml':'#',
        \ 'make':'#', 'ruby':'#', 'perl':'#', 'conf':'#', 'toml':'#', 'dockerfile':'#',
        \ 'lua':'--', 'sql':'--', 'haskell':'--',
        \ 'go':'//', 'java':'//', 'c':'//', 'cpp':'//', 'rust':'//', 'javascript':'//',
        \ 'typescript':'//', 'kotlin':'//', 'swift':'//', 'scala':'//'}
  let l:c = get(l:map, &filetype, '#')
  for l:n in range(a:firstline, a:lastline)
    let l:line = getline(l:n)
    if l:line =~ '^\s*' . escape(l:c, '/\') . '\s\?'
      call setline(l:n, substitute(l:line, '^\(\s*\)' . escape(l:c, '/\') . '\s\?', '\1', ''))
    elseif l:line !~ '^\s*$'
      call setline(l:n, substitute(l:line, '^\(\s*\)', '\1' . l:c . ' ', ''))
    endif
  endfor
endfunction
nnoremap <silent> <leader>c :call ToggleComment()<CR>
vnoremap <silent> <leader>c :call ToggleComment()<CR>

" Folds: space-z toggled via za, plus quick open/close all
nnoremap <leader>za za
nnoremap <leader>zR zR
nnoremap <leader>zM zM

" =============================================================================
" AUTOCOMMANDS
" =============================================================================
augroup General
  autocmd!
  " Jump to last cursor position when reopening a file
  autocmd BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif
  " Reload files changed outside vim
  autocmd FocusGained,BufEnter * checktime
  " Equalize splits when the terminal is resized
  autocmd VimResized * wincmd =
  " Use ripgrep if available for :grep
  if executable('rg')
    set grepprg=rg\ --vimgrep\ --smart-case
    set grepformat=%f:%l:%c:%m
  endif
augroup END

" =============================================================================
" OPTIONAL PLUGINS (vim-plug) - uncomment to use
" Install vim-plug:
"   curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
"     https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
" Then run :PlugInstall inside vim.
" =============================================================================
" call plug#begin('~/.vim/plugged')
"   Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
"   Plug 'junegunn/fzf.vim'                 " fuzzy finder (:Files, :Rg, :Buffers)
"   Plug 'itchyny/lightline.vim'            " nicer status line
"   Plug 'tpope/vim-surround'               " cs\"' to change surroundings
"   Plug 'tpope/vim-commentary'             " gcc to comment
"   Plug 'airblade/vim-gitgutter'           " git diff markers in gutter
"   Plug 'morhetz/gruvbox'                  " popular colorscheme
"   Plug 'fatih/vim-go', { 'do': ':GoUpdateBinaries' }   " Go support
" call plug#end()
"
" With fzf installed you could map:
" nnoremap <leader>f :Files<CR>
" nnoremap <leader>b :Buffers<CR>
" nnoremap <leader>/ :Rg<Space>
" colorscheme gruvbox
