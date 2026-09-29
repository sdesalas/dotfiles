# ------------------------------------------------------------------------------
# Init

echo "Loading - node.zsh"

# ------------------------------------------------------------------------------
# NVM Setup and Bash completion

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# ------------------------------------------------------------------------------
# Increase Node.js HEAP size

export NODE_OPTIONS="--max_old_space_size=4000"

alias v8-8000="export NODE_OPTIONS=\"--max_old_space_size=8000\""
alias v8-1400="export NODE_OPTIONS=\"--max_old_space_size=1400\""
alias v8-800="export NODE_OPTIONS=\"--max_old_space_size=800\""

# ------------------------------------------------------------------------------
# Setup node version (used when opening terminal in VSCode)
nvm use &> /dev/null

echo "Using node: $(node -v)"

# Corepack shims live in this Node's bin, so enable after nvm use.
# Don't pin a version here — package.json "packageManager" does that per repo.
if command -v corepack >/dev/null; then
  corepack enable >/dev/null 2>&1
  export COREPACK_ENABLE_DOWNLOAD_PROMPT=0
fi

# ------------------------------------------------------------------------------
# Aliases

# NPM. Extend / override https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/npm
alias nd="npm dev"
alias nb="npm build"
alias ns="npm start"
alias nl="npm lint"
alias nt="npm test"

# Yarn. Extend / override https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/yarn
alias yd="yarn dev"
alias ys="yarn serve"
alias yb="yarn build"
alias yst="yarn start"
alias yl="yarn lint"
alias yt="yarn test"

# pnpm
alias pd="pnpm dev"
alias pb="pnpm build"
alias pst="pnpm start"
alias pl="pnpm lint"
alias pt="pnpm test"
