//! The text of the option `-h`.

use crate::bytes::{at, bfmt};
use crate::error::{WARN_ST_ENABLED, WARN_ST_ERROR};
use crate::generated::warnings::{NUM_WARNINGS, WARNING_DEFAULT, WARNING_NAMES};
use crate::limits::{LIMIT_INFO, limit_str};
use crate::output::{dfmt_list, ofmt_list};
use crate::session::Core;

// The other topics are letters of options.
const HW_ALL: u8 = 0;
const HW_OPT: u8 = 1;
const HW_ERR: u8 = 2;
const HW_LIMIT: u8 = 3;

fn help_is(with: u8, topic: u8) -> bool {
    with == HW_ALL || with == topic
}

fn help_opt(with: u8) -> bool {
    help_is(with, HW_OPT)
}

fn help_optor(with: u8, topic: u8) -> bool {
    help_opt(with) || with == topic
}

fn see(with: u8, option: &str) -> String {
    if with == HW_OPT {
        format!(" (see -h {option})")
    } else {
        String::new()
    }
}

fn topic(what: &[u8]) -> u8 {
    let lower = what.to_ascii_lowercase();
    match lower.as_slice() {
        b"" | b"-" | b"--" | b"opt" | b"run" | b"cmd" => return HW_OPT,
        b"all" => return HW_ALL,
        b"--help" | b"help" | b"list" | b"topics" | b"index" => return b'h',
        _ => {}
    }
    if lower.starts_with(b"--limit") || lower.starts_with(b"limit") {
        return HW_LIMIT;
    }
    let letter = match what {
        [b'-', letter] => *letter,
        [letter] => *letter,
        _ => return HW_ERR,
    };
    match letter {
        b'h' | b'X' | b'L' | b'f' | b'F' | b'O' | b'w' | b'M' => letter,
        b'g' => b'F',
        b'W' => b'w',
        b'?' => b'h',
        b'*' => HW_ALL,
        _ => HW_ERR,
    }
}

fn warning_line(name: &str, help: &str, state: &str) -> String {
    let gap = if name.len() > 19 {
        "\n                            "
    } else {
        " "
    };
    format!("       {name:<20}{gap}{help}{state}\n")
}

fn warning_list() -> String {
    let name = |class: usize| WARNING_NAMES.get(class).map_or("", |name| name.0);
    let mut text = String::from("      Defaults in brackets:\n");
    if let Some((name, help)) = WARNING_NAMES.last() {
        text.push_str(&format!("       {name:<20} {help}\n"));
    }
    let classes = WARNING_NAMES.iter().zip(WARNING_DEFAULT);
    for (class, ((me, help), state)) in classes.enumerate().take(NUM_WARNINGS).skip(1) {
        if class > 1 {
            let prev = name(class.wrapping_sub(1));
            let next = name(class.wrapping_add(1));
            // A group gets a line before its first member.
            for (dash, _) in me.match_indices('-').filter(|(dash, _)| *dash > 0) {
                let (prefix, group) = (me.get(..dash), me.get(..=dash));
                let (Some(prefix), Some(group)) = (prefix, group) else {
                    break;
                };
                if !next.starts_with(group) {
                    break;
                }
                let inside = prev.starts_with(prefix)
                    && prev.len() > dash
                    && at(prev.as_bytes(), dash) == b'-';
                if !inside {
                    let help = format!("all warnings prefixed with \"{group}\"");
                    text.push_str(&warning_line(prefix, &help, ""));
                }
            }
        }
        let state = if state & WARN_ST_ERROR != 0 {
            " [error]"
        } else if state & WARN_ST_ENABLED != 0 {
            " [on]"
        } else {
            " [off]"
        };
        text.push_str(&warning_line(me, help, state));
    }
    text
}

