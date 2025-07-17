#!/usr/bin/env tcsh

if( $?CMC_HOME == 0) then
	setenv CMC_HOME /CMC
endif

source $CMC_HOME/scripts/mentor.2015.01.csh
setenv MGC_HOME /CMC/tools/mentor/aoi_cal_2022.4_37.20

# Mentor Calibre
setenv CALIBRE_HOME /CMC/tools/mentor/aoi_cal_2022.4_37.20/
setenv PATH ${PATH}:${CALIBRE_HOME}/bin

# Mentor Document
setenv MGC_DOC_PATH /CMC/tools/mentor/docs_cal_2022.3_17.8/
setenv MGC_HTML_BROWSER /usr/bin/firefox
setenv MGC_PDF_READER /usr/bin/evince



