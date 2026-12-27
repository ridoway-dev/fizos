# FizOS 1-click setup recipes (accessible via `ujust <recipe>` or `fiz <recipe>`)

# Install Local AI (Ollama)
setup-ai:
    @echo "Installing Ollama (Local AI)..."
    curl -fsSL https://ollama.com/install.sh | sh
    @echo "Done! Run: ollama run llama3.2"

# Install Developer Tools via Homebrew (Node.js, Python, GitHub CLI, ripgrep, fd)
setup-dev:
    @echo "Installing Developer Tools via Homebrew..."
    brew install node python gh ripgrep fd
    @echo "Developer tools installed!"

# Configure Bengali Keyboard (ibus-m17n)
setup-bangla:
    @echo "Enabling IBus Bengali input..."
    gsettings set org.freedesktop.ibus.general preload-engines "['xkb:us::eng', 'm17n:bn:probhat', 'm17n:bn:unijoy']" || true
    @echo "Bengali input configured! Open System Settings -> Keyboard -> Virtual Keyboard -> IBus if needed."

# Open the FizOS Welcome Screen
welcome:
    /usr/local/bin/fizos-welcome

# Update FizOS system image
update:
    sudo bootc upgrade
    @echo "Update staged! Reboot to apply: systemctl reboot"

