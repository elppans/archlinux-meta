#!/bin/bash

# Repositórios
temp_dir="$(mktemp -d big-comm-repo.XXXXXXXXXX)"
cd "$temp_dir" || exit 1
git clone https://github.com/elppans/big-comm-repo.git
cd big-comm-repo || exit 1
makepkg -si
cd - || exit 1
rm -rf "$temp_dir"
sudo pacman -Syyu

pacotes=(
# Pacotes retirados
# bigbashview
# bigblocks
# bigcommunity-name
# big-kernel-manager # Não há pacote
# big-mount
# big-parental-controls
# big-preload
# big-theme-colloided-adwaita
# biglinux-apps-rename
# biglinux-base-icons
# biglinux-bash-config # Depende de: ttf-meslo-nerd-font-powerlevel10k (instalar primeiro)
# gnome-shell-extension-copyous # Substituido pelo "...big-clipboard"
# biglinux-hibernate-in-swapfile-btrfs
# biglinux-improve-compatibility
# biglinux-keyring
# biglinux-l18n
# biglinux-metapackage
# biglinux-mime # Este pacote depende de pamac
# biglinux-nano-config
# biglinux-systemd-swap
# biglinux-vaapi
# community-release
# ghc-libs
# grub-theme-community
# jbig2dec
# jbig2enc
# jbigkit
# libbytesize
# mhwd-biglinux
# perl
# plymouth-theme-community
# power-profiles-daemon-biglinux
# rhvoice-brazilian-portuguese-complementary-dict-biglinux

# Principais pacotes
big-bibata-cursor-theme
big-hardware-info
bigicons-papient

biglinux-driver-manager # Agora depende de big-driver-manager-cli, que depende de nvidia-driver-assistant
biglinux-settings
comm-wallpapers-gnome
comm-gnome-config
gnome-shell-big-shot
gnome-shell-extension-big-clipboard
gnome-shell-extension-gtk4-desktop-icons-ng
numlockx
pnpm

# Pacotes adicionais
comm-skel
# comm-improve-compatibility # Este pacote faz o desenho no fastfech ficar OK depende de install-grub que não é encontrado
biglinux-bash-config
big-audio-converter
big-network-info
big-video-converter
biglinux-meta-audio-config
biglinux-noise-reduction-pipewire
# biglinux-webapps
bigocrpdf
bigrecorder
bigsudo
pipewire-biglinux-config
ttf-nerd-fonts-symbols-with-biglinux
tts-biglinux
)

yay --needed --noconfirm --removemake --sudoloop \
--assume-installed nvidia-driver-assistant \
-S "${pacotes[@]}" --overwrite \* && \
sudo pacman --assume-installed install-grub -S comm-improve-compatibility || \
return

# # Aplicativo de temas
# temp_dir="$(mktemp -d big-gnome-center.XXXXXXXXXX)"
# cd "$temp_dir" || exit 1
# SOURCE
# git clone https://github.com/elppans/big-gnome-center.git
# cd big-gnome-center/pkgbuild || exit 1
# yay --noconfirm --removemake --sudoloop -S comm-gnome-config --overwrite \*
# sed -i 's/big-comm/elppans/' PKGBUILD
# makepkg -Cris
# PACOTE
# wget -q https://github.com/elppans/big-gnome-center/releases/download/26.09.30-2326/big-gnome-center-26.09.30-2326-any.pkg.tar.zst
# sudo pacman -U big-gnome-center-26.09.30-2326-any.pkg.tar.zst
# cd - || exit 1
# rm -rf "$temp_dir"
yay --needed --noconfirm --removemake --sudoloop -S big-gnome-center

if pacman -Qq comm-skel &>/dev/null; then
	tar -c -C /etc/skel . | tar -x --skip-old-files -f - -C "$HOME"
	sudo chown -Rf "$USER":"$USER" "$HOME"
fi

if [ "$(command -v gsettings &>/dev/null)" ]; then
gsettings set org.gnome.desktop.interface accent-color 'blue'
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'
gsettings set org.gnome.desktop.interface cursor-theme "Bibata-Modern-Ice"
gsettings set org.gnome.desktop.interface icon-theme 'bigicons-papient-dark'
gsettings set org.gnome.Console custom-font 'FiraCode Nerd Font 10'
gsettings set org.gnome.Console use-system-font false
gsettings set org.gnome.Console transparency true
fi