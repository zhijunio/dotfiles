export PATH="$HOME/.local/bin:$PATH"

export HOMEBREW_API_DOMAIN="https://mirrors.aliyun.com/homebrew/homebrew-bottles/api"
export HOMEBREW_BOTTLE_DOMAIN="https://mirrors.aliyun.com/homebrew/homebrew-bottles"
export HOMEBREW_PIP_INDEX_URL="https://pypi.mirrors.ustc.edu.cn/simple"
export HOMEBREW_NO_AUTO_UPDATE=1

export JAVA_OPTS="-Xms1g -Xmx1g -XX:+UseG1GC -XX:+UseStringDeduplication"
export MAVEN_OPTS="-Xms1g -Xmx4g -XX:+TieredCompilation -XX:TieredStopAtLevel=1"

[[ -f ~/.env ]] && source ~/.env
[[ -f ~/.aliases ]] && source ~/.aliases
[[ -f ~/.functions ]] && source ~/.functions

if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

MISE_BIN="$HOME/.local/bin/mise"
[[ -x "$MISE_BIN" ]] && eval "$("$MISE_BIN" activate zsh)"

# gpg: 让 gpg-agent 知道该往哪个终端弹口令输入框
GPG_TTY=$(tty 2>/dev/null) && export GPG_TTY
