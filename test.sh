#!/bin/bash


options=""
options="--cdo-image=33033/cdo"

pwd=$(pwd)

paths=(
    $(pwd)/work/RAIN_CON_PT030H00M.grib2
    work/RAIN_CON_PT030H00M.grib2
    ./work/RAIN_CON_PT030H00M.grib2
    ../${pwd##*/}/work/RAIN_CON_PT030H00M.grib2
)


failed_paths=()

mkdir work && cp -p sample/RAIN_CON_PT030H00M.grib2 work/


for p in ${paths[@]} ; do

    echo Testing path: $p ... 
    ./transform_icon_eu ${options} --debug --log-stdout ${p} ${p}.new ; rc=$?

    [[ $rc = 0 ]] && {
        echo SUCCESS
    } || {
        echo FAILED
        failed_paths+=($p)
    }

    echo
done


echo TOTAL TESTS: ${#paths[@]}
echo FAILED TESTS: ${#failed_paths[@]}
echo


[[ ${#failed_paths[@]} = 0 ]] && {
    echo "ALL TESTS PASSED"
    exit 0
}


echo "SOME TESTS FAILED"
exit 1
