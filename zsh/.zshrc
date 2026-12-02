# Adapted from Oh My Zsh .zshrc template (https://github.com/ohmyzsh/ohmyzsh/blob/master/templates/zshrc.zsh-template)

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME=""

# Important variables
# USER      = $USER
# TIMESTAMP = $(date +'%s')
# DATETIME  = $(date +'%Y-%m-%dT%H:%M:%SZ')

# macOS variables
# NAME      = $(id -F)
# SYSTEM    = $(sw_vers -productName)
# VERSION   = $(sw_vers -productVersion)
# BUILD     = $(sw_vers -buildVersion)
# ADDRESS   = $(ipconfig getifaddr en0)

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
HIST_STAMPS="yyyy-mm-dd"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
    colored-man-pages
    command-not-found
    extract
    fzf
    git
    iterm2
    macos
    pip
    poetry
    pre-commit
    python
    safe-paste
    sudo
    uv
    vscode
    zsh-autosuggestions
    zsh-completions
    zsh-syntax-highlighting
)

# Detect platform
OS="$(uname -s)"
MACOS=false
LINUX=false
if [[ "$OS" == "Darwin" ]]; then
    MACOS=true
elif [[ "$OS" == "Linux" ]]; then
    LINUX=true
else
    echo "unsupported platform: $OS" >&2; return 1
fi

# Add Homebrew to PATH (must run before oh-my-zsh source for plugins)
if [[ "$MACOS" == true && -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ "$LINUX" == true && -x /home/linuxbrew/.linuxbrew/bin/brew ]]; then
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

# Source Oh My Zsh installation
ZSH_DISABLE_COMPFIX=true
source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
if [[ -n "$SSH_CONNECTION" ]]; then
    export EDITOR="vim"
else
    export EDITOR="nvim"
fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# Unset bracketed paste option
if [[ "$TERM" == dumb ]]; then
    unset zle_bracketed_paste
fi

# Starship prompt
eval "$(starship init zsh)"

# Zoxide (z command)
eval "$(zoxide init zsh)"

# Direnv (auto per-directory env)
eval "$(direnv hook zsh)"

# iTerm shell integration
export ITERM2_SQUELCH_MARK=1
if [[ -f "$HOME/.iterm2_shell_integration.zsh" ]]; then
    source "$HOME/.iterm2_shell_integration.zsh"
fi

# Multiprocessing
export OBJC_DISABLE_INITIALIZE_FORK_SAFETY="YES"

# Export Python versions
export PYTHON_STABLE="3.13.12"
export PYTHON_LATEST="3.14.3"

# Pyenv setup
if command -v pyenv &>/dev/null; then
    export PYENV_VIRTUALENV_DISABLE_PROMPT=1
    export PYENV_VERSION="$PYTHON_STABLE"
    export PYENV_ROOT="$HOME/.pyenv"
    eval "$(pyenv init - --no-rehash zsh)"
    eval "$(pyenv virtualenv-init -)"
fi

# Poetry setup
export PATH="$HOME/.local/bin:$PATH"

# SSH key paths
export DEFAULT_SSH_KEY_PATH="$HOME/.ssh/id_ed25519"
# SSH_KEY_ROOT keeps a literal "~" for ssh config files (ssh expands ~ itself);
# SSH_KEY_PATH is the expanded form for filesystem operations.
export SSH_KEY_ROOT="~/.ssh"
export SSH_KEY_PATH="$HOME/.ssh"

# Dev repo directory: the repo that supplies ~/.zshrc
export DEV_DIR="${${(%):-%x}:A:h:h}"

# Plans directory: scratch/plans beside the dev repo
export PLANS_DIR="${PLANS_DIR:-${${(%):-%x}:A:h:h:h}/scratch/plans}"

# Print sshkey usage
_sshkey_usage () {
    cat <<USAGE
Usage: sshkey <name> <email> [options]

Generate an SSH key and register it in ~/.ssh/config.

Arguments:
    name     Key name (the ~/.ssh/config Host entry)
    email    Email for the key comment

Options:
    --host=<host>    HostName for the config entry
    --user=<user>    User for the config entry
    --github         Shorthand for --host=github.com --user=git
    --default        Also copy the key to the default key path
    --copy           Copy the public key to the clipboard
    --help|-h        Show this help message

--host and --user also accept space-separated values (--host <host>).
USAGE
}

