-- Configuration
local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- ----------------------------------------------------- 
-- ------------- APLICATIVOS CUSTOMIZADOS --------------
-- ----------------------------------------------------- 

-- Captura de tela e ferramentas
-- Habilitar estas linhas apenas se for instalado o aplicativo de screenshot do HyprDE (ml4w_hyde_bin_install.sh)
-- OBSERVAÇÃO: AINDA EM EDIÇÃO
-- ----------------------------------------------------- 
-- $d=[$ut|Screen Capture]
-- bindd = $mainMod Shift, P, $d color picker, exec, hyprpicker -an       -- Seletor de cores (Hex -> Clipboard)
-- bindd = $mainMod SHIFT, PRINT, $d snip, exec, hyprctl dispatch exec "[float; center; size 900 600] $HOME/.config/hyde/.local/lib/hyde/screenshot2.sh s"                   -- Print de área selecionada
-- binddl = $mainMod ALT, PRINT, $d print all, exec, hyprctl dispatch exec "[float; center; size 900 600] $HOME/.config/hyde/.local/lib/hyde/screenshot2.sh p"               -- Print de todos os monitores
-- binddl = , PRINT, $d print monitor, exec, hyprctl dispatch exec "[float; center; size 900 600] $HOME/.config/hyde/.local/lib/hyde/screenshot2.sh m"                       -- Print do monitor atual
-- bindd = $mainMod CTRL, PRINT, $d freeze and snip screen, exec, hyprctl dispatch exec "[float; center; size 900 600] $HOME/.config/hyde/.local/lib/hyde/screenshot2.sh sf" -- partial screenshot capture (frozen screen)
-- bind = SHIFT, Print, exec, grim -g "$(slurp)" - | swappy -f - -- Print de área selecionada (Requer: grim, slurp e swappy)
-- bind = CTRL, Print, exec, grim -t png /tmp/screen_freeze.png && grim -g "$(slurp)" - | swappy -f - && rm /tmp/screen_freeze.png -- Print de área selecionada (frozen screen (Requer: grim, slurp e swappy))

-- ----------------------------------------------------- 
-- ---------- CONFIGURAÇÕES DO SISTEMA -----------------
-- ----------------------------------------------------- 

-- ----------------------------------------------------- 
-- AUTOSTART (INICIALIZAÇÃO)
-- ~/.config/hypr/conf/autostart.lua
-- ----------------------------------------------------- 
hl.on("hyprland.start", function ()

-- Atualizar diretório de Wallpapers
-- https://github.com/mylinuxforwork/wallpaper
-- Instalação:
-- git clone --depth 1 https://github.com/mylinuxforwork/wallpaper ~/Imagens/wallpaper
-- Ativar esta linha apenas após clonar o repositório
hl.exec_cmd("nm-online -q -t 30 && git -C ~/Imagens/wallpaper pull --ff-only")

-- Setar Wallpaper RANDOM
hl.exec_cmd("$HOME/.config/ml4w/scripts/ml4w-wallpaper --random ~/Imagens/wallpaper")

-- Autostart do sistema
-- hl.exec_cmd("/usr/local/bin/autostart.sh")

-- ZapZap minimizado
-- hl.exec_cmd("flatpak run --command=zapzap com.rtosta.zapzap --hideStart") -- Versao Flatpak

-- Discord minimizado
-- hl.exec_cmd("flatpak run com.discordapp.Discord %U --start-minimized") -- Versao Flatpak
-- hl.exec_cmd("/usr/bin/discord %U --start-minimized") -- Versao Nativa

-- Steam em modo silencioso
-- hl.exec_cmd("flatpak run com.valvesoftware.Steam %U -silent") -- Versao Flatpak
-- hl.exec_cmd("/usr/bin/steam %U -silent") -- Versao Nativa

-- Heroic Games Launcher
-- hl.exec_cmd("flatpak run --command=heroic-run com.heroicgameslauncher.hgl") -- Versao Flatpak

-- Telegram
-- hl.exec_cmd("flatpak run --command=Telegram org.telegram.desktop -autostart") -- Versao Flatpak
-- hl.exec_cmd("/usr/bin/Telegram -autostart") -- Versao Nativa

-- Problemas ao abrir Aplicativos Flatpak:
--
-- Se nao abrir um aplicativo e o teste no Terminal mostrar este erro: 
-- bwrap: Can't make symlink at "$HOME"/.config/gtk-3.0: destination exists and is not a symlink
--
-- Renomeie o diretório gtk3 do aplicativo:
-- mv ~/.var/app/com.heroicgameslauncher.hgl/config/gtk-3.0 ~/.var/app/com.heroicgameslauncher.hgl/config/gtk-3.0.bkp
--
-- Faça esta configuraçao nos arquivos globais:
-- cp ~/.local/share/flatpak/overrides/global{,.bkp}
-- sed -i 's#xdg-config/gtk-3.0:ro;##' ~/.local/share/flatpak/overrides/global
-- sudo cp /var/lib/flatpak/overrides/global{,.bkp}
-- sudo sed -i 's#xdg-config/gtk-3.0;##' /var/lib/flatpak/overrides/global
-- Faça o mesmo para gtk-4.0:
-- mv ~/.var/app/com.heroicgameslauncher.hgl/config/gtk-4.0 ~/.var/app/com.heroicgameslauncher.hgl/config/gtk-4.0.bkp
-- sed -i 's#xdg-config/gtk-4.0:ro;##' ~/.local/share/flatpak/overrides/global
-- sudo sed -i 's#xdg-config/gtk-4.0;##' /var/lib/flatpak/overrides/global
--
-- Efeito colateral: os apps Flatpak deixam de ler o tema GTK3 e GTK4 do host e usam o padrão do sandbox. Se algum app Flatpak ficar visualmente diferente, é por isso.
--
-- Para desfazer esta configuraçao, faça:
-- mv ~/.local/share/flatpak/overrides/global{.bkp,}
-- sudo mv /var/lib/flatpak/overrides/global{.bkp,}

end)

