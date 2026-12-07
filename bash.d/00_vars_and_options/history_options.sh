# save a timestamp with every command
export HISTTIMEFORMAT="%F %T " 

# commands kept in memory
export HISTSIZE=100000 

# commands kept in the file
export HISTFILESIZE=100000 

# append instead of overwriting on exit
shopt -s histappend              

# write each command immediately
PROMPT_COMMAND="history -a; ${PROMPT_COMMAND}"   
