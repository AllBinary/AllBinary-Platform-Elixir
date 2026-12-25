#!/usr/bin/env bash

# Compiles the Elixir modules the Elixir converter generated with elixirc together with the hand written runtime and the
# Elixir sources of the dependencies (META-INF/elixir/src of their jars). This project's sources are written to
# <output>/src for dependent projects and its .beam files to <output>/ebin.
# compiler is elixirc.bat. Git Bash (MSYS) needs cmd //c and Cygwin needs cmd /c; stdin is closed so cmd never waits.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -w "$6")"
read -r -a compiler_flags <<< "$7"
artifact="$8"
fail_on_error="${9:-true}"

if [ ! -d "$source_dir" ]; then
    echo "No Elixir sources: $source_dir"
    exit 0
fi

rm -rf "$output_dir" "$object_dir"
mkdir -p "$output_dir/src" "$output_dir/ebin" "$object_dir/ebin"
cp -R "$source_dir/." "$output_dir/src/"

# The runtime (with its java/... folders), the dependency sources and this project's sources are copied to one folder that
# elixirc compiles as a directory, since a list of every file is longer than the cmd.exe command line limit.
all_dir="$object_dir/all"
mkdir -p "$all_dir/runtime" "$all_dir/dependencies" "$all_dir/src"
cp -R "$runtime_dir/." "$all_dir/runtime/"
if [ -d "$dependency_dir/src" ]; then
    cp -R "$dependency_dir/src/." "$all_dir/dependencies/"
fi
cp -R "$source_dir/." "$all_dir/src/"
find "$all_dir" -type f ! -name '*.ex' -delete
# An Elixir module is named by the simple Java class name (the file name), so two Java classes of the same simple name in
# different packages (org.allbinary...CustomCustomItem and org.microemu...CustomCustomItem) would define one module twice in
# one elixirc run, which fails. Like the flat Erlang modules, one of them is kept: this project's class first, then the first
# dependency class.
declare -A module_files
while IFS= read -r file; do
    # bash builtins only (no basename/tr process per file): the file name, lower case
    key="${file##*/}"
    key="${key,,}"
    if [ -n "${module_files[$key]:-}" ]; then
        rm -f "$file"
    else
        module_files[$key]=1
    fi
done < <(find "$all_dir/src" "$all_dir/dependencies" -type f -name '*.ex')
echo "Elixir sources: $(find "$source_dir" -type f -name '*.ex' | wc -l)"

cmd_flag="/c"
if [ "$(uname -o)" = "Msys" ]; then
    cmd_flag="//c"
fi
# elixirc.bat exits with 0 even when a file does not compile, so the output is also checked for the compiler's error report
compile_log="$object_dir/elixirc.log"
cmd "$cmd_flag" "$compiler" "${compiler_flags[@]}" -o "$(cygpath -w "$object_dir/ebin")" "$(cygpath -w "$all_dir")" < /dev/null > "$compile_log" 2>&1
status=$?
cat "$compile_log"
if grep -q -E '^== Compilation error|^\*\* \(' "$compile_log"; then
    status=1
fi
if [ "$status" = "0" ]; then
    cp "$object_dir"/ebin/*.beam "$output_dir/ebin/" 2>/dev/null
    echo "Elixir compiled: $artifact"
    exit 0
fi
echo "Elixir build failed: $artifact" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
