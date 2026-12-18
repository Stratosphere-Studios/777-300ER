local mins;
fmsPages["EFISCTL152"]=createPage("EFISCTL152")
fmsPages["EFISCTL152"].getPage=function(self,pgNo,fmsID)
    local id = fmsID == "fmsL" and 0 or 1;
    local mapSelected = "     "
    local plnSelected = "     "
    local appSelected = "     "
    local vorSelected = "     "
    local ctrSelected = "     "
    local radBaro = "<      BARO;g04"
    local altimeter = ""

    local stringMins;
    if B777DR_minimums_mode[id] == 1 then
        mins = B777DR_minimums_mda[id]
    else
        mins = B777DR_minimums_dh[id]
        radBaro = "<RAD;g03       "
    end

    stringMins = pad(tostring(mins), 5) -- make sure minimums always takes up 5 spaces on the display

    if B777DR_baro_mode[id] == 0 then
        altimeter = string.format("%.02f", simDR_altimiter_setting[id+1])
    else
        altimeter = round(simDR_altimiter_setting[id+1] * 33.863892).." "
    end

    if simDR_nd_mode[id+1] == 0 then appSelected = "<SEL>"
    elseif simDR_nd_mode[id+1] == 1 then vorSelected = "<SEL>"
    elseif simDR_nd_mode[id+1] == 3 then mapSelected = "<SEL>"
    elseif simDR_nd_mode[id+1] == 4 then plnSelected = "<SEL>"
    end

    if simDR_map_hsi[id+1] == 1 then ctrSelected ="<SEL>"end

    local page={
    "      EFIS CONTROL      ",
    "                        ",
    altimeter.."        ".. appSelected .."  APP>",
    "                        ",
    radBaro.."  ".. vorSelected .."  VOR>",
    "                        ",
    stringMins.."        ".. mapSelected .."  MAP>",
    "                        ",
    "<MINS RESET  ".. plnSelected .."  PLN>",
    "                        ",
    "<RANGE INCR  ".. ctrSelected .."  CTR>",
    "             -----------",
    "<RANGE DECR     OPTIONS>"
    }
    return page
end

fmsPages["EFISCTL152"].getSmallPage=function(self,pgNo,fmsID)
    local id = fmsID == "fmsL" and 0 or 1;

    local range = ""
    local baroMode = " IN"
    local radBaro = " RAD<->    "
    local ft = "   FT "

---@diagnostic disable-next-line: cast-local-type
    range = simDR_nd_range[id+1]

    if B777DR_minimums_mode[id] == 0 then
        radBaro = "    <->BARO"
    end

    ft = string.rep(" ", tostring(mins):len()).."FT"

    if B777DR_baro_mode[id] == 1 then
        baroMode = "HPA"
    end

    return {
        "                        ",
        " BARO SET           MODE",
        "    "..baroMode,
        "RAD/BARO SEL            ",
        radBaro.."                       ",
        " MINS SET               ",
        ft.."                    ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        range.."NM                   ",
        "                        "
    }
end

fmsFunctionsDefs["EFISCTL152"]={}
fmsFunctionsDefs["EFISCTL152"]["L1"]={"setdata","BARO"}
fmsFunctionsDefs["EFISCTL152"]["L2"]={"setDisp","radBaro"}
fmsFunctionsDefs["EFISCTL152"]["L3"]={"setdata","mins"}
fmsFunctionsDefs["EFISCTL152"]["L4"]={"setDisp", "minsRst"}
fmsFunctionsDefs["EFISCTL152"]["L5"]={"setDisp", "zoomOut"}
fmsFunctionsDefs["EFISCTL152"]["L6"]={"setDisp", "zoomIn"}
fmsFunctionsDefs["EFISCTL152"]["R1"]={"setDisp", "mapMode_0"}
fmsFunctionsDefs["EFISCTL152"]["R2"]={"setDisp", "mapMode_1"}
fmsFunctionsDefs["EFISCTL152"]["R3"]={"setDisp", "mapMode_2"}
fmsFunctionsDefs["EFISCTL152"]["R4"]={"setDisp", "mapMode_3"}
fmsFunctionsDefs["EFISCTL152"]["R5"]={"setDisp", "mapMode_4"}
fmsFunctionsDefs["EFISCTL152"]["R6"]={"setpage","EFISOPTIONS152"}

