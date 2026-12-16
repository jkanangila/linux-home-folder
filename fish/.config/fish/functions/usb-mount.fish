function usb-mount --description "Mount a USB partition"
    if test (count $argv) -ne 1
        echo "Usage: usb-mount /dev/sdX1" >&2
        return 1
    end

    set -l device "$argv[1]"

    __usb_require_partition "$device"
    or return 1

    set -l target (findmnt -ln -S "$device" -o TARGET 2>/dev/null)

    if set -q target[1]
        echo "Already mounted at: $target[1]"
        return 0
    end

    udisksctl mount -b "$device"
end
