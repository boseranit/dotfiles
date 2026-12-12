; Colemak Mod-DH mapping for ANSI boards

; Pause and unpause script with Ctrl .
^.::Suspend, Toggle

;SC010::q
;SC011::w
SC012::f
SC013::p
SC014::b
SC015::j
SC016::l
SC017::u
SC018::y
SC019::;

;SC01E::a
SC01F::r
SC020::s
SC021::t
;SC022::g
SC023::m
SC024::n
SC025::e
SC026::i
SC027::o

SC02c::x
SC02d::c
SC02e::d
;SC02f::v
SC030::z
SC031::k
SC032::h

; keyboard remappings file
#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.

; ------------------------------------------------
; Volume and brightness without Fn key for Asus TUF A15
; ------------------------------------------------
; brightness control with F7 and F8
; Variables
Increments 			:= 10 ; < lower for a more granular change, higher for larger jump in brightness 
CurrentBrightness 	:= GetCurrentBrightNess()

; Win + Numpad 5 is #Numpad5
F7::     ChangeBrightness( CurrentBrightness -= Increments ) ; decrease brightness
#Numpad5::     ChangeBrightness( CurrentBrightness := 60 ) ; default
F8::     ChangeBrightness( CurrentBrightness += Increments ) ; increase brightness

; Functions
ChangeBrightness( ByRef brightness := 60, timeout = 1 )
{
	if ( brightness >= 0 && brightness <= 100 )
	{
		For property in ComObjGet( "winmgmts:\\.\root\WMI" ).ExecQuery( "SELECT * FROM WmiMonitorBrightnessMethods" )
			property.WmiSetBrightness( timeout, brightness )	
	}
 	else if ( brightness > 100 )
 	{
 		brightness := 100
 	}
 	else if ( brightness < 0 )
 	{
 		brightness := 0
 	}
}

GetCurrentBrightNess()
{
	For property in ComObjGet( "winmgmts:\\.\root\WMI" ).ExecQuery( "SELECT * FROM WmiMonitorBrightness" )
		currentBrightness := property.CurrentBrightness	

	return currentBrightness
}

; volume control with F1 F2 F3
F1:: Volume_Mute
F2:: Volume_Down
F3:: Volume_Up
Volume_Mute:: F1
; Volume_Down:: F2
; Volume_Up:: F3
; --------------------------------------

; set CapsLock key to Backspace 

sc03a::backspace

; swap [] and {}

*$[::
    if (GetKeyState("Shift"))
        SendInput, {[ Down}
    else
        SendInput, {{ Down}
    return

*$]::
    if (GetKeyState("Shift"))
        SendInput, {] Down}
    else
        SendInput, {} Down}
    return

*$[ Up::
    if (GetKeyState("Shift"))
        SendInput, {[ Up}
    else
        SendInput, {{ Up}
    return

*$] Up::
    if (GetKeyState("Shift"))
        SendInput, {] Up}
    else
        SendInput, {} Up}
    return

; send RCtrl to Windows key
*RCtrl:: Send {RWin down}
*RCtrl up:: Send {RWin up} 

; send LWin to Ctrl
*LWin::Send {LControl down}
*LWin Up::Send {LControl up}

; send LAlt to Ctrl
*LAlt:: Send {LControl down}
*LAlt up:: Send {LControl up}

; send LCtrl to Alt
; *LCtrl:: Send {LAlt down}
; *LCtrl up:: Send {LAlt up} 

; Alt H does ctrl backspace
^SC032:: send, {Backspace down}{Backspace up}
