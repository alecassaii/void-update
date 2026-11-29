function void-update --description "Update utility for XBPS"
    argparse 'c/check' 'h/help' -- $argv; or return 1

    if set -q _flag_help
        echo "Usage: void-update [OPZIONI]"
        echo "  -c, --check    Only checks available updates without installing"
        echo "  -h, --help     Shows this message"
        return 0
    end

    set -l cyan (set_color --bold cyan)
    set -l green (set_color --bold green)
    set -l yellow (set_color --bold yellow)
    set -l red (set_color --bold red)
    set -l reset (set_color normal)

    # 1. Controllo aggiornamenti XBPS
    echo "$cyan==> Repository sync...$reset"
    set -l updates (xbps-install -Mun)
    set -l xbps_status $status

    if test $xbps_status -ne 0
        echo "$red Error during repository check.$reset"
        return 1
    end

    if test -z "$updates"
        echo "$green No updates available.$reset"
    else
        set -l count (count $updates)
        echo "$yellow Packages to update ($count):$reset"
        printf "  %s\n" $updates

        if set -q _flag_check
            return 0
        end

        echo ""
        read -l -P "Proceed with system upgrade? [Y/n] " ans
        if test -z "$ans"; or string match -qi 'y*' -- "$ans"
            # Aggiorna prima xbps stesso se presente nella lista
            if string match -qr '^xbps-' -- $updates
                echo "$cyan--> XBPS prioritary update...$reset"
                sudo xbps-install -u xbps; or return 1
            end

            echo "$cyan--> Full system upgrade...$reset"
            sudo xbps-install -Su; or return 1
        end
    end

    if set -q _flag_check
        return 0
    end

    # 2. Messaggi e news dei pacchetti aggiornati (xtools: xnews)
    #if type -q xnews
    #    echo ""
    #    echo "$cyan==> Recent news...$reset"
    #    xnews | head -n 20
    #end

    # 3. Aggiornamento e pulizia Flatpak (se installato)
    if type -q flatpak
        echo ""
        echo "$cyan==> Flatpak update...$reset"
        flatpak update -y
        set -l unused_fp (flatpak uninstall --unused --assumeyes 2>/dev/null)
        if test -n "$unused_fp"
            echo "$green Unused Flatpak packages removed.$reset"
        end
    end

    # 4. File di configurazione .new-* (xtools: xdiff, equivalente di pacdiff)
    if type -q xdiff
        set -l new_files (xdiff -l 2>/dev/null)
        if test -n "$new_files"
            echo ""
            echo "$yellow==> Found configuration file .new to review:$reset"
            printf "  %s\n" $new_files
            read -l -P "Launch xdiff to compare/merge them now? [Y/n] " diff_ans
            if test -z "$diff_ans"; or string match -qi 'y*' -- "$diff_ans"
                sudo xdiff
            end
        end
    end

    # 5. Pulizia orfani e cache pacchetti
    echo ""
    echo "$cyan==> Cleaning orphan packages and old cache...$reset"
    sudo xbps-remove -Oo

    # 6. Pulizia vecchi kernel (vkpurge)
    if type -q vkpurge
        set -l old_kernels (vkpurge list)
        if test -n "$old_kernels"
            echo ""
            echo "$yellow==> Old kernel found:$reset"
            printf "  %s\n" $old_kernels
            read -l -P "Remove old kernel with vkpurge? [y/N] " kern_ans
            if string match -qi 'y*' -- "$kern_ans"
                sudo vkpurge rm all
            end
        end
    end

    # 7. Controllo processi con librerie obsolete (xtools: xcheckrestart)
    if type -q xcheckrestart
        set -l stale_procs (xcheckrestart 2>/dev/null)
        if test -n "$stale_procs"
            echo ""
            echo "$yellow==> Processes to restart:$reset"
            printf "  %s\n" $stale_procs
        end
    end

    # 8. Verifica necessità di riavvio per nuovo kernel
    set -l running_kernel (uname -r)
    set -l latest_kernel (ls -1 /lib/modules 2>/dev/null | sort -V | tail -n 1)
    if test -n "$latest_kernel"; and test "$running_kernel" != "$latest_kernel"
        echo ""
        echo "$red==> WARNING: running kernel ($running_kernel) is not the latest ($latest_kernel). Reboot is recommended.$reset"
    else
        echo ""
        echo "$green==> Updates complete!$reset"
    end
end