fmsPages["EFISCTL152"].getNumPages=function(self, fmsID)
	return 1
end

local efisModeSmall = "   <->   <->    "

fmsPages["EFISOPTIONS152"]=createPage("EFISOPTIONS152")
fmsPages["EFISOPTIONS152"].getPage=function(self,pgNo,fmsID)
    local id = fmsID == "fmsL" and 0 or 1;

    local wxrSelected  = "     "
    local terrSelected = "     "
    local tfcSelected  = "     "
    local arptSelected = "     "
    local wptSelected  = "     "
    local staSelected  = "     "
    local mtrsSelected = "     "
    local efisModeBig   = "OFF   ADF   VOR>"

    if vor_adf[id+1] == 0 then
        efisModeBig   = "      ADF;g03      >"
        efisModeSmall = "OFF<->   <->VOR "
    elseif vor_adf[id+1] == 1 then
        efisModeBig   = "OFF;g03            >"
        efisModeSmall = "   <->ADF<->VOR "
    else
        efisModeBig   = "            VOR;g03>"
        efisModeSmall = "OFF<->ADF<->    "
    end

    if B777DR_nd_sta[id] == 1 then staSelected="<SEL>" end
    if B777DR_pfd_mtrs[id] == 1 then mtrsSelected = "<SEL>" end

    if fmsID=="fmsR" then
        if simDR_efis_tfc_fo == 1 then tfcSelected = "<SEL>" end
        if simDR_efis_terr_fo == 1 then terrSelected = "<SEL>" end
        if simDR_efis_fix_fo == 1 then wptSelected="<SEL>" end
        if simDR_efis_arpt_fo == 1 then arptSelected="<SEL>" end
        if simDR_efis_wxr_fo == 1 then wxrSelected = "<SEL>" end
    else
        if simDR_efis_tfc ==1 then tfcSelected = "<SEL>" end
        if simDR_efis_terr ==1 then terrSelected = "<SEL>" end
        if simDR_efis_fix == 1 then wptSelected="<SEL>" end
        if simDR_efis_arpt == 1 then arptSelected="<SEL>" end
        if simDR_efis_wxr == 1 then wxrSelected = "<SEL>" end
    end

    return {
        "      EFIS OPTIONS      ",
        "                        ",
        "<WXR  ".. wxrSelected .."         FPV>;r04",
        "                        ",
        "<STA  "..staSelected.." ".. terrSelected .."  TERR>;r05",
        "                        ",
        "<WPT  "..wptSelected.." "..mtrsSelected.."  MTRS>",
        "                        ",
        "<ARPT ".. arptSelected .." ".. tfcSelected .."   TFC>",
        "                        ",
        "<DATA   "..efisModeBig,
        "             -----------",
        "<RADAR;r04          CONTROL>"
    }

end

fmsPages["EFISOPTIONS152"].getSmallPage=function(self,pgNo,fmsID)
    return {
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "             SEL ADF/VOR",
        "        "..efisModeSmall,
        "                        ",
        "                        "
    }
end

fmsFunctionsDefs["EFISOPTIONS152"]={}
fmsFunctionsDefs["EFISOPTIONS152"]["L1"]={"setDisp", "wxr"}
fmsFunctionsDefs["EFISOPTIONS152"]["L2"]={"setDisp", "sta"}
fmsFunctionsDefs["EFISOPTIONS152"]["L3"]={"setDisp", "fix"}
fmsFunctionsDefs["EFISOPTIONS152"]["L4"]={"setDisp", "apt"}
--fmsFunctionsDefs["EFISOPTIONS152"]["L5"]={"setDisp",""}
fmsFunctionsDefs["EFISOPTIONS152"]["L6"]={"setpage","WXRCTL152"}
fmsFunctionsDefs["EFISOPTIONS152"]["R2"]={"setDisp", "terr"}
fmsFunctionsDefs["EFISOPTIONS152"]["R3"]={"setDisp", "mtrs"}
fmsFunctionsDefs["EFISOPTIONS152"]["R4"]={"setDisp", "tcas"}
fmsFunctionsDefs["EFISOPTIONS152"]["R5"]={"setDisp","adfvor"}
fmsFunctionsDefs["EFISOPTIONS152"]["R6"]={"setpage","EFISCTL152"}