# Generate an SSH key and register it in ~/.ssh/config
sshkey () {
    # Name is the first positional arg, email the second. --host/--user set
    # the config entry (--github = --host=github.com --user=git); --default
    # also copies it to the default key path; --copy copies the public key
    # to the clipboard.

    # Parse options
    ARGS=()
    SSH_HOST=""
    SSH_USER=""
    DEFAULT=false
    COPY=false
    while [[ $# -gt 0 ]]; do
        case $1 in
            --help | -h) _sshkey_usage; return 0 ;;
            --host | --host=*)
                if [[ "$1" == *=* ]]; then
                    SSH_HOST="${1#*=}"
                elif [[ $# -ge 2 ]]; then
                    SSH_HOST="$2"
                    shift
                else
                    echo "Error: --host requires a value" >&2
                    _sshkey_usage >&2
                    return 1
                fi
                ;;
            --user | --user=*)
                if [[ "$1" == *=* ]]; then
                    SSH_USER="${1#*=}"
                elif [[ $# -ge 2 ]]; then
                    SSH_USER="$2"
                    shift
                else
                    echo "Error: --user requires a value" >&2
                    _sshkey_usage >&2
                    return 1
                fi
                ;;
            --github) SSH_HOST="github.com"; SSH_USER="git" ;;
            --default) DEFAULT=true ;;
            --copy) COPY=true ;;
            *) ARGS+=("$1") ;;
        esac
        shift
    done
    KEYNAME="${ARGS[1]}"
    EMAIL="${ARGS[2]}"
    KEYPATH="$SSH_KEY_PATH/$KEYNAME"
    KEYPATH_ROOT="$SSH_KEY_ROOT/$KEYNAME"

    # Email passed and private or public key does not exist
    if [[ -n "$EMAIL" ]] && [[ (! -f "$KEYPATH") || (! -f "$KEYPATH.pub") ]]; then
        echo "generating new ssh key for $EMAIL"
        # Make new ~/.ssh/config file if one does not exist
        SSH_CONFIG="$HOME/.ssh/config"
        if [[ ! -f "$SSH_CONFIG" ]]; then
            touch "$SSH_CONFIG"
        fi
        # Add host entry to ~/.ssh/config file
        # Append newline if file doesn't already end with one
        if [[ -s "$SSH_CONFIG" ]] && [[ "$(tail -c 1 "$SSH_CONFIG")" != "" ]]; then
            echo "" >> "$SSH_CONFIG"
        fi
        CONFIG=(
            "Host $KEYNAME"
            "  HostName $SSH_HOST"
            "  User $SSH_USER"
            "  AddKeysToAgent yes"
        )
        if [[ "$MACOS" == true ]]; then
            CONFIG+=("  UseKeychain yes")
        fi
        CONFIG+=("  IdentityFile $KEYPATH_ROOT")
        printf '%s\n' "${CONFIG[@]}" >> "$SSH_CONFIG"
        # Generate new ssh key
        ssh-keygen -t ed25519 -C "$EMAIL" -f "$KEYPATH"
        # Start ssh-agent if not running
        if [[ -z "${SSH_AUTH_SOCK:-}" ]]; then
            eval "$(ssh-agent -s)"
        fi
    fi
    if [[ "$MACOS" == true ]]; then
        ssh-add --apple-use-keychain "$KEYPATH"
    else
        ssh-add "$KEYPATH"
    fi
    # Copy as default key
    if [[ "$DEFAULT" == true ]]; then
        cp "$KEYPATH" "$DEFAULT_SSH_KEY_PATH"
        cp "$KEYPATH.pub" "$DEFAULT_SSH_KEY_PATH.pub"
    fi
    # Copy public key to clipboard
    if [[ "$COPY" == true ]]; then
        if command -v pbcopy &>/dev/null; then
            pbcopy < "$KEYPATH.pub"
        elif command -v wl-copy &>/dev/null; then
            wl-copy < "$KEYPATH.pub"
        elif command -v xclip &>/dev/null; then
            xclip -selection clipboard < "$KEYPATH.pub"
        elif command -v xsel &>/dev/null; then
            xsel --clipboard --input < "$KEYPATH.pub"
        else
            echo "no clipboard tool found; install wl-clipboard or xclip" >&2
        fi
    fi
}

