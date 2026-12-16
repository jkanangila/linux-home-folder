function usb-eject --description "Safely unmount and power off a USB drive"
    if test (count $argv) -ne 1
        echo "Usage: usb-eject /dev/sdX[N]" >&2
        return 1
    end

    # Accept either the disk or one of its partitions.
    set -l disk (__usb_parent_disk "$argv[1]")
    or return 1

    __usb_is_usb "$disk"
    or return 1

    echo "Preparing to eject $disk..."

    for partition in (lsblk -nrpo PATH,TYPE "$disk" | awk '$2 == "part" {print $1}')
        if findmnt -n -S "$partition" >/dev/null 2>&1
            echo "Unmounting $partition..."

            if not udisksctl unmount -b "$partition"
                echo "Error: Failed to unmount $partition." >&2
                return 1
            end
        end
    end

    sync

    if udisksctl power-off -b "$disk"
        echo "$disk powered off. It is now safe to remove."
    else
        echo "Error: Failed to power off $disk." >&2
        return 1
    end
end
