@echo off
rem http://ianpicknell.blogspot.de/2009/12/adding-strong-name-to-third-party.html
set originalDir=3rdPartyOriginal
set signDir=3rdPartySigned

ILDASM %originalDir%\%1.dll /out:%signDir%\%1.il
ILASM %signDir%\%1.il /dll /resource=%signDir%\%1.res /key=uOperate.TSMServer.Api.snk

del %signDir%\%1.il
del %signDir%\%1.res

echo.
echo ####### %1 #########
echo.

pause