$env:AZCOPY_CONCURRENCY_VALUE = "4"
azcopy copy "$args[0]" "$args[1]" --cap-mbps 40 --block-size-mb 4 --check-length=false
