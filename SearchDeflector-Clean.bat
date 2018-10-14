rem Registry keys for version 0.3.0 and above.
reg DELETE "HKEY_LOCAL_MACHINE\Software\Classes\SearchDeflector"
reg DELETE "HKEY_LOCAL_MACHINE\Software\SearchDeflector"
reg DELETE "HKEY_LOCAL_MACHINE\Software\RegisteredApplications" /v "SearchDeflector"

rem Registry keys for for version 0.2.3 and below.
reg DELETE "HKEY_CURRENT_USER\Software\Clients\SearchDeflector"
reg DELETE "HKEY_LOCAL_MACHINE\Software\Clients\SearchDeflector"
reg DELETE "HKEY_CLASSES_ROOT\SearchDeflector"

rem Delete the updater task from Task Scheduler.
schtasks /DELETE /F /TN "Search Deflector Updater"
