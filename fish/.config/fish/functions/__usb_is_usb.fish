function __usb_is_usb --description "Succeed only if a device sits on a USB disk" --argument-names device
    set -l parent (__usb_parent_disk "$device")
    or return 1

    set -l transport (lsblk -dnro TRAN "$parent" 2>/dev/null)

    if test "$transport" != usb
        echo "Error: '$device' is not identified as a USB device." >&2
        return 1
    end
end
