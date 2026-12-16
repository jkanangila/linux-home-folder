function usb-info --description "Inspect a USB storage device"
    if test (count $argv) -ne 1
        echo "Usage: usb-info /dev/sdX" >&2
        return 1
    end

    __usb_is_usb "$argv[1]"
    or return 1

    lsblk -o NAME,PATH,TRAN,SIZE,TYPE,FSTYPE,LABEL,UUID,MOUNTPOINTS "$argv[1]"
end
