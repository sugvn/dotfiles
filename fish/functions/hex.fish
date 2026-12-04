function hex
    set -l c (string replace '#' '' $argv[1])
    printf '\e[48;2;%d;%d;%dm        \e[0m #%s\n' \
                0x(string sub -s 1 -l 2 $c) 0x(string sub -s 3 -l 2 $c) 0x(string sub -s 5 -l 2 $c) $c
end
