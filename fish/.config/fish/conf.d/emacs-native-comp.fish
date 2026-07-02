if test -d /opt/homebrew/opt/gcc/lib/gcc/current
    set -l _gcc_paths
    for d in /opt/homebrew/opt/gcc/lib/gcc/current/gcc/*/*
        test -d $d; and set -a _gcc_paths $d
    end
    set -a _gcc_paths /opt/homebrew/opt/gcc/lib/gcc/current
    test -d /opt/homebrew/opt/libgccjit/lib/gcc/current
    and set -a _gcc_paths /opt/homebrew/opt/libgccjit/lib/gcc/current
    set -gx LIBRARY_PATH $_gcc_paths $LIBRARY_PATH
end
