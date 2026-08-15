# login shell

export GTK_THEME=Adwaita-dark
export QT_QPA_PLATFORMTHEME=Adwaita-dark

export PATH="$PATH:$HOME/bin:/opt/openoffice4/program"

export GUILE_LOAD_PATH="$HOME/proj:$HOME/lib/guile:/usr/local/share/guile/site/3.0/"

if [ -f ~/.bashrc ]; then
    source ~/.bashrc
fi
