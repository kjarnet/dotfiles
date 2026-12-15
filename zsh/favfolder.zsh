# cdf: cd into a project under $FAV_FOLDER.
# Set FAV_FOLDER in ~/.localrc (not committed) to override the default.
: ${FAV_FOLDER:=$HOME/Projects}

cdf() { cd "$FAV_FOLDER/$1"; }
_cdf() { _files -W "$FAV_FOLDER"; }
compdef _cdf cdf