-- ----------------------------------------------------- 
-- Key Bindings
-- ~/.config/hypr/conf/keybindings/default.lua
-- ----------------------------------------------------- 

-- Windows
hl.bind(mainMod .. " + DELETE", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle Floating" }) -- Janela flutuante
hl.bind(mainMod .. " + SHIFT + DELETE", hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-toggle-allfloat"), { description = "Toggle floating for all windows of workspace" }) -- Janela flutuante em todas as areas de trabalho
hl.bind(mainMod .. " + CTRL + UP", hl.dsp.layout("togglesplit"), { description = "Toggle split" }) -- Muda a posiçao da janela para deitado/em pe
hl.bind(mainMod .. " + CTRL + DOWN", hl.dsp.layout("swapsplit"), { description = "Swapsplit" }) -- Muda o lado da janela. Ex.: Se na direita, vai para a esquerda. E vice-versa

-- Este atalho não funciona mesmo com "unbind > bind" e não tenho idéia de como resolve
-- hl.unbind(mainMod .. " + ALT + left")
-- hl.bind(mainMod .. " + ALT + left", hl.dsp.window.swap({ direction = "l" }), { description = "Swap tiled window left" })

-- Action

-- Screenshots: substituir os atalhos padrão do ML4W
-- Pacotes necessários: hyprshot satty wl-clipboard
hl.unbind(mainMod .. " + PRINT")
hl.unbind(mainMod .. " + ALT + F")
hl.unbind(mainMod .. " + ALT + S") 
hl.bind(mainMod .. " + PRINT", hl.dsp.exec_cmd("hyprshot -m region --raw | satty --filename -"), { description = "Screenshot: select area and annotate" }) -- Padrao jpg, mas so suporta png (Configurar em ../.config/satty/config.toml)
hl.bind(mainMod .. " + ALT + F", hl.dsp.exec_cmd("sh -c 'hyprshot -m output -o ~/Imagens/Screenshots -f \"$(date +%Y-%m-%d-%H%M%S)_screenshot.png\"'"), { description = "Take an instant full-screen screenshot" }) -- Screenshot com salvamento automatico em FullScreen da area de trabalho escolhida (Clicar para escolher)
hl.bind(mainMod .. " + ALT + S", hl.dsp.exec_cmd("sh -c 'hyprshot -m region -f \"$(date +%Y-%m-%d-%H%M%S)_screenshot.png\" -o ~/Imagens/Screenshots'"), { description = "Take an instant area screenshot" }) -- Screenshot com salvamento automatico da area selecionada

-- 
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("~/.config/hypr/scripts/launcher.sh"), { description = "Open application launcher" })
hl.bind(mainMod .. " + CTRL + DELETE", hl.dsp.exec_cmd("qs ipc call power toggle"), { description = "Start Power Menu" }) --Nao funciona
hl.bind(mainMod .. " + CTRL + DELETE", hl.dsp.exec_cmd("ml4w-powermenu toggle"), { description = "Start Power Menu" }) -- Inicia menu para Desligar/Reiniciar/Etc...
hl.bind(mainMod .. " + CTRL + HOME", hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-reload-statusbar"), { description = "Reload Status Bar" }) -- Recarregar barra superior
hl.bind(mainMod .. " + HOME", hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-toggle-statusbar"), { description = "Toggle Status Bar" }) -- Desativar/Ativar Barra superior. Melhor visivel quando "Autohide" inativo.
hl.bind(mainMod .. " + CTRL + END", hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-reload-dock"), { description = "Reload Dock" }) -- Recarregar barra inferior
hl.bind(mainMod .. " + END", hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-toggle-dock"), { description = "Toggle Dock" }) -- Desativar/Ativar Barra inferior. Melhor visivel quando "Autohide" inativo.

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + CTRL + RIGHT", hl.dsp.focus({ workspace = "e+1" }), { description = "Switch to next workspace" }) -- Vai para a area de trabalho posterior. Desde que tenha programas abertos.
hl.bind(mainMod .. " + CTRL + LEFT",   hl.dsp.focus({ workspace = "e-1" }), { description = "Switch to previous workspace" }) -- Vai para aarea de trabalho anterior. Desde que tenha programas abertos.

-- Laptop multimedia keys for volume and LCD brightness
hl.unbind("XF86AudioRaiseVolume")
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.9 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = false, repeating = true, description = "Raise volume" }) -- Quebrar limite de volume ate 190% (1.9)

-- -----------------------------------------------------
-- Input
-- ~/.config/hypr/input.lua
-- grep -i brazil /usr/share/X11/xkb/rules/base.lst
-- -----------------------------------------------------

hl.config({
    input = {
        kb_layout    = "br",
        kb_variant   = "abnt2",
        kb_model     = "pc104",
        kb_options   = "grp:alt_shift_toggle",
        kb_rules     = "",

        follow_mouse = 1,

        sensitivity  = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad     = {
            natural_scroll = true,
        },
    },
})

-- ----------------------------------------------------- 
-- ENVIRONMENT (Variaveis de Ambiente)
-- ~/.config/hypr/conf/environment.lua
-- -----------------------------------------------------
hl.env("GTK_IM_MODULE", "simple") -- Módulo para gedit. Corrige suporte a caracteres especiais
