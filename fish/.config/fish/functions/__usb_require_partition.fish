function __usb_require_partition --description "Succeed only if a device is a USB partition" --argument-names device
    if not test -b "$device"
        echo "Error: '$device' is not a valid block device." >&2
        return 1
    end

    set -l device_type (lsblk -dnro TYPE "$device" 2>/dev/null)

    if test "$device_type" != part
        echo "Error: '$device' is not a partition." >&2
        return 1
    end

    __usb_is_usb "$device"
end
