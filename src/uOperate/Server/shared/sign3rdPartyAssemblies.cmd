@echo off
call sign3rdPartyAssembly.cmd AttributeRouting
call sign3rdPartyAssembly.cmd AttributeRouting.Web
call sign3rdPartyAssembly.cmd AttributeRouting.Web.Http
call sign3rdPartyAssembly.cmd AttributeRouting.Web.Http.WebHost
call sign3rdPartyAssembly.cmd WebActivator

echo.
echo.
echo done!
echo.
echo.

pause