fmsPages["EFISOPTIONS152"].getNumPages=function(self, fmsID)
	return 1
end

--*************************************************************************************--
--**                              WEATHER RADAR PAGE                                 **--
--**  Controls the X-Plane 12.3+ weather radar. The ND only shows radar returns when  **--
--**  the EFIS WXR switch is on AND the radar mode is not OFF/STBY.                   **--
--*************************************************************************************--

local wxrModeNames  = {"OFF", "TEST", "WX", "WX+T", "MAP", "TURB"}
local wxrScanNames  = {"OFF", "AUTO", "PATH", "ALL", "ELEV"}

local wxrModeCommands = {
    [0] = "sim/instruments/EFIS_wxr_radar_off",
    [1] = "sim/instruments/EFIS_wxr_radar_test",
    [2] = "sim/instruments/EFIS_wxr_radar_wx",
    [3] = "sim/instruments/EFIS_wxr_radar_wxt",
    [4] = "sim/instruments/EFIS_wxr_radar_map",
    [5] = "sim/instruments/EFIS_wxr_radar_turb"
}

local wxrScanCommands = {
    [0] = "sim/instruments/EFIS_wxr_multiscan_off",
    [1] = "sim/instruments/EFIS_wxr_multiscan_auto",
    [2] = "sim/instruments/EFIS_wxr_multiscan_on_path",
    [3] = "sim/instruments/EFIS_wxr_multiscan_all",
    [4] = "sim/instruments/EFIS_wxr_multiscan_elev"
}

local function wxrSide(fmsID)
    if fmsID == "fmsL" then return 1 end
    return 2
end

local function wxrGet(tbl, index, default)
    if tbl == nil then return default end
    local value = tbl[index]
    if value == nil then return default end
    return value
end

-- Resolve a dataref read (which may be nil if the sim build has no weather
-- radar) to a valid index by comparing against every legal value.
local function wxrIndex(value, first, last)
    for i = first, last do
        if value == i then return i end
    end
    return first
end

local function wxrRow(left, right)
    left = left or ""
    right = right or ""
    local gap = 24 - #left - #right
    if gap < 1 then gap = 1 end
    return left .. string.rep(" ", gap) .. right
end

local function wxrOnOff(value)
    if value == 1 then return "ON" end
    return "OFF"
end

local function wxrCommand(side, name)
    if side == 2 then name = name .. "_copilot" end
    local command = find_command(name)
    if command ~= nil then command:once() end
end

function fmsFunctions.wxrCtl(fmsO, action)
    local side = wxrSide(fmsO.id)

    if action == "modePrev" or action == "modeNext" then
        local mode = wxrIndex(wxrGet(simDR_efis_wxr_mode, side, 0), 0, 5)
        if action == "modePrev" then
            mode = mode - 1
            if mode < 0 then mode = 5 end
        else
            mode = mode + 1
            if mode > 5 then mode = 0 end
        end
        wxrCommand(side, wxrModeCommands[mode])

        -- Selecting a live mode also puts the radar on the ND, so the page
        -- works in one step after a cold & dark start.
        if mode ~= 0 then
            if side == 1 then
                if simDR_efis_wxr ~= 1 then wxrCommand(1, "sim/instruments/EFIS_wxr") end
            else
                if simDR_efis_wxr_fo ~= 1 then
                    local command = find_command("sim/instruments/EFIS_copilot_wxr")
                    if command ~= nil then command:once() end
                end
            end
        end
    elseif action == "gainDown" then
        wxrCommand(side, "sim/instruments/EFIS_wxr_gain_down")
    elseif action == "gainUp" then
        wxrCommand(side, "sim/instruments/EFIS_wxr_gain_up")
    elseif action == "tiltDown" then
        wxrCommand(side, "sim/instruments/EFIS_wxr_tilt_down")
    elseif action == "tiltUp" then
        wxrCommand(side, "sim/instruments/EFIS_wxr_tilt_up")
    elseif action == "stab" then
        wxrCommand(side, "sim/instruments/EFIS_wxr_stab_tog")
    elseif action == "gcs" then
        wxrCommand(side, "sim/instruments/EFIS_wxr_gcs_tog")
    elseif action == "pws" then
        wxrCommand(side, "sim/instruments/EFIS_wxr_pws_tog")
    elseif action == "autoTilt" then
        wxrCommand(side, "sim/instruments/EFIS_wxr_auto_tilt_tog")
    elseif action == "scanNext" then
        local scan = wxrIndex(wxrGet(simDR_efis_wxr_scan, side, 0), 0, 4)
        scan = scan + 1
        if scan > 4 then scan = 0 end
        wxrCommand(side, wxrScanCommands[scan])
    end
