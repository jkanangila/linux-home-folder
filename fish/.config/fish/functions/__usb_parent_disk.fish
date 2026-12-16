function __usb_parent_disk --description "Resolve a block device to its parent disk" --argument-names device
    if not test -b "$device"
        echo "Error: '$device' is not a valid block device." >&2
        return 1
    end

    set -l device_type (lsblk -dnro TYPE "$device" 2>/dev/null)

    switch "$device_type"
        case disk
            echo "$device"

        case part
            set -l parent (lsblk -dnro PKNAME "$device" 2>/dev/null)

            if test -z "$parent"
                echo "Error: Could not resolve parent disk of '$device'." >&2
                return 1
            end

            echo "/dev/$parent"

        case '*'
            echo "Error: '$device' is not a disk or partition." >&2
            return 1
    end
end
