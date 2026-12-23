@echo on

net stop "Superfetch"
sc config "Superfetch" start= disabled

net stop "SysMain"
sc config "SysMain" start= disabled

sc stop "DiagTrack"
sc config "DiagTrack" start= disabled

sc stop "WSearch"
sc config "WSearch" start= disabled

sc stop "logi_lamparray_service"
sc config "logi_lamparray_service" start= disabled