end

fmsPages["WXRCTL152"]=createPage("WXRCTL152")
fmsPages["WXRCTL152"].getPage=function(self,pgNo,fmsID)
    local side = wxrSide(fmsID)

    local mode     = wxrIndex(wxrGet(simDR_efis_wxr_mode, side, 0), 0, 5)
    local scan     = wxrIndex(wxrGet(simDR_efis_wxr_scan, side, 0), 0, 4)
    local autoTilt = wxrIndex(wxrGet(simDR_efis_wxr_auto_tilt, side, 0), 0, 1)
    local stab     = wxrIndex(wxrGet(simDR_efis_wxr_stab, side, 1), 0, 1)
    local gcs      = wxrIndex(wxrGet(simDR_efis_wxr_gcs, side, 0), 0, 1)
    local pws      = wxrIndex(wxrGet(simDR_efis_wxr_pws, side, 0), 0, 1)
    local gain     = wxrGet(simDR_efis_wxr_gain, side, 1.0)
    local tilt     = wxrGet(simDR_efis_wxr_tilt, side, 0.0)

    local ndOn = 0
    if side == 1 then
        if simDR_efis_wxr == 1 then ndOn = 1 end
    else
        if simDR_efis_wxr_fo == 1 then ndOn = 1 end
    end

    local gainText = "CAL"
    if gain < 0.95 or gain > 1.05 then
        gainText = string.format("%.2f", gain)
    end

    local tiltText = string.format("%+.1f", tilt)

    return {
        wxrRow("  WEATHER RADAR", "ND:"..wxrOnOff(ndOn)),
        "                        ",
        wxrRow("MODE <"..wxrModeNames[mode+1]..">", "MODE>"),
        "                        ",
        wxrRow("GAIN <"..gainText..">", "GAIN +"),
        "                        ",
        wxrRow("TILT <"..tiltText..">", "TILT +"),
        "                        ",
        wxrRow("STAB <"..wxrOnOff(stab)..">", "GCS <"..wxrOnOff(gcs)..">"),
        "                        ",
        wxrRow("PWS <"..wxrOnOff(pws)..">", "SCAN <"..wxrScanNames[scan+1]..">"),
        "             -----------",
        wxrRow("AUTO TILT <"..wxrOnOff(autoTilt)..">", "EFIS>")
    }
end

fmsPages["WXRCTL152"].getSmallPage=function(self,pgNo,fmsID)
    return {
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "      WXR CONTROLS      ",
        "                        ",
        "                        "
    }
end

fmsFunctionsDefs["WXRCTL152"]={}
fmsFunctionsDefs["WXRCTL152"]["L1"]={"wxrCtl", "modePrev"}
fmsFunctionsDefs["WXRCTL152"]["R1"]={"wxrCtl", "modeNext"}
fmsFunctionsDefs["WXRCTL152"]["L2"]={"wxrCtl", "gainDown"}
fmsFunctionsDefs["WXRCTL152"]["R2"]={"wxrCtl", "gainUp"}
fmsFunctionsDefs["WXRCTL152"]["L3"]={"wxrCtl", "tiltDown"}
fmsFunctionsDefs["WXRCTL152"]["R3"]={"wxrCtl", "tiltUp"}
fmsFunctionsDefs["WXRCTL152"]["L4"]={"wxrCtl", "stab"}
fmsFunctionsDefs["WXRCTL152"]["R4"]={"wxrCtl", "gcs"}
fmsFunctionsDefs["WXRCTL152"]["L5"]={"wxrCtl", "pws"}
fmsFunctionsDefs["WXRCTL152"]["R5"]={"wxrCtl", "scanNext"}
fmsFunctionsDefs["WXRCTL152"]["L6"]={"wxrCtl", "autoTilt"}
fmsFunctionsDefs["WXRCTL152"]["R6"]={"setpage", "EFISOPTIONS152"}

fmsPages["WXRCTL152"].getNumPages=function(self, fmsID)
    return 1
end