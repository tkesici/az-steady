export AZCOPY_CONCURRENCY_VALUE=4
azcopy copy "$1" "$2" --cap-mbps 40 --block-size-mb 4 --check-length=false
