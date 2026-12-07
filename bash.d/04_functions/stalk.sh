stalk() {
    if [ -h $1 ]; then
        path="$(readlink -m $1)"
        filename=$(basename $path)
        cd $(dirname $path)
        printf "${cCyan}$1${c0} was a link pointing to ${cWhite}${filename}${c0}\n"
    elif [ "$(type -t $1)" == "function" ]; then
        shopt -s extdebug
        read -r function line path < <(declare -F $1)
        shopt -u extdebug
        filename=$(basename $path)
        cd $(dirname $path)
        printf "${cCyan}$1${c0} is a function at line ${cCyan}${line}${c0} of ${cWhite}${filename}${c0}\n"
    else
        cd $(dirname $(which $1))
    fi
}
