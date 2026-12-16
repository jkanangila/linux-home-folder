function usb-list --description "List block devices and partitions"
    lsblk -e 7 -o NAME,PATH,TRAN,SIZE,TYPE,FSTYPE,LABEL,MOUNTPOINTS | grep -E 'usb|TRAN'
end
