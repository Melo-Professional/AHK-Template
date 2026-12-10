/************************************************************************
 * @description Help GUI
 * @author Melo (melo@meloprofessional.com)
 * @date 2026/08/16
 * @version 1.6.0
 ***********************************************************************/

#Requires AutoHotkey v2.0

ShowHelpGUI(*) {
	static MyGui := "", BackGui := ""	; ACRYLIC

	if BackGui
		return WinActivate(BackGui)	; ACRYLIC

    MyGuiTitle := "Help"
	BackGui := Gui("-SysMenu", MyGuiTitle)	; ACRYLIC

    MyGuiOptions := "+LastFound -SysMenu -Caption +Parent" BackGui.Hwnd	; ACRYLIC
    MyGui := Gui(MyGuiOptions, MyGuiTitle)
    DllCall("dwmapi\DwmSetWindowAttribute", "Ptr", BackGui.Hwnd, "UInt", 33, "Int*", 2, "UInt", 4)
    offset := 10
    MyGui.BackColor := "1b1b1b"
    WinSetTransColor("1b1b1b", MyGui.Hwnd)

    if IsSet(CustomTitleBar) {
        BackGui.Opt("-Caption")	; ACRYLIC
        titlebar := CustomTitleBar.Attach(MyGui, {	; ACRYLIC
            Title: MyGuiTitle,
            ShowIcon: false,
            Min: true,
            Max: false,
            Close: true
        })
        offset := 60
    }

    if (UseAcrylicGUI := IsSet(FrostedTheme))
        offset := 60

    ; Color Constants
	TextNormalColor				:= Settings.Theme.%CurrentActualTheme%.TextSmooth
	TextHoverColor				:= Settings.Theme.%CurrentActualTheme%.TextDefault
	BGroundNormalColor			:= Settings.Theme.%CurrentActualTheme%.Bg
	BGroundHoverColor			:= Settings.Theme.%CurrentActualTheme%.BgHover
	GitNormalColor				:= "5865F2"
	GitHoverColor				:= "5896f2"

	if UseAcrylicGUI {
		TextNormalColor			:= "f3f3f3"
		TextHoverColor			:= "FFFFFF"
;		BGroundNormalColor		:= "1b1b1b"
		BGroundHoverColor		:= "313131"
		BGroundHoverColor		:= "8b8b8b"
		GitNormalColor			:= "5865F2"
		GitHoverColor			:= "5896f2"
	}

    if UseAcrylicGUI {	; ACRYLIC
		StyleStrong := "s" Settings.GuiFontSizeBig " c" TextNormalColor " w1000", Settings.GuiFontName
		StyleNormal := "s" Settings.GuiFontSizeMedium " c" TextNormalColor " w700", Settings.GuiFontName
	} else {
		MyGui.SetFont("s" Settings.GuiFontSizeMedium, Settings.GuiFontName)
		StyleStrong := "s" Settings.GuiFontSizeBig " w600", Settings.GuiFontName
		StyleNormal := "s" Settings.GuiFontSizeMedium " w300", Settings.GuiFontName
	}
	MyGui.SetFont(StyleNormal)
	
	; Define layout constants
    GuiWidth            := 640
    BtnWidth            := 100
    MyGui.MarginX       := 50
    MyGui.MarginY       := 30

    ; 1. Icon
    try {
        MyGui.Add("Picture", "xm y" offset " w32 h32", App.Icon)
    } catch {
        MyGui.SetFont("s15 w500")
        MyGui.Add("Text", "y" offset " w32 h32", "[ i ]")
    }

    ; 2. Title and Version
    MyGui.SetFont("s" Settings.GuiFontSizeBig " w700")	; ACRYLIC
    MyGui.Add("Text", "x+15 yp vStrong_Title", App.Name)

    MyGui.SetFont("s" Settings.GuiFontSizeSmall " w400 ")
	MyGui.SetFont(StyleNormal)
    MyGui.Add("Text", "y+2 vSmooth_Version", "Version " App.Version)

    ; 3. Content
    MyGui.SetFont("s" Settings.GuiFontSizeBig " w400")
	MyGui.SetFont(StyleStrong)
    MyGui.Add("Text", "xm y+30 w" . (GuiWidth - (MyGui.MarginX * 2)), "HotKey")

    MyGui.SetFont("s" Settings.GuiFontSizeMedium " w300")
	MyGui.SetFont(StyleNormal)
    MyGui.Add("Text", "y+2 w" . (GuiWidth - (MyGui.MarginX * 2)), "Block/ unblock Internet access from any active program`nusing the shortkey defined in the tray menu.")

    MyGui.SetFont("s" Settings.GuiFontSizeBig " w400")
	MyGui.SetFont(StyleStrong)
    MyGui.Add("Text", "w" . (GuiWidth - (MyGui.MarginX * 2)), "Select from Running Programs")

    MyGui.SetFont("s" Settings.GuiFontSizeMedium " w300")
	MyGui.SetFont(StyleNormal)
    MyGui.Add("Text", "y+2 w" . (GuiWidth - (MyGui.MarginX * 2)), "Pick from curretly running process.")

    MyGui.SetFont("s" Settings.GuiFontSizeBig " w400")
	MyGui.SetFont(StyleStrong)
    MyGui.Add("Text", "w" . (GuiWidth - (MyGui.MarginX * 2)), "Select Any Program File")

    MyGui.SetFont("s" Settings.GuiFontSizeMedium " w300")
	MyGui.SetFont(StyleNormal)
    MyGui.Add("Text", "y+2 w" . (GuiWidth - (MyGui.MarginX * 2)), "Use file browser to select a program to block/unblock.")

    MyGui.SetFont("s" Settings.GuiFontSizeBig " w400")
	MyGui.SetFont(StyleStrong)
    MyGui.Add("Text", "w" . (GuiWidth - (MyGui.MarginX * 2)), "Manage Active Block Rules")

    MyGui.SetFont("s" Settings.GuiFontSizeMedium " w300")
	MyGui.SetFont(StyleNormal)
    MyGui.Add("Text", "y+2 w" . (GuiWidth - (MyGui.MarginX * 2)), "Find all currently blocked programs.")

    MyGui.SetFont("s" Settings.GuiFontSizeBig " w400")
	MyGui.SetFont(StyleStrong)
    MyGui.Add("Text", "w" . (GuiWidth - (MyGui.MarginX * 2)), "Start on Boot")

    MyGui.SetFont("s" Settings.GuiFontSizeMedium " w300")
	MyGui.SetFont(StyleNormal)
    MyGui.Add("Text", "y+2 w" . (GuiWidth - (MyGui.MarginX * 2)), "Launch this script when Windows user login.")

    MyGui.SetFont("s" Settings.GuiFontSizeSmall " w300")
	MyGui.SetFont(StyleNormal)
    MyGui.SetFont("s" Settings.GuiFontSizeSmall)
    MyGui.Add("Text", "y+20 vSmooth_Disclaimer w" . (GuiWidth - (MyGui.MarginX * 2)), "It requires administrator rights.*")
    MyGui.SetFont("s" Settings.GuiFontSizeMedium " w300")

    ; 4. Button
;	btnX := MyGui.MarginX ; left
;	btnX := (GuiWidth - BtnWidth) // 2 ; center
	btnX := GuiWidth - MyGui.MarginX - BtnWidth ; right


    if UseAcrylicGUI {
        MyGui.SetFont("s" Settings.GuiFontSizeMedium " CWhite w700", Settings.GuiFontName)
        btnSave := MyGui.Add("Text", "x" btnX " y+10 w" BtnWidth " h25 Center 0x0200 Background" BGroundNormalColor " +Border", "OK")
        btnSave.BypassTheme := true

    } else {
        MyGui.SetFont("s" Settings.GuiFontSizeMedium " w300", Settings.GuiFontName)
        btnSave := MyGui.AddButton("x" btnX " y+10 w" BtnWidth " h25 Default", "&OK")
    }

    btnSave.OnEvent("Click", CleanDestroy)
    MyGui.OnEvent("Close", CleanDestroy)
    MyGui.OnEvent("Escape", CleanDestroy)

	if IsSet(GuiTracker) {
		tracker := GuiTracker()
		tracker.AddGui := MyGui

		tracker.RegisterControl(btnSave, Map(
			"OnEnter", (ctrl) => (ctrl.SetFont("c" TextHoverColor), ctrl.Opt("+Background" BGroundHoverColor)),
			"OnLeave", (ctrl) => (ctrl.SetFont("c" TextNormalColor), ctrl.Opt("+Background" BGroundNormalColor))
		))
	}

    ; Apply Themes	; ACRYLIC
    if UseAcrylicGUI {
        ;IsSet(ApplyThemeToGui) ? ApplyThemeToGui(MyGui, "Dark") : 0
        IsSet(FrostedTheme) ? FrostedTheme.Apply(BackGui) : 0
    } else {
        if IsSet(ApplyThemeToGui) {
			ApplyThemeToGui(BackGui)
			ApplyThemeToGui(MyGui)
			WatchedGUIs.Push(BackGui)
			WatchedGUIs.Push(MyGui)
		}
    }

;    MyGui.Show("w" GuiWidth)	; ACRYLIC

    ; 1. Auto-size the child GUI in hidden state to compute dimensions
    MyGui.Show("Hide AutoSize")
    MyGui.GetPos(,, &autoWidth, &autoHeight)

    ; 3. Fit both GUIs to calculated dimensions
    BackGui.Show("w" GuiWidth " h" autoHeight)
    MyGui.Show("x0 y0 w" GuiWidth " h" autoHeight)


    CleanDestroy(*) {
        if IsSet(RemoveGuiFromArray) {
			RemoveGuiFromArray(BackGui)
			RemoveGuiFromArray(MyGui)
		}
        MyGui.Destroy()
		MyGui := ""
        BackGui.Destroy()	; ACRYLIC
		BackGui := ""
    }
}
