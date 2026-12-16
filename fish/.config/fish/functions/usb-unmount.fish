function usb-unmount --description "Unmount a USB partition"
    if test (count $argv) -ne 1
        echo "Usage: usb-unmount /dev/sdX1" >&2
        return 1
    end

    set -l device "$argv[1]"

    __usb_require_partition "$device"
    or return 1

    if not findmnt -n -S "$device" >/dev/null 2>&1
        echo "$device is not mounted."
        return 0
    end

    sync
    udisksctl unmount -b "$device"
end