impl Core<'_> {
    pub(crate) fn help(&self, what: Option<&[u8]>) -> Vec<u8> {
        let what = what.unwrap_or_default();
        let with = topic(what);
        if with == HW_ERR {
            return bfmt!("Sorry, no help available for `", what, "'\n");
        }
        let mut text: Vec<u8> = Vec::new();
        if help_opt(with) {
            text.extend(bfmt!(
                "Usage: ",
                &self.cmd.progname,
                " [-@ response_file] [options...] [--] filename\n",
                "  Options:\n",
                "    -v (or --v)    print the NASM version number and exit\n",
                "    -@ file        response file; one command line option per line\n"
            ));
        }
        if help_optor(with, b'h') {
            text.extend(bfmt!(
                "    -h             list command line options and exit (also --help)\n"
            ));
            if with == HW_OPT {
                text.extend(bfmt!(
                    "    -h -opt        show additional help for option \"-opt\"\n"
                ));
            }
            text.extend(bfmt!(
                "    -h all         show all available command line help\n",
                "    -h topics      show list of help topics (also -h list)\n"
            ));
        }
        if help_is(with, b'h') {
            text.extend(bfmt!(
                "    -h -X          show list of error message formats\n",
                "    -h -M          show list of dependency generation options\n",
                "    -h -f          show list of object code output formats\n",
                "    -h -F          show list of debug information formats\n",
                "    -h -L          show list of list file option flags\n",
                "    -h -O          show list of optimization flags\n",
                "    -h -w          show list of warning classes and defaults\n",
                "    -h --limit     show list of resource limits and defaults\n"
            ));
        }
        if help_opt(with) {
            text.extend(bfmt!(
                "    -o outfile     write output to outfile\n",
                "    --keep-all     output files will not be removed even if an error happens\n"
            ));
        }
        if help_optor(with, b'X') {
            text.extend(bfmt!(
                "    -Xformat       specify error reporting format",
                see(with, "-X"),
                "\n"
            ));
        }
        if help_is(with, b'X') {
            text.extend(bfmt!(
                "    -Xgnu          report errors in GNU format (default)\n",
                "    -Xgcc          alias for -Xgnu\n",
                "    -Xvc           report errors in Visual Studio format\n",
                "    -Xmsvc         alias for -Xvc\n",
                "    -Xms           alias for -Xvc\n"
            ));
        }
        if help_opt(with) {
            text.extend(bfmt!(
                "    -s             redirect messages to stdout\n",
                "    -Zfile         redirect messages to file\n",
                "    --info[=lvl]   display optional informational messages\n",
                "    --debug[=lvl]  display NASM internal debugging messages\n"
            ));
        }
        if help_optor(with, b'M') {
            text.extend(bfmt!(
                "    -M...          generate Makefile dependencies",
                if with == HW_OPT {
                    " (see -h -M)"
                } else {
                    " (multiple options permitted):"
                },
                "\n"
            ));
        }
        if help_is(with, b'M') {
            text.extend(bfmt!(
                "    -M             generate Makefile dependencies on stdout\n",
                "    -MG            d:o, missing files assumed generated\n",
                "    -MF file       set Makefile dependency file\n",
                "    -MD file       assemble and generate dependencies\n",
                "    -MT file       dependency target name\n",
                "    -MQ file       dependency target name (quoted)\n",
                "    -MP            emit phony targets\n",
                "    -MW            generate output in Watcom wmake syntax\n"
            ));
        }
        if help_optor(with, b'f') {
            text.extend(bfmt!(
                "    -f format      select output file format",
                see(with, "-f"),
                "\n"
            ));
        }
        if help_is(with, b'f') {
            text.extend(ofmt_list(self.cmd.ofmt).bytes());
        }
        if help_optor(with, b'F') {
            text.extend(bfmt!(
                "    -g             generate debugging information\n",
                "    -F format      select a debugging format",
                see(with, "-F"),
                "\n",
                "    -gformat       same as -g -F format\n"
            ));
        }
        if help_is(with, b'F') {
            text.extend(dfmt_list().bytes());
        }
        if help_optor(with, b'L') {
            text.extend(bfmt!(
                "    -l listfile    write listing to a list file\n",
                "    -Lflags...     add information to the list file",
                see(with, "-L"),
                "\n"
            ));
        }
        if help_is(with, b'L') {
            text.extend(bfmt!(
                "                -L flags for general usage:\n",
                "       -Lb         show builtin macro packages (standard and %use)\n",
                "       -Lc         list the data contents of INCBIN files\n",
                "       -Ld         show byte and repeat counts in decimal, not hex\n",
                "       -Le         show the preprocessed output\n",
                "       -Lf         ignore .nolist (force output)\n",
                "       -LF         ignore [LIST -] directives (force output)\n",
                "       -Lm         show multi-line macro calls with expanded parameters\n",
                "       -Lp         output a list file every pass, in case of errors\n",
                "       -Ls         show all single-line macro definitions\n",
                "       -Lt         list the full output from TIMES and ALIGN directives\n",
                "       -L+         equivalent to -LbdefFmps\n",
                "       -L++        equivalent to -L+ -Lct\n",
                "                -L flags intended for debugging NASM:\n",
                "       -Lw         flush the output after every line (very slow!)\n",
                "       -LX         list instruction pattern line numbers from insns.xda\n",
                "       -L!         enable ALL listing options including debugging\n"
            ));
        }
        if help_optor(with, b'O') {
            text.extend(bfmt!(
                "    -Oflags...     select optimization",
                see(with, "-O"),
                "\n"
            ));
        }
        if help_is(with, b'O') {
            text.extend(bfmt!(
                "       -O0       no optimization\n",
                "       -O1       minimal optimization\n",
                "       -Ox       multipass optimization (default, recommended)\n",
                "       -Ov       display the number of passes executed at the end\n"
            ));
        }
        if help_opt(with) {
            text.extend(bfmt!(
                "    -t             assemble in limited SciTech TASM compatible mode\n",
                "    -E (or -e)     preprocess only (writes output to stdout by default)\n",
                "    -a             don't preprocess (assemble only)\n",
                "    -Ipath         add a pathname to the include file path\n",
                "    -Pfile         pre-include a file (also --include)\n",
                "    -Dmacro[=str]  pre-define a macro\n",
                "    -Umacro        undefine a macro\n"
            ));
        }
        if help_optor(with, b'w') {
            text.extend(bfmt!(
                "    -w+x           enable warning x ",
                see(with, "-w"),
                "(also -Wx)\n",
                "    -w-x           disable warning x (also -Wno-x)\n",
                "    -w[+-]error    promote all warnings to errors (also -Werror)\n",
                "    -w[+-]error=x  promote warning x to errors (also -Werror=x)\n"
            ));
        }
        if help_is(with, b'w') {
            text.extend(warning_list().bytes());
        }
        if help_opt(with) {
            text.extend(bfmt!(
                "    --pragma str   pre-executes a specific %pragma\n",
                "    --before str   add line (usually a preprocessor statement) before the input\n",
                "    --bits nn      set bits to nn (equivalent to --before \"BITS nn\")\n",
                "    --no-line      ignore %line directives in input\n",
                "    --gprefix str  prepend the given string to the names of all extern,\n",
                "                   common and global symbols (also --prefix)\n",
                "    --gpostfix str append the given string to the names of all extern,\n",
                "                   common and global symbols (also --postfix)\n",
                "    --lprefix str  prepend the given string to local symbols\n",
                "    --lpostfix str append the given string to local symbols\n",
                "    --reproducible attempt to produce run-to-run identical output\n"
            ));
        }

        if help_is(with, HW_LIMIT) {
            text.extend(bfmt!("    --limit-* val  set execution limit:\n"));
            for limit in &LIMIT_INFO {
                text.extend(
                    format!(
                        "       {:<20} {}\n       {:<20} [default {}, max {}]\n",
                        limit.name,
                        limit.help,
                        "",
                        limit_str(limit.default),
                        limit_str(limit.max)
                    )
                    .bytes(),
                );
            }
        } else if help_optor(with, HW_LIMIT) {
            text.extend(bfmt!(
                "    --limit-* val  set execution limit",
                see(with, "--limit"),
                "\n"
            ));
        }
        text
    }
}
