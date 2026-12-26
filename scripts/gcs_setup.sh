#!/usr/bin/env bash
#
# Google Cloud Shell setup for CNX0020.
#   - Cloud Shell keeps only the home directory (5 GB) between sessions: anything installed outside it,
#     including the /home/student link, is gone when the virtual machine restarts.
#   - Everything this script installs is in the home directory, so it only has to run once.
#     It is safe to run again: the steps that are already done are skipped.
#   - /home/student is re-created at every restart by ~/.customize_environment, which Cloud Shell runs
#     as root when the virtual machine starts.
#

set -o pipefail

project_dir="$(cd "$(dirname "$0")/.." && pwd)"
log="$HOME/setup.log"
# Use the same Python version as the Codespace, from the image in .devcontainer/Dockerfile.
python_version=$(sed -n 's/^FROM .*python:\([0-9][0-9]*\.[0-9][0-9]*\).*/\1/p' "$project_dir/.devcontainer/Dockerfile")
spacy_model="en_core_web_sm-3.7.1"

export PATH="$HOME/.local/bin:$PATH"
export UV_NO_CACHE=1    # Do not keep a second copy of every package in the 5 GB home directory.

step() {
    echo "$1" | tee -a "$log"
}

fail() {
    echo "Setup failed: $1. See $log for the details." | tee -a "$log"
    exit 1
}

cd "$project_dir" || exit 1
echo "Setting up $project_dir ($(date))" | tee "$log"
[ -n "$python_version" ] || fail "could not read the Python version from .devcontainer/Dockerfile"

# The codeoss command only works in a terminal inside the editor, where VSCODE_IPC_HOOK_CLI is set. In the
# Cloud Shell terminal it only prints a message, so check now instead of after the long package install.

[ -n "$VSCODE_IPC_HOOK_CLI" ] ||
    fail "this is not the editor's terminal. From the editor menu choose Terminal > New Terminal and run the script there"

mkdir -p "$HOME/.cloudshell"
touch "$HOME/.cloudshell/no-apt-get-warning"    # Suppress the Cloud Shell ephemeral environment warning.

# Link /home/student to the home directory for the absolute paths in the book. The link is outside
# the home directory, so ~/.customize_environment creates it again every time the machine starts.

step "Linking /home/student to $HOME..."
sudo ln -sfn "$HOME" /home/student || fail "could not create /home/student"
link_command="ln -sfn '$HOME' /home/student    # CNX0020"

if ! grep -qF "$link_command" "$HOME/.customize_environment" 2> /dev/null; then
    [ -s "$HOME/.customize_environment" ] || echo "#!/bin/sh" > "$HOME/.customize_environment"
    echo "$link_command" >> "$HOME/.customize_environment"
    chmod +x "$HOME/.customize_environment"
fi

# Cloud Shell's Python may not be the version the course requires, so uv installs the Codespace's
# Python version in the home directory and creates the virtual environment with it.

if ! command -v uv > /dev/null; then
    step "Installing uv..."
    curl -LsSf https://astral.sh/uv/install.sh | env UV_NO_MODIFY_PATH=1 sh >> "$log" 2>&1 || fail "could not install uv"
fi

if [ "$(.venv/bin/python -c 'import sys; print("%d.%d" % sys.version_info[:2])' 2> /dev/null)" != "$python_version" ]; then
    step "Creating the Python $python_version virtual environment..."
    uv venv --clear --seed --python "$python_version" --managed-python .venv >> "$log" 2>&1 ||
        fail "could not create the virtual environment"
fi

# Install the packages pinned in pyproject.toml. Cloud Shell has no GPU, and the default PyTorch package
# pulls in several gigabytes of CUDA libraries that do not fit in the home directory, so PyTorch comes
# from the CPU-only index; its CPU build (e.g. 2.15.0+cpu) satisfies the pinned version.
# ipykernel (from the dev group in pyproject.toml) lets the Jupyter extension run notebooks in .venv.

step "Installing the Python packages (this takes several minutes the first time)..."
kernel_pin=$(.venv/bin/python -c "import tomllib; print(next(d for d in tomllib.load(open('pyproject.toml', 'rb'))['dependency-groups']['dev'] if d.startswith('ipykernel')))") ||
    fail "could not read the ipykernel version from pyproject.toml"
uv pip install --python .venv --torch-backend cpu -e . "$kernel_pin" >> "$log" 2>&1 ||
    fail "could not install the packages in pyproject.toml"

# Add the VS Code extensions (the same ones as the Codespace). They are installed in the home directory.
# They are installed after .venv is complete so they can find it when they start, but that is not enough:
# .venv may still be missing from Select Kernel > Python Environments until the window is reloaded, so
# gcs_tutorial.md has a step for that.

step "Installing the Visual Studio Code extensions..."
codeoss=/google/devshell/editor/code-oss-for-cloud-shell/bin/remote-cli/codeoss
"$codeoss" --install-extension ms-python.python --install-extension ms-toolsai.jupyter >> "$log" 2>&1 ||
    fail "could not install the Visual Studio Code extensions"

# The spaCy model and the NLTK data go in .venv, the same as the Codespace, with links to them in
# /home/student (the home directory) because the notebooks and the book look for them there.
# Earlier versions of this script put the real folders in the home directory; those are moved into .venv.

for data in spacy_data nltk_data; do
    if [ -d "/home/student/$data" ] && [ ! -L "/home/student/$data" ]; then
        [ ! -e ".venv/$data" ] || fail "$HOME/$data is a folder, not a link to .venv/$data; remove or rename it and run the script again"
        mv "/home/student/$data" ".venv/$data" || fail "could not move $HOME/$data into .venv"
    fi
    mkdir -p ".venv/$data"
    ln -sfn "$project_dir/.venv/$data" "/home/student/$data" || fail "could not link $HOME/$data to .venv/$data"
done

if [ ! -d .venv/spacy_data/en_core_web_sm ]; then
    step "Installing the spaCy model..."
    wheel=".venv/$spacy_model-py3-none-any.whl"
    { curl -LsSf -o "$wheel" "https://github.com/explosion/spacy-models/releases/download/$spacy_model/$spacy_model-py3-none-any.whl" &&
        .venv/bin/python -m zipfile -e "$wheel" .venv/spacy_data && rm -f "$wheel"; } >> "$log" 2>&1 ||
        fail "could not install the spaCy model"
fi

if [ ! -d .venv/nltk_data/tokenizers/punkt ]; then
    step "Installing the NLTK data..."
    .venv/bin/python -c "import nltk; nltk.download('punkt', download_dir = '.venv/nltk_data')" >> "$log" 2>&1 ||
        fail "could not download the NLTK data"
fi

# Open the README. The editor has finished loading by now, so it opens in the Markdown preview set in
# .vscode/settings.json; when the Cloud Shell launch link opens it, it comes up as plain text.

step "Opening the README..."
"$codeoss" "$project_dir/README.md" >> "$log" 2>&1 || step "Could not open the README; open it from the Explorer panel."

step "Setup completed successfully. The home directory uses $(du -sh "$HOME" 2> /dev/null | cut -f1) of 5 GB."
