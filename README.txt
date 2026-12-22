
Program:

    transform_icon_eu

Description:

    Remap unstructured icosahedral ICON-EU grid to target regular lat-lon grid directly via CDO
    Use CDO from our docker container 'cdo'.

Example:

    $ mkdir work
    $ cp -p sample/RAIN_CON_PT030H00M.grib2  work/
    $ bash transform_icon_eu --log-stdout ./work/RAIN_CON_PT030H00M.grib2 ./work/RAIN_CON_PT030H00M.grib2.new ; echo $?

Download:
    $ /usr/bin/curl -Ls https://github.com/roman7011/visual_weather-transform_icon_eu/archive/refs/tags/v1.2.tar.gz
