function usb-mounts --description "Show mounted USB filesystems"
    set -l found 0

    for device in (lsblk -rpn -o PATH,TYPE | awk '$2 == "part" {print $1}')
        __usb_is_usb "$device" 2>/dev/null
        or continue

        for mountpoint in (findmnt -ln -S "$device" -o TARGET 2>/dev/null)
            if test $found -eq 0
                printf "%-16s %s\n" DEVICE MOUNTPOINT
                set found 1
            end

            printf "%-16s %s\n" "$device" "$mountpoint"
        end
    end

    if test $found -eq 0
        echo "No mounted USB filesystems detected."
    end
end