# Print archive usage
_archive_usage () {
    cat <<USAGE
Usage: archive <path> [options]

Archive a directory or file to a timestamped copy in its parent's .archive/.

Arguments:
    path    Directory or file to archive

Options:
    --copy                 Copy instead of move (rsync for directories)
    --clean                Remove ignored/untracked files in the archived copy
    --exclude=<pattern>    rsync exclude pattern (repeatable; implies --copy)
    --help|-h              Show this help message

--exclude always copies, only applies to directories, and
also accepts a space-separated value (--exclude <pattern>).
USAGE
}

# Archive dirs and files
archive () {
    NOW="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"

    ARGS=()
    COPY=false
    CLEAN=false
    EXCLUDES=()
    while [[ $# -gt 0 ]]; do
        case $1 in
            --help | -h) _archive_usage; return 0 ;;
            --copy) COPY=true ;;
            --clean) CLEAN=true ;;
            --exclude | --exclude=*)
                if [[ "$1" == *=* ]]; then
                    EXCLUDES+=("${1#*=}")
                elif [[ $# -ge 2 ]]; then
                    EXCLUDES+=("$2")
                    shift
                else
                    echo "Error: --exclude requires a value" >&2
                    _archive_usage >&2
                    return 1
                fi
                # (exclude implies copy)
                COPY=true
                ;;
            *) ARGS+=("$1") ;;
        esac
        shift
    done

    if [[ -n "${ARGS[1]}" ]]; then
        FROM=$(realpath -- "${ARGS[1]}")
        NAME=$(basename -- "${ARGS[1]}")
        DIR=$(dirname -- "${ARGS[1]}")
        mkdir -p "$DIR/.archive"
        if [[ -d "$FROM" ]]; then
            TO="$DIR/.archive/$NAME ($NOW)"
            if [[ "$COPY" == true ]]; then
                rsync -a "${EXCLUDES[@]/#/--exclude=}" "$FROM/" "$TO"
            else
                mv "$FROM" "$TO"
            fi
            # --clean permanently removes ignored and untracked files in the archived copy
            if [[ "$CLEAN" == true ]] && git -C "$TO" rev-parse --is-inside-work-tree &>/dev/null; then
                (cd "$TO" && git clean -xdf) > /dev/null
            fi
        elif [[ -f "$FROM" ]]; then
            if [[ ${#EXCLUDES[@]} -gt 0 ]]; then
                echo "Error: --exclude only applies to directories" >&2
                _archive_usage >&2
                return 1
            fi
            EXT="${NAME##*.}"
            NAME="${NAME%.*}"
            TO="$DIR/.archive/$NAME ($NOW).$EXT"
            if [[ "$COPY" == true ]]; then
                cp "$FROM" "$TO"
            else
                mv "$FROM" "$TO"
            fi
        fi
    fi
}

# print agentlink usage
_agentlink_usage () {
    cat <<USAGE
Usage: agentlink [dir]

Symlink shared agent config into the current directory.

Arguments:
    dir    Source directory (default: current directory)

Options:
    --help|-h    Show this help message
USAGE
}

# link shared agent config into the current directory
# absolute targets keep links independent of the dev repo's name
agentlink () {
    if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
        _agentlink_usage
        return 0
    fi
    # resolve the optional source directory
    local DIR="${1:-$(pwd)}"
    if [[ ! -d "$DIR" ]]; then
        echo "Error: invalid source directory: $DIR" >&2
        return 1
    fi
    if [[ ! "$DIR" = /* ]]; then
        DIR="$(cd "$DIR" && pwd)" || return 1
    fi
    # resolve each source and destination
    local SOURCE DEST
    for DEST in AGENTS.md CLAUDE.md .agents .claude .codex; do
        case "$DEST" in
            AGENTS.md | CLAUDE.md)
                SOURCE="AGENTS.md"
                ;;
            *)
                SOURCE="${DEST#.}"
                ;;
        esac
        # preserve existing real files
        if [[ -e "$DEST" && ! -L "$DEST" ]]; then
            echo "skipping $DEST (exists and is not a symlink)"
            continue
        fi
        ln -sfn "$DIR/$SOURCE" "$DEST" || return 1
        echo "Linked $DEST -> $DIR/$SOURCE"
    done
}

# Print agentconf usage
_agentconf_usage () {
    cat <<USAGE
Usage: agentconf [dir] [dev]

Symlink agent config (.agents, .claude, .codex) from the dev repo into a project.

Arguments:
    dir    Project directory (default: .)
    dev    Dev repo path relative to the project (default: ../dev)
USAGE
}

# Symlink agent config into a project
agentconf () {
    if [[ "$1" == "--help" || "$1" == "-h" ]]; then
        _agentconf_usage
        return 0
    fi
    DIR="${1:-.}"
    DEV="${2:-../dev}"
    for SUB in agents claude codex; do
        DEST="$DIR/.$SUB"
        if [[ -e "$DEST" && ! -L "$DEST" ]]; then
            echo "skipping $DEST (exists and is not a symlink)"
            continue
        fi
        ln -sfn "$DEV/$SUB" "$DEST"
    done
}

# Print plan usage
_plan_usage () {
    cat <<USAGE
Usage: plan <name> <author> [options]

Initialize a timestamped plan file.

Arguments:
    name      Short descriptive name
    author    Plan author with model (e.g. "Claude (Fable 5)")

Options:
    --dir=<path>    Plans directory for this call (default: \$PLANS_DIR)
    --help|-h       Show this help message

--dir also accepts a space-separated value (--dir <path>).
USAGE
}

# Initialize a timestamped plan file
plan () {
    # Name is the first positional arg; author the second. --dir overrides
    # $PLANS_DIR for this call.
    # Writes "<directory>/<UTC timestamp>-<name>.md" with a title and author
    # header, then prints the path.

    # Parse options (show usage on --help)
    ARGS=()
    PLAN_DIR="$PLANS_DIR"
    while [[ $# -gt 0 ]]; do
        case $1 in
            --help | -h) _plan_usage; return 0 ;;
            --dir | --dir=*)
                if [[ "$1" == *=* ]]; then
                    PLAN_DIR="${1#*=}"
                elif [[ $# -ge 2 && "$2" != -* ]]; then
                    PLAN_DIR="$2"
                    shift
                else
                    echo "Error: --dir requires a value" >&2
                    _plan_usage >&2
                    return 1
                fi
                if [[ -z "$PLAN_DIR" ]]; then
                    echo "Error: --dir requires a value" >&2
                    _plan_usage >&2
                    return 1
                fi
                ;;
            -*)
                echo "Error: unknown option: $1" >&2
                _plan_usage >&2
                return 1
                ;;
            *) ARGS+=("$1") ;;
        esac
        shift
    done
    # Require name and author
    NAME="${ARGS[1]}"
    AUTHOR="${ARGS[2]}"
    if [[ ${#ARGS[@]} -ne 2 || -z "$NAME" || -z "$AUTHOR" ]]; then
        _plan_usage >&2
        return 1
    fi
    # Require a plans directory
    if [[ -z "$PLAN_DIR" ]]; then
        echo "PLANS_DIR is not set" >&2
        return 1
    fi
    # Build the timestamped plan path
    NOW="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"
    FILE="$PLAN_DIR/$NOW-$NAME.md"
    mkdir -p -- "$PLAN_DIR" || return 1
    # Derive a human title from the name (underscores -> spaces)
    TITLE="${NAME//_/ }"
    # Write the title and author header
    {
        echo "# $TITLE"
        echo ""
        echo "Written by: $AUTHOR"
    } > "$FILE" || return 1
    # Print the created path
    echo "$FILE"
}

# Print geminisync usage
_geminisync_usage () {
    cat <<USAGE
Usage: geminisync [options]

Sync global Gemini / Antigravity config from dev/gemini into ~/.gemini.

Options:
    --check      Report drift without modifying ~/.gemini (exit 1 on drift)
    --help|-h    Show this help message
USAGE
}

# Sync global Gemini / Antigravity config into ~/.gemini
geminisync () {
    if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
        _geminisync_usage
        return 0
    fi
    "$DEV_DIR/scripts/sync-gemini.sh" "$@"
}

# Warn if ~/.gemini config has drifted from dev before launching agy
agy () {
    if [[ -t 2 && -x "$DEV_DIR/scripts/sync-gemini.sh" ]]; then
        "$DEV_DIR/scripts/sync-gemini.sh" --check || echo "Run 'geminisync' to sync ~/.gemini from dev" >&2
    fi
    command agy "$@"
}
