local Kfs_AttrEx_Text = {}
local Kfs_AttrEx_Value = {}
local KFS_ATTREX_MAX_NUM = 7
local Kfs_Base_Original_Text = {}
local Kfs_Base_Original_Value = {}
local Kfs_Base_Text = {}
local Kfs_Base_Value = {}
local Kfs_Skills = {}
local Kfs_Magic
local Kfs_Magic_Image = {}
local Kfs_Skill_ID = {}
local DataVoHon = ""
--∑Á°¢µÿ°¢ÀÆ°¢ª
local Kfs_Magic_tips = {"Thuµc tÌnh h‡n bÂng kh°c ch™ lÙi Ïnh" , "Thuµc tÌnh liÆt ho‰ kh°c ch™ v’n µc","Thuµc tÌnh lÙi Ïnh kh°c ch™ h‡n bÂng","Thuµc tÌnh v’n µc kh°c ch™ liÆt ho‰"}
local Kfs_Magic_tipsOld = {"#{WH_090817_04}" , "#{WH_090817_05}","#{WH_090817_06}","#{WH_090817_07}","#{WH_090817_08}"}
--¡¶¡ø°¢¡È∆¯°¢ÃÂ¡¶°¢…Ì∑®°¢∆Ω∫‚
local Kfs_Att_tips = {"#{WH_xml_XX(53)}" , "#{WH_xml_XX(52)}" , "#{WH_xml_XX(54)}"  , "#{WH_xml_XX(60)}" , "#{WH_xml_XX(01)}"}

local Kfs_AttrEx_Mask_L = {}
local Kfs_AttrEx_Mask_R	=	{}
local VoHon_AttrEx_Pos = {}
VoHon_AttrEx_Pos[1] = {14,16}
VoHon_AttrEx_Pos[2] = {17,19}
VoHon_AttrEx_Pos[3] = {20,22}
VoHon_AttrEx_Pos[4] = {23,25}
VoHon_AttrEx_Pos[5] = {26,28}
VoHon_AttrEx_Pos[6] = {29,31}
VoHon_AttrEx_Pos[7] = {32,34}

function Wuhun_PreLoad()
	--open or close this window
	this:RegisterEvent("TOGGLE_WUHUN_PAGE");
	--player quit game
	this:RegisterEvent("PLAYER_LEAVE_WORLD");
	--update equip
	this:RegisterEvent("REFRESH_EQUIP");
	--open or close this window Fake
	this:RegisterEvent("UI_COMMAND");
end

function Wuhun_OnLoad()
	--AttrEx text
	Kfs_AttrEx_Mask_L[1] = Wuhun_Property1_Text
	Kfs_AttrEx_Mask_L[2] = Wuhun_Property2_Text
	Kfs_AttrEx_Mask_L[3] = Wuhun_Property3_Text
	Kfs_AttrEx_Mask_L[4] = Wuhun_Property4_Text
	Kfs_AttrEx_Mask_L[5] = Wuhun_Property5_Text
	Kfs_AttrEx_Mask_L[6] = Wuhun_Property6_Text
	Kfs_AttrEx_Mask_L[7] = Wuhun_Property7_Text
	Kfs_AttrEx_Mask_L[8] = Wuhun_Property8_Text
	Kfs_AttrEx_Mask_L[9] = Wuhun_Property9_Text
	Kfs_AttrEx_Mask_L[10] = Wuhun_Property10_Text
	--AttrEx value
	Kfs_AttrEx_Mask_R[1] = Wuhun_Property1
	Kfs_AttrEx_Mask_R[2] = Wuhun_Property2
	Kfs_AttrEx_Mask_R[3] = Wuhun_Property3
	Kfs_AttrEx_Mask_R[4] = Wuhun_Property4
	Kfs_AttrEx_Mask_R[5] = Wuhun_Property5
	Kfs_AttrEx_Mask_R[6] = Wuhun_Property6
	Kfs_AttrEx_Mask_R[7] = Wuhun_Property7
	Kfs_AttrEx_Mask_R[8] = Wuhun_Property8
	Kfs_AttrEx_Mask_R[9] = Wuhun_Property9
	Kfs_AttrEx_Mask_R[10] = Wuhun_Property10

	Kfs_AttrEx_Text[1] = Wuhun_Property1_Text_UnVisible;
	Kfs_AttrEx_Text[2] = Wuhun_Property2_Text_UnVisible;
	Kfs_AttrEx_Text[3] = Wuhun_Property3_Text_UnVisible;
	Kfs_AttrEx_Text[4] = Wuhun_Property4_Text_UnVisible;
	Kfs_AttrEx_Text[5] = Wuhun_Property5_Text_UnVisible;
	Kfs_AttrEx_Text[6] = Wuhun_Property6_Text_UnVisible;
	Kfs_AttrEx_Text[7] = Wuhun_Property7_Text_UnVisible;
	Kfs_AttrEx_Text[8] = Wuhun_Property8_Text_UnVisible;
	Kfs_AttrEx_Text[9] = Wuhun_Property9_Text_UnVisible;
	Kfs_AttrEx_Text[10] = Wuhun_Property10_Text_UnVisible;

	Kfs_AttrEx_Value[1] = Wuhun_Property1_UnVisible;
	Kfs_AttrEx_Value[2] = Wuhun_Property2_UnVisible;
	Kfs_AttrEx_Value[3] = Wuhun_Property3_UnVisible;
	Kfs_AttrEx_Value[4] = Wuhun_Property4_UnVisible;
	Kfs_AttrEx_Value[5] = Wuhun_Property5_UnVisible;
	Kfs_AttrEx_Value[6] = Wuhun_Property6_UnVisible;
	Kfs_AttrEx_Value[7] = Wuhun_Property7_UnVisible;
	Kfs_AttrEx_Value[8] = Wuhun_Property8_UnVisible;
	Kfs_AttrEx_Value[9] = Wuhun_Property9_UnVisible;
	Kfs_AttrEx_Value[10] = Wuhun_Property10_UnVisible;
	--Original five text
	Kfs_Base_Original_Text[1] = Wuhun_OriginalStr_Text
	Kfs_Base_Original_Text[2] = Wuhun_OriginalNimbus_Text
	Kfs_Base_Original_Text[3] = Wuhun_OriginalPhysicalStrength_Text
	Kfs_Base_Original_Text[4] = Wuhun_OriginalStability_Text
	Kfs_Base_Original_Text[5] = Wuhun_OriginalFootwork_Text
	--Original five value
	Kfs_Base_Value[1] = Wuhun_OriginalStr
	Kfs_Base_Value[2] = Wuhun_OriginalNimbus
	Kfs_Base_Value[3] = Wuhun_OriginalPhysicalStrength
	Kfs_Base_Value[4] = Wuhun_OriginalStability
	Kfs_Base_Value[5] = Wuhun_OriginalDexterity
	--five text
	Kfs_Base_Text[1] = Wuhun_Str_Text
	Kfs_Base_Text[2] = Wuhun_Nimbus_Text
	Kfs_Base_Text[3] = Wuhun_PhysicalStrength_Text
	Kfs_Base_Text[4] = Wuhun_Stability_Text
	Kfs_Base_Text[5] = Wuhun_Footwork_Text
	--five value
	Kfs_Base_Original_Value[1] = Wuhun_Str
	Kfs_Base_Original_Value[2] = Wuhun_Nimbus
	Kfs_Base_Original_Value[3] = Wuhun_PhysicalStrength
	Kfs_Base_Original_Value[4] = Wuhun_Stability
	Kfs_Base_Original_Value[5] = Wuhun_Dexterity
	--skills
	Kfs_Skills[1] = Wuhun_Skill2
	Kfs_Skills[2] = Wuhun_Skill3
	Kfs_Skills[3] = Wuhun_Skill4
	--magic
	Kfs_Magic = Wuhun_Skill1
	--magic image

	Kfs_Magic_Image[1] = "set:PetPossJian1 image:PetPossJian1_14"
	Kfs_Magic_Image[2] = "set:PetPossJian1 image:PetPossJian1_1"
	Kfs_Magic_Image[3] = "set:PetPossJian1 image:PetPossJian1_12"
	Kfs_Magic_Image[4] = "set:PetPossJian1 image:PetPossJian1_16"
	
	Kfs_Magic_ImageOld[1] = "set:Wuhun4 image:Wuhun4_2"
	Kfs_Magic_ImageOld[2] = "set:Wuhun4 image:Wuhun4_1"
	Kfs_Magic_ImageOld[3] = "set:Wuhun4 image:Wuhun4_4"
	Kfs_Magic_ImageOld[4] = "set:Wuhun4 image:Wuhun4_3"
	
end

local WG = 0
function Wuhun_OnEvent(event)
	if event == "UI_COMMAND" and tonumber(arg0) == 74130101 then
		DataVoHon = Get_XParam_STR(0)
		if IsWindowShow("Wuhun") then
			Wuhun_Update()
		end
	end
	if( event == "PLAYER_LEAVE_WORLD") then
		this:Hide();
		return;
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 20111211) then
		if(this:IsVisible()) then
			this:Hide();
			return;
		end
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("CallUIClient")
			Set_XSCRIPT_ScriptID(359999)
			Set_XSCRIPT_Parameter(0,808)
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT();
		this:Show();
	elseif( event == "REFRESH_EQUIP" and this:IsVisible() ) then
		Variable:SetVariable("SelfUnionPos", Wuhun_Frame:GetProperty("UnifiedPosition"), 1);
		Wuhun_Update()
	end
end

--Update
function Wuhun_Update() --  !!!reloadscript =Wuhun
	--Tab
	Wuhun_Wuhun:SetCheck(1)
	--Pos
	local selfUnionPos = Variable:GetVariable("SelfUnionPos");
	if(selfUnionPos ~= nil) then
		Wuhun_Frame:SetProperty("UnifiedPosition", selfUnionPos);
	end
	--Title
	Wuhun_PageHeader:SetText("#gFF0FA0#{WH_xml_XX(95)}")
	--ICON
	Wuhun_Equip_Mask:Hide()
	Wuhun_Equip:SetActionItem(-1)
	local ActionKFS = EnumAction(18,"equip")
	local ItemID = ActionKFS:GetDefineID()
	if ItemID >= 10308001 and ItemID <= 10308099 then
		Wuhun_Equip:SetActionItem(ActionKFS:GetID());
	end
	if WuhunVersion() == 1 then
		if ItemID == -1 then
			Kfs_Magic:SetProperty("NormalImage" , "" )
			Kfs_Magic:SetToolTip("")		
			WuhunResetUi()
		else
			local KFS_ExtraLevel = tonumber(string.sub(DataVoHon,12,12))
			Wuhun_ExtraLevel_Text:SetText(KFS_ExtraLevel)
			-- local KFS_ExtraLevel = tonumber(string.sub(DataVoHon,12,12))
			Wuhun_FakeObject:SetFakeObject("");
			Magic = tonumber(string.sub(DataVoHon,42,42))
			local ModelShow = GetModelShowWuhun(ItemID,KFS_ExtraLevel)
			Player:SetHorseModel(ModelShow);
			Wuhun_FakeObject:SetFakeObject("My_Horse");
			-- Target : SetHorseModel(Model);
			-- Wuhun_FakeObject : SetFakeObject( "Other_Horse" );
			if Magic >= 1 then
				Kfs_Magic:SetProperty("NormalImage" , Kfs_Magic_ImageOld[Magic] )
				Kfs_Magic:SetToolTip(Kfs_Magic_tipsOld[Magic+1])
			else
				Kfs_Magic:SetProperty("NormalImage" , "set:Wuhun4 image:Wuhun4_5" )
				Kfs_Magic:SetToolTip(Kfs_Magic_tipsOld[1])
			end
			Wuhun_NeedLevel_Text:SetText("65")
			local KFS_Level = tonumber(string.sub(DataVoHon,1,3));
			Wuhun_Level_Text:SetText(KFS_Level)
			if ItemID == 10308001 or ItemID == 10308003 then
				Wuhun_Type:SetText("#cfff263Lo’i cﬂ∂ng lÒc")
			elseif ItemID == 10308002 or ItemID == 10308004 then
				Wuhun_Type:SetText("#cfff263Lo’i nµi lÒc")
			end
			Wuhun_Exp:SetText("#cfff263Kinh nghiÆm: "..tonumber(string.sub(DataVoHon,4,8)).."/"..GetVoHonExpOldVersion(KFS_Level))
			local KFS_GrowRate = tonumber(string.sub(DataVoHon,9,11))
			if KFS_GrowRate >= 500 and KFS_GrowRate <= 599 then
				Wuhun_Growth1:SetText("#cfff263Trﬂ∑ng th‡nh: "..KFS_GrowRate.." (SΩ c§p)")
			end
			if KFS_GrowRate >= 600 and KFS_GrowRate <= 699 then
				Wuhun_Growth1:SetText("#cfff263Trﬂ∑ng th‡nh: "..KFS_GrowRate.." (Xu§t s°c)")
			end
			if KFS_GrowRate >= 700 and KFS_GrowRate <= 799 then
				Wuhun_Growth1:SetText("#cfff263Trﬂ∑ng th‡nh: "..KFS_GrowRate.." (KiÆt xu§t)")
			end
			if KFS_GrowRate >= 800 and KFS_GrowRate <= 899 then
				Wuhun_Growth1:SetText("#cfff263Trﬂ∑ng th‡nh: "..KFS_GrowRate.." (Tr·c viÆt)")
			end
			if KFS_GrowRate >= 900 and KFS_GrowRate <= 999 then
				Wuhun_Growth1:SetText("#cfff263Trﬂ∑ng th‡nh: "..KFS_GrowRate.."(To‡n m€)")
			end
			local KFS_Base = tonumber(string.sub(DataVoHon,9,9)) - 5;
			for i=1, KFS_ATTREX_MAX_NUM do
				Kfs_AttrEx_Text[i]:SetText("")
				Kfs_AttrEx_Value[i]:SetText("")
				local KFS_Attr = string.sub(DataVoHon,VoHon_AttrEx_Pos[i][1],VoHon_AttrEx_Pos[i][2])
				if KFS_Attr ~= "---" then
					KFS_Attr = tonumber(KFS_Attr)
					Kfs_AttrEx_Text[i]:Show()
					Kfs_AttrEx_Value[i]:Show()
					local Option1,Option2 = GetVoHonOptionOldVersion(KFS_Attr,KFS_Base)
					-- local iText = VoHon_Option[KFS_Attr][1];
					-- local iValue = VoHon_Option[KFS_Attr][KFS_Base + 2];
					local iText = Option1
					local iValue = Option2
					Kfs_AttrEx_Text[i]:SetText(iText)
					Kfs_AttrEx_Value[i]:SetText("+"..tostring(iValue))
				else
					Kfs_AttrEx_Text[i]:Hide()
					Kfs_AttrEx_Value[i]:Hide()
				end
			end
			local Property_Value = 0;
			if ItemID == 10308001 or ItemID == 10308008 then
				for i = 1, 5 do
					
					-- Property_Value = VoHon_Property[KFS_Level][i]
					Property_Value = GetVoHonPropertyOldVersion(KFS_Level,i)
					Kfs_Base_Original_Value[i]:SetText(Property_Value)
					-- Property_Value = VoHon_Property[KFS_Level][KFS_Base*5 + i]
					Property_Value = GetVoHonPropertyOldVersion(KFS_Level,KFS_Base*5+i)
					Kfs_Base_Value[i]:SetText(Property_Value)
				end
			else
			
				-- Property_Value = VoHon_Property[KFS_Level][1]
				Property_Value = GetVoHonPropertyOldVersion(KFS_Level,1)
				Kfs_Base_Original_Value[2]:SetText(Property_Value)
				-- Property_Value = VoHon_Property[KFS_Level][KFS_Base*5 + 1]
				Property_Value = GetVoHonPropertyOldVersion(KFS_Level,KFS_Base*5+1)
				Kfs_Base_Value[2]:SetText(Property_Value)
				-- Property_Value = VoHon_Property[KFS_Level][2]
				Property_Value = GetVoHonPropertyOldVersion(KFS_Level,2)
				Kfs_Base_Original_Value[1]:SetText(Property_Value)
				-- Property_Value = VoHon_Property[KFS_Level][KFS_Base*5 + 2]
				Property_Value = GetVoHonPropertyOldVersion(KFS_Level,KFS_Base*5+2)
				Kfs_Base_Value[1]:SetText(Property_Value)
				for i = 3, 5 do
					-- Property_Value = VoHon_Property[KFS_Level][i]
					Property_Value = GetVoHonPropertyOldVersion(KFS_Level,i)
					Kfs_Base_Original_Value[i]:SetText(Property_Value)
					
					-- Property_Value = VoHon_Property[KFS_Level][KFS_Base*5 + i]
					Property_Value = GetVoHonPropertyOldVersion(KFS_Level,KFS_Base*5+i)
					Kfs_Base_Value[i]:SetText(Property_Value)
				end
			end
			local KFS_Skill1 = string.sub(DataVoHon,35,36)
			if KFS_Skill1 ~= "--" then
				KFS_Skill1 = tonumber(KFS_Skill1) + 1360;
			end
			local KFS_Skill2 = string.sub(DataVoHon,37,39)
			if KFS_Skill2 ~= "---" then
				KFS_Skill2 = tonumber(KFS_Skill2) + 1384;
			end
			local KFS_Skill3 = string.sub(DataVoHon,40,41)
			if KFS_Skill3 ~= "--" then
				KFS_Skill3 = tonumber(KFS_Skill3) + 1516;
			end
			local nSumSkill = GetActionNum("skill");
			for i = 1, nSumSkill do
				theAction = EnumAction(i-1, "skill");
				if theAction:GetDefineID() == KFS_Skill1 then
					Kfs_Skills[1]:SetActionItem(theAction:GetID());
				elseif theAction:GetDefineID() == KFS_Skill2 then
					Kfs_Skills[2]:SetActionItem(theAction:GetID());
				elseif theAction:GetDefineID() == KFS_Skill3 then
					Kfs_Skills[3]:SetActionItem(theAction:GetID());
				end
			end
		end
	else
		local MagicType = GetTypeMagicWuhun(ItemID)
		if MagicType == 0 then
			Kfs_Magic:SetProperty("NormalImage" , "" )
			Kfs_Magic:SetToolTip("")
		else
			Kfs_Magic:SetProperty("NormalImage" , Kfs_Magic_Image[MagicType] )
			Kfs_Magic:SetToolTip(Kfs_Magic_tips[MagicType])
		end
		if ItemID == -1 then
			WuhunResetUi()
		else
			WuhunResetUi()
			if ItemID ~= 10308010 then
				local WhLv = tonumber(string.sub(DataVoHon,1,1))
				local Grow = tonumber(string.sub(DataVoHon,2,5))	
				local Skill1 = string.sub(DataVoHon,46,46)
				local Skill2 = string.sub(DataVoHon,47,47)
				local Skill3 = string.sub(DataVoHon,48,48)
				local WhLvExp = tonumber(string.sub(DataVoHon,6,8))
				local WhExp = tonumber(string.sub(DataVoHon,9,15))
				local Whstr1=tonumber(string.sub(DataVoHon,16,18))
				local Whstr2=tonumber(string.sub(DataVoHon,19,21))
				local Whspr1=tonumber(string.sub(DataVoHon,22,24))
				local Whspr2=tonumber(string.sub(DataVoHon,25,27))
				local Whcon1=tonumber(string.sub(DataVoHon,28,30))
				local Whcon2=tonumber(string.sub(DataVoHon,31,33))
				local Whint1=tonumber(string.sub(DataVoHon,34,36))
				local Whint2=tonumber(string.sub(DataVoHon,37,39))
				local Whdex1=tonumber(string.sub(DataVoHon,40,42))
				local Whdex2=tonumber(string.sub(DataVoHon,43,45))
				local TableAttr1 = {Whstr1,Whspr1,Whcon1,Whint1,Whdex1}
				local TableAttr2 = {Whstr2,Whspr2,Whcon2,Whint2,Whdex2}
				Wuhun_NeedLevel_Text:SetText("#G65")
				Wuhun_Level_Text:SetText("#G"..WhLvExp)
				Wuhun_ExtraLevel_Text:SetText("#G"..WhLv)
				local EXP_Table={325,422,548,712,925,1202,1562,2030,2639,3166,3799,4558,5469,6562,7874,9448,11337,13604,16324,17956,19751,21726,23898,26287,28915,31806,34986,38484,42332,44448,46670,49003,51453,54025,56726,59562,62540,65667,68950,71708,74576,77559,80661,83887,87242,90731,94360,98134,102059,107161,112519,118144,124051,130253,136765,143603,150783,158322,167821,177890,188563,199876,211868,224580,238054,252337,267477,283525,297701,312586,328215,344625,361856,379948,398945,418892,439836,461827,494154,528744,565756,605358,647733,693074,741589,793500,849045,908478,999325,1099257,1209182,1330100,1463110,1609421,1770363,1947399,2142138,2356351,2591986,2691986}
				Wuhun_Exp:SetText("#cfff263Kinh nghiÆm: "..tonumber(WhExp).."/"..EXP_Table[WhLvExp])
				local VoHonGrow = {"SΩ c§p", "Xu§t s°c", "KiÆt xu§t", "Tr·c viÆt", "To‡n m€"}
				local GrowType = GetVoHonGrowData(Grow)
				Wuhun_Growth1:SetText("#cfff263Trﬂ∑ng th‡nh: "..Grow.." ("..VoHonGrow[GrowType]..")")
				for i=1,5 do --  !!!reloadscript =Wuhun
					Kfs_Base_Value[i]:SetText(TableAttr1[i])		
					Kfs_Base_Original_Value[i]:SetText(TableAttr2[i])
				end
				local IsVoHon,SkillPlus,Attr1,Attr2,Attr3,Attr4 = GetThongTinVoHonTarget(ItemID)
				local TableExtraAttr = {Attr1,Attr2,Attr3,Attr4}
				local nAttr1 ={71,96,141,173,420}
				local nAttr2 ={29,39,57,70,168}
				local nAttr3 ={29,39,57,70,168}
				local nAttr4 ={36,48,71,87,210}
				if WhLv >= 1 then
				
					for i =1,4 do
						Kfs_AttrEx_Text[i]:Show()
						Kfs_AttrEx_Value[i]:Show()
						Kfs_AttrEx_Text[i]:SetText(TableExtraAttr[i])
					end
					Kfs_AttrEx_Value[1]:SetText(nAttr1[WhLv])
					Kfs_AttrEx_Value[2]:SetText(nAttr2[WhLv])
					Kfs_AttrEx_Value[3]:SetText(nAttr3[WhLv])
					Kfs_AttrEx_Value[4]:SetText(nAttr4[WhLv])
				end
				local HuyenHonAttrText = {"#GHuy≠n h∞n µc cÙng +","#HHuy≠n h∞n bÂng cÙng +","#cFF0000Huy≠n h∞n hˆa cÙng +","#YHuy≠n h∞n huy´n cÙng +","#cFF0000Huy≠n h∞n th¨ lÒc +","#cFF0000Huy≠n h∞n th‚n ph·p +"}
				local WgActive = GetHumanData(359)
				local WgAttr = GetHumanData(419)
				if WgActive > 0 then
					if WhLv >= 1 then
						Kfs_AttrEx_Text[5]:Show()
						Kfs_AttrEx_Value[5]:Show()
						Kfs_AttrEx_Text[5]:SetText(HuyenHonAttrText[WgActive])
						Kfs_AttrEx_Value[5]:SetText("+"..WgAttr)
					else
						Kfs_AttrEx_Text[1]:Show()
						Kfs_AttrEx_Value[1]:Show()
						Kfs_AttrEx_Text[1]:SetText(HuyenHonAttrText[WgActive])
						Kfs_AttrEx_Value[1]:SetText("+"..WgAttr)					
					end
				end
				local ModelShow = GetModelShowWuhun(ItemID,WhLv)
				Wuhun_FakeObject:SetFakeObject("");
				-- Target : SetHorseModel(ModelShow);
				-- Wuhun_FakeObject : SetFakeObject( "Other_Horse" );
				Player:SetHorseModel(ModelShow);
				Wuhun_FakeObject:SetFakeObject("My_Horse");
				if Skill1 ~= "0" then
					Wuhun_Skill2:SetProperty("NormalImage" , "")
					Wuhun_Skill3:SetProperty("NormalImage" , "")
					Wuhun_Skill4:SetProperty("NormalImage" , "")
					Wuhun_Skill2:SetToolTip("")
					Wuhun_Skill3:SetToolTip("")
					Wuhun_Skill4:SetToolTip("")
					local nSkill1 = GetVoHonSkillDataWuhun(Skill1,WhLv)
					local nSkill2 = GetVoHonSkillDataWuhun(Skill2,WhLv)
					local nSkill3 = GetVoHonSkillDataWuhun(Skill3,WhLv)
					local SkillIcon1 = ShowIconSkillWuhun(nSkill1)
					local SkillIcon2 = ShowIconSkillWuhun(nSkill2)
					local SkillIcon3 = ShowIconSkillWuhun(nSkill3)
					local SkillName1,SkillInfo1 = GetVoHonSkillData(Skill1,WhLv)
					local SkillName2,SkillInfo2 = GetVoHonSkillData(Skill2,WhLv)
					local SkillName3,SkillInfo3 = GetVoHonSkillData(Skill3,WhLv)
					Wuhun_Skill2:SetToolTip(SkillName1.."#r"..SkillInfo1)
					Wuhun_Skill3:SetToolTip(SkillName2.."#r"..SkillInfo2)
					Wuhun_Skill4:SetToolTip(SkillName3.."#r"..SkillInfo3)
					Wuhun_Skill2:SetProperty("NormalImage" , SkillIcon1)
					Wuhun_Skill3:SetProperty("NormalImage" , SkillIcon2)
					Wuhun_Skill4:SetProperty("NormalImage" , SkillIcon3)
				end
			end
		end
	end
end
-- !!!reloadscript =Wuhun
function GetVoHonSkillDataWuhun(Skill,WhLv)
	if Skill == nil then
		return 0
	end
	local SkillData = {}
	SkillData["Q"]={1361,1362,1363,1364,1365,1366}
	SkillData["W"]={1367,1368,1369,1370,1371,1372}
	SkillData["E"]={1373,1374,1375,1376,1377,1378}
	SkillData["R"]={1601,1602,1603,1604,1605,1606}
	SkillData["T"]={1379,1380,1381,1382,1383,1384}
	SkillData["Y"]={1385,1386,1387,1388,1389,1390}
	SkillData["U"]={1391,1392,1393,1394,1395,1396}
	SkillData["I"]={1397,1398,1399,1400,1401,1402}
	SkillData["O"]={1403,1404,1405,1406,1407,1408}
	SkillData["P"]={1409,1410,1411,1412,1413,1414}
	SkillData["A"]={1415,1416,1417,1418,1419,1420}
	SkillData["S"]={1421,1422,1423,1424,1425,1426}
	SkillData["D"]={1427,1428,1429,1430,1431,1432}
	SkillData["F"]={1433,1434,1435,1436,1437,1438}
	SkillData["G"]={1439,1440,1441,1442,1443,1444}
	SkillData["H"]={1445,1446,1447,1448,1449,1450}
	SkillData["J"]={1451,1452,1453,1454,1455,1456}
	SkillData["K"]={1457,1458,1459,1460,1461,1462}
	SkillData["L"]={1463,1464,1465,1466,1467,1468}
	SkillData["Z"]={1469,1470,1471,1472,1473,1474}
	SkillData["X"]={1475,1476,1477,1478,1479,1480}
	SkillData["C"]={1481,1482,1483,1484,1485,1486}
	SkillData["V"]={1487,1488,1489,1490,1491,1492}
	SkillData["B"]={1493,1494,1495,1496,1497,1498}
	SkillData["N"]={1499,1500,1501,1502,1503,1504}
	SkillData["M"]={1505,1506,1507,1508,1509,1510}
	SkillData["1"]={1511,1512,1513,1514,1515,1516}
	SkillData["2"]={1517,1518,1519,1520,1521,1522}
	SkillData["3"]={1523,1524,1525,1526,1527,1528}
	SkillData["4"]={1529,1530,1531,1532,1533,1534}
	SkillData["5"]={1535,1536,1537,1538,1539,1540}
	SkillData["6"]={1541,1542,1543,1544,1545,1546}
	SkillData["7"]={1547,1548,1549,1550,1551,1552}
	SkillData["8"]={1553,1554,1555,1556,1557,1558}
	SkillData["9"]={1559,1560,1561,1562,1563,1564}
	SkillData["+"]={1565,1566,1567,1568,1569,1570}
	SkillData["-"]={1571,1572,1573,1574,1575,1576}
	SkillData["*"]={1577,1578,1579,1580,1581,1582}
	SkillData["@"]={1583,1584,1585,1586,1587,1588}
	SkillData["$"]={1589,1590,1591,1592,1593,1594}
	SkillData["#"]={1595,1596,1597,1598,1599,1600}
	if SkillData[Skill] then
		return SkillData[Skill][WhLv]
	end
	return 0
end
function ShowIconSkillWuhun(SkillID)
	if SkillID == nil or SkillID > 1606 then
		return
	end
	local SkillIcon = ""
	local SkillIconData = {}
	SkillIconData[1361]= "set:WuhunSkill1 image:WuhunSkill1_1"
	SkillIconData[1362]= "set:WuhunSkill1 image:WuhunSkill1_1"
	SkillIconData[1363]= "set:WuhunSkill1 image:WuhunSkill1_1"
	SkillIconData[1364]= "set:WuhunSkill1 image:WuhunSkill1_1"
	SkillIconData[1365]= "set:WuhunSkill1 image:WuhunSkill1_1"
	SkillIconData[1366]= "set:WuhunSkill1 image:WuhunSkill1_1"
	SkillIconData[1367]= "set:WuhunSkill1 image:WuhunSkill1_2"
	SkillIconData[1368]= "set:WuhunSkill1 image:WuhunSkill1_2"
	SkillIconData[1369]= "set:WuhunSkill1 image:WuhunSkill1_2"
	SkillIconData[1370]= "set:WuhunSkill1 image:WuhunSkill1_2"
	SkillIconData[1371]= "set:WuhunSkill1 image:WuhunSkill1_2"
	SkillIconData[1372]= "set:WuhunSkill1 image:WuhunSkill1_2"
	SkillIconData[1373]= "set:WuhunSkill1 image:WuhunSkill1_3"
	SkillIconData[1374]= "set:WuhunSkill1 image:WuhunSkill1_3"
	SkillIconData[1375]= "set:WuhunSkill1 image:WuhunSkill1_3"
	SkillIconData[1376]= "set:WuhunSkill1 image:WuhunSkill1_3"
	SkillIconData[1377]= "set:WuhunSkill1 image:WuhunSkill1_3"
	SkillIconData[1378]= "set:WuhunSkill1 image:WuhunSkill1_3"
	SkillIconData[1379]= "set:WuhunSkill1 image:WuhunSkill1_4"
	SkillIconData[1380]= "set:WuhunSkill1 image:WuhunSkill1_4"
	SkillIconData[1381]= "set:WuhunSkill1 image:WuhunSkill1_4"
	SkillIconData[1382]= "set:WuhunSkill1 image:WuhunSkill1_4"
	SkillIconData[1383]= "set:WuhunSkill1 image:WuhunSkill1_4"
	SkillIconData[1384]= "set:WuhunSkill1 image:WuhunSkill1_4"
	SkillIconData[1385]= "set:FightSkillXinXiu1 image:FightSkillXinXiu1_5"
	SkillIconData[1386]= "set:FightSkillXinXiu1 image:FightSkillXinXiu1_5"
	SkillIconData[1387]= "set:FightSkillXinXiu1 image:FightSkillXinXiu1_5"
	SkillIconData[1388]= "set:FightSkillXinXiu1 image:FightSkillXinXiu1_5"
	SkillIconData[1389]= "set:FightSkillXinXiu1 image:FightSkillXinXiu1_5"
	SkillIconData[1390]= "set:FightSkillXinXiu1 image:FightSkillXinXiu1_5"
	SkillIconData[1391]= "set:WuhunSkill3 image:WuhunSkill3_1"
	SkillIconData[1392]= "set:WuhunSkill3 image:WuhunSkill3_1"
	SkillIconData[1393]= "set:WuhunSkill3 image:WuhunSkill3_1"
	SkillIconData[1394]= "set:WuhunSkill3 image:WuhunSkill3_1"
	SkillIconData[1395]= "set:WuhunSkill3 image:WuhunSkill3_1"
	SkillIconData[1396]= "set:WuhunSkill3 image:WuhunSkill3_1"
	SkillIconData[1397]= "set:FightSkillTianShan image:FightSkillTianShan_1"
	SkillIconData[1398]= "set:FightSkillTianShan image:FightSkillTianShan_1"
	SkillIconData[1399]= "set:FightSkillTianShan image:FightSkillTianShan_1"
	SkillIconData[1400]= "set:FightSkillTianShan image:FightSkillTianShan_1"
	SkillIconData[1401]= "set:FightSkillTianShan image:FightSkillTianShan_1"
	SkillIconData[1402]= "set:FightSkillTianShan image:FightSkillTianShan_1"
	SkillIconData[1403]= "set:FightSkillTianShan image:FightSkillTianShan_2"
	SkillIconData[1404]= "set:FightSkillTianShan image:FightSkillTianShan_2"
	SkillIconData[1405]= "set:FightSkillTianShan image:FightSkillTianShan_2"
	SkillIconData[1406]= "set:FightSkillTianShan image:FightSkillTianShan_2"
	SkillIconData[1407]= "set:FightSkillTianShan image:FightSkillTianShan_2"
	SkillIconData[1408]= "set:FightSkillTianShan image:FightSkillTianShan_2"
	SkillIconData[1409]= "set:FightSkillTianShan image:FightSkillTianShan_3"
	SkillIconData[1410]= "set:FightSkillTianShan image:FightSkillTianShan_3"
	SkillIconData[1411]= "set:FightSkillTianShan image:FightSkillTianShan_3"
	SkillIconData[1412]= "set:FightSkillTianShan image:FightSkillTianShan_3"
	SkillIconData[1413]= "set:FightSkillTianShan image:FightSkillTianShan_3"
	SkillIconData[1414]= "set:FightSkillTianShan image:FightSkillTianShan_3"
	SkillIconData[1415]= "set:FightSkillDaLi image:FightSkillDaLi_1"
	SkillIconData[1416]= "set:FightSkillDaLi image:FightSkillDaLi_1"
	SkillIconData[1417]= "set:FightSkillDaLi image:FightSkillDaLi_1"
	SkillIconData[1418]= "set:FightSkillDaLi image:FightSkillDaLi_1"
	SkillIconData[1419]= "set:FightSkillDaLi image:FightSkillDaLi_1"
	SkillIconData[1420]= "set:FightSkillDaLi image:FightSkillDaLi_1"
	SkillIconData[1421]= "set:FightSkillDaLi image:FightSkillDaLi_2"
	SkillIconData[1422]= "set:FightSkillDaLi image:FightSkillDaLi_2"
	SkillIconData[1423]= "set:FightSkillDaLi image:FightSkillDaLi_2"
	SkillIconData[1424]= "set:FightSkillDaLi image:FightSkillDaLi_2"
	SkillIconData[1425]= "set:FightSkillDaLi image:FightSkillDaLi_2"
	SkillIconData[1426]= "set:FightSkillDaLi image:FightSkillDaLi_2"
	SkillIconData[1427]= "set:WuhunSkill3 image:WuhunSkill3_2"
	SkillIconData[1428]= "set:WuhunSkill3 image:WuhunSkill3_2"
	SkillIconData[1429]= "set:WuhunSkill3 image:WuhunSkill3_2"
	SkillIconData[1430]= "set:WuhunSkill3 image:WuhunSkill3_2"
	SkillIconData[1431]= "set:WuhunSkill3 image:WuhunSkill3_2"
	SkillIconData[1432]= "set:WuhunSkill3 image:WuhunSkill3_2"
	SkillIconData[1433]= "set:WuhunSkill2 image:WuhunSkill2_3"
	SkillIconData[1434]= "set:WuhunSkill2 image:WuhunSkill2_3"
	SkillIconData[1435]= "set:WuhunSkill2 image:WuhunSkill2_3"
	SkillIconData[1436]= "set:WuhunSkill2 image:WuhunSkill2_3"
	SkillIconData[1437]= "set:WuhunSkill2 image:WuhunSkill2_3"
	SkillIconData[1438]= "set:WuhunSkill2 image:WuhunSkill2_3"
	SkillIconData[1439]= "set:WuhunSkill2 image:WuhunSkill2_4"
	SkillIconData[1440]= "set:WuhunSkill2 image:WuhunSkill2_4"
	SkillIconData[1441]= "set:WuhunSkill2 image:WuhunSkill2_4"
	SkillIconData[1442]= "set:WuhunSkill2 image:WuhunSkill2_4"
	SkillIconData[1443]= "set:WuhunSkill2 image:WuhunSkill2_4"
	SkillIconData[1444]= "set:WuhunSkill2 image:WuhunSkill2_4"
	SkillIconData[1445]= "set:WuhunSkill2 image:WuhunSkill2_5"
	SkillIconData[1446]= "set:WuhunSkill2 image:WuhunSkill2_5"
	SkillIconData[1447]= "set:WuhunSkill2 image:WuhunSkill2_5"
	SkillIconData[1448]= "set:WuhunSkill2 image:WuhunSkill2_5"
	SkillIconData[1449]= "set:WuhunSkill2 image:WuhunSkill2_5"
	SkillIconData[1450]= "set:WuhunSkill2 image:WuhunSkill2_5"
	SkillIconData[1451]= "set:WuhunSkill2 image:WuhunSkill2_6"
	SkillIconData[1452]= "set:WuhunSkill2 image:WuhunSkill2_6"
	SkillIconData[1453]= "set:WuhunSkill2 image:WuhunSkill2_6"
	SkillIconData[1454]= "set:WuhunSkill2 image:WuhunSkill2_6"
	SkillIconData[1455]= "set:WuhunSkill2 image:WuhunSkill2_6"
	SkillIconData[1456]= "set:WuhunSkill2 image:WuhunSkill2_6"
	SkillIconData[1457]= "set:WuhunSkill2 image:WuhunSkill2_7"
	SkillIconData[1458]= "set:WuhunSkill2 image:WuhunSkill2_7"
	SkillIconData[1459]= "set:WuhunSkill2 image:WuhunSkill2_7"
	SkillIconData[1460]= "set:WuhunSkill2 image:WuhunSkill2_7"
	SkillIconData[1461]= "set:WuhunSkill2 image:WuhunSkill2_7"
	SkillIconData[1462]= "set:WuhunSkill2 image:WuhunSkill2_7"
	SkillIconData[1463]= "set:WuhunSkill2 image:WuhunSkill2_8"
	SkillIconData[1464]= "set:WuhunSkill2 image:WuhunSkill2_8"
	SkillIconData[1465]= "set:WuhunSkill2 image:WuhunSkill2_8"
	SkillIconData[1466]= "set:WuhunSkill2 image:WuhunSkill2_8"
	SkillIconData[1467]= "set:WuhunSkill2 image:WuhunSkill2_8"
	SkillIconData[1468]= "set:WuhunSkill2 image:WuhunSkill2_8"
	SkillIconData[1469]= "set:WuhunSkill2 image:WuhunSkill2_9"
	SkillIconData[1470]= "set:WuhunSkill2 image:WuhunSkill2_9"
	SkillIconData[1471]= "set:WuhunSkill2 image:WuhunSkill2_9"
	SkillIconData[1472]= "set:WuhunSkill2 image:WuhunSkill2_9"
	SkillIconData[1473]= "set:WuhunSkill2 image:WuhunSkill2_9"
	SkillIconData[1474]= "set:WuhunSkill2 image:WuhunSkill2_9"
	SkillIconData[1475]= "set:WuhunSkill2 image:WuhunSkill2_10"
	SkillIconData[1476]= "set:WuhunSkill2 image:WuhunSkill2_10"
	SkillIconData[1477]= "set:WuhunSkill2 image:WuhunSkill2_10"
	SkillIconData[1478]= "set:WuhunSkill2 image:WuhunSkill2_10"
	SkillIconData[1479]= "set:WuhunSkill2 image:WuhunSkill2_10"
	SkillIconData[1480]= "set:WuhunSkill2 image:WuhunSkill2_10"
	SkillIconData[1481]= "set:WuhunSkill2 image:WuhunSkill2_11"
	SkillIconData[1482]= "set:WuhunSkill2 image:WuhunSkill2_11"
	SkillIconData[1483]= "set:WuhunSkill2 image:WuhunSkill2_11"
	SkillIconData[1484]= "set:WuhunSkill2 image:WuhunSkill2_11"
	SkillIconData[1485]= "set:WuhunSkill2 image:WuhunSkill2_11"
	SkillIconData[1486]= "set:WuhunSkill2 image:WuhunSkill2_11"
	SkillIconData[1487]= "set:WuhunSkill2 image:WuhunSkill2_12"
	SkillIconData[1488]= "set:WuhunSkill2 image:WuhunSkill2_12"
	SkillIconData[1489]= "set:WuhunSkill2 image:WuhunSkill2_12"
	SkillIconData[1490]= "set:WuhunSkill2 image:WuhunSkill2_12"
	SkillIconData[1491]= "set:WuhunSkill2 image:WuhunSkill2_12"
	SkillIconData[1492]= "set:WuhunSkill2 image:WuhunSkill2_12"
	SkillIconData[1493]= "set:WuhunSkill2 image:WuhunSkill2_13"
	SkillIconData[1494]= "set:WuhunSkill2 image:WuhunSkill2_13"
	SkillIconData[1495]= "set:WuhunSkill2 image:WuhunSkill2_13"
	SkillIconData[1496]= "set:WuhunSkill2 image:WuhunSkill2_13"
	SkillIconData[1497]= "set:WuhunSkill2 image:WuhunSkill2_13"
	SkillIconData[1498]= "set:WuhunSkill2 image:WuhunSkill2_13"
	SkillIconData[1499]= "set:WuhunSkill2 image:WuhunSkill2_14"
	SkillIconData[1500]= "set:WuhunSkill2 image:WuhunSkill2_14"
	SkillIconData[1501]= "set:WuhunSkill2 image:WuhunSkill2_14"
	SkillIconData[1502]= "set:WuhunSkill2 image:WuhunSkill2_14"
	SkillIconData[1503]= "set:WuhunSkill2 image:WuhunSkill2_14"
	SkillIconData[1504]= "set:WuhunSkill2 image:WuhunSkill2_14"
	SkillIconData[1505]= "set:WuhunSkill2 image:WuhunSkill2_15"
	SkillIconData[1506]= "set:WuhunSkill2 image:WuhunSkill2_15"
	SkillIconData[1507]= "set:WuhunSkill2 image:WuhunSkill2_15"
	SkillIconData[1508]= "set:WuhunSkill2 image:WuhunSkill2_15"
	SkillIconData[1509]= "set:WuhunSkill2 image:WuhunSkill2_15"
	SkillIconData[1510]= "set:WuhunSkill2 image:WuhunSkill2_15"
	SkillIconData[1511]= "set:WuhunSkill2 image:WuhunSkill2_16"
	SkillIconData[1512]= "set:WuhunSkill2 image:WuhunSkill2_16"
	SkillIconData[1513]= "set:WuhunSkill2 image:WuhunSkill2_16"
	SkillIconData[1514]= "set:WuhunSkill2 image:WuhunSkill2_16"
	SkillIconData[1515]= "set:WuhunSkill2 image:WuhunSkill2_16"
	SkillIconData[1516]= "set:WuhunSkill2 image:WuhunSkill2_16"
	SkillIconData[1517]= "set:WuhunSkill1 image:WuhunSkill1_12"
	SkillIconData[1518]= "set:WuhunSkill1 image:WuhunSkill1_12"
	SkillIconData[1519]= "set:WuhunSkill1 image:WuhunSkill1_12"
	SkillIconData[1520]= "set:WuhunSkill1 image:WuhunSkill1_12"
	SkillIconData[1521]= "set:WuhunSkill1 image:WuhunSkill1_12"
	SkillIconData[1522]= "set:WuhunSkill1 image:WuhunSkill1_12"
	SkillIconData[1523]= "set:WuhunSkill1 image:WuhunSkill1_13"
	SkillIconData[1524]= "set:WuhunSkill1 image:WuhunSkill1_13"
	SkillIconData[1525]= "set:WuhunSkill1 image:WuhunSkill1_13"
	SkillIconData[1526]= "set:WuhunSkill1 image:WuhunSkill1_13"
	SkillIconData[1527]= "set:WuhunSkill1 image:WuhunSkill1_13"
	SkillIconData[1528]= "set:WuhunSkill1 image:WuhunSkill1_13"
	SkillIconData[1529]= "set:WuhunSkill1 image:WuhunSkill1_14"
	SkillIconData[1530]= "set:WuhunSkill1 image:WuhunSkill1_14"
	SkillIconData[1531]= "set:WuhunSkill1 image:WuhunSkill1_14"
	SkillIconData[1532]= "set:WuhunSkill1 image:WuhunSkill1_14"
	SkillIconData[1533]= "set:WuhunSkill1 image:WuhunSkill1_14"
	SkillIconData[1534]= "set:WuhunSkill1 image:WuhunSkill1_14"
	SkillIconData[1535]= "set:WuhunSkill1 image:WuhunSkill1_15"
	SkillIconData[1536]= "set:WuhunSkill1 image:WuhunSkill1_15"
	SkillIconData[1537]= "set:WuhunSkill1 image:WuhunSkill1_15"
	SkillIconData[1538]= "set:WuhunSkill1 image:WuhunSkill1_15"
	SkillIconData[1539]= "set:WuhunSkill1 image:WuhunSkill1_15"
	SkillIconData[1540]= "set:WuhunSkill1 image:WuhunSkill1_15"
	SkillIconData[1541]= "set:WuhunSkill1 image:WuhunSkill1_16"
	SkillIconData[1542]= "set:WuhunSkill1 image:WuhunSkill1_16"
	SkillIconData[1543]= "set:WuhunSkill1 image:WuhunSkill1_16"
	SkillIconData[1544]= "set:WuhunSkill1 image:WuhunSkill1_16"
	SkillIconData[1545]= "set:WuhunSkill1 image:WuhunSkill1_16"
	SkillIconData[1546]= "set:WuhunSkill1 image:WuhunSkill1_16"
	SkillIconData[1547]= "set:WuhunSkill2 image:WuhunSkill2_1"
	SkillIconData[1548]= "set:WuhunSkill2 image:WuhunSkill2_1"
	SkillIconData[1549]= "set:WuhunSkill2 image:WuhunSkill2_1"
	SkillIconData[1550]= "set:WuhunSkill2 image:WuhunSkill2_1"
	SkillIconData[1551]= "set:WuhunSkill2 image:WuhunSkill2_1"
	SkillIconData[1552]= "set:WuhunSkill2 image:WuhunSkill2_1"
	SkillIconData[1553]= "set:WuhunSkill2 image:WuhunSkill2_2"
	SkillIconData[1554]= "set:WuhunSkill2 image:WuhunSkill2_2"
	SkillIconData[1555]= "set:WuhunSkill2 image:WuhunSkill2_2"
	SkillIconData[1556]= "set:WuhunSkill2 image:WuhunSkill2_2"
	SkillIconData[1557]= "set:WuhunSkill2 image:WuhunSkill2_2"
	SkillIconData[1558]= "set:WuhunSkill2 image:WuhunSkill2_2"
	SkillIconData[1559]= "set:WuhunSkill1 image:WuhunSkill1_5"
	SkillIconData[1560]= "set:WuhunSkill1 image:WuhunSkill1_5"
	SkillIconData[1561]= "set:WuhunSkill1 image:WuhunSkill1_5"
	SkillIconData[1562]= "set:WuhunSkill1 image:WuhunSkill1_5"
	SkillIconData[1563]= "set:WuhunSkill1 image:WuhunSkill1_5"
	SkillIconData[1564]= "set:WuhunSkill1 image:WuhunSkill1_5"
	SkillIconData[1565]= "set:WuhunSkill1 image:WuhunSkill1_6"
	SkillIconData[1566]= "set:WuhunSkill1 image:WuhunSkill1_6"
	SkillIconData[1567]= "set:WuhunSkill1 image:WuhunSkill1_6"
	SkillIconData[1568]= "set:WuhunSkill1 image:WuhunSkill1_6"
	SkillIconData[1569]= "set:WuhunSkill1 image:WuhunSkill1_6"
	SkillIconData[1570]= "set:WuhunSkill1 image:WuhunSkill1_6"
	SkillIconData[1571]= "set:WuhunSkill1 image:WuhunSkill1_7"
	SkillIconData[1572]= "set:WuhunSkill1 image:WuhunSkill1_7"
	SkillIconData[1573]= "set:WuhunSkill1 image:WuhunSkill1_7"
	SkillIconData[1574]= "set:WuhunSkill1 image:WuhunSkill1_7"
	SkillIconData[1575]= "set:WuhunSkill1 image:WuhunSkill1_7"
	SkillIconData[1576]= "set:WuhunSkill1 image:WuhunSkill1_7"
	SkillIconData[1577]= "set:WuhunSkill1 image:WuhunSkill1_8"
	SkillIconData[1578]= "set:WuhunSkill1 image:WuhunSkill1_8"
	SkillIconData[1579]= "set:WuhunSkill1 image:WuhunSkill1_8"
	SkillIconData[1580]= "set:WuhunSkill1 image:WuhunSkill1_8"
	SkillIconData[1581]= "set:WuhunSkill1 image:WuhunSkill1_8"
	SkillIconData[1582]= "set:WuhunSkill1 image:WuhunSkill1_8"
	SkillIconData[1583]= "set:WuhunSkill1 image:WuhunSkill1_9"
	SkillIconData[1584]= "set:WuhunSkill1 image:WuhunSkill1_9"
	SkillIconData[1585]= "set:WuhunSkill1 image:WuhunSkill1_9"
	SkillIconData[1586]= "set:WuhunSkill1 image:WuhunSkill1_9"
	SkillIconData[1587]= "set:WuhunSkill1 image:WuhunSkill1_9"
	SkillIconData[1588]= "set:WuhunSkill1 image:WuhunSkill1_9"
	SkillIconData[1589]= "set:WuhunSkill1 image:WuhunSkill1_10"
	SkillIconData[1590]= "set:WuhunSkill1 image:WuhunSkill1_10"
	SkillIconData[1591]= "set:WuhunSkill1 image:WuhunSkill1_10"
	SkillIconData[1592]= "set:WuhunSkill1 image:WuhunSkill1_10"
	SkillIconData[1593]= "set:WuhunSkill1 image:WuhunSkill1_10"
	SkillIconData[1594]= "set:WuhunSkill1 image:WuhunSkill1_10"
	SkillIconData[1595]= "set:WuhunSkill1 image:WuhunSkill1_11"
	SkillIconData[1596]= "set:WuhunSkill1 image:WuhunSkill1_11"
	SkillIconData[1597]= "set:WuhunSkill1 image:WuhunSkill1_11"
	SkillIconData[1598]= "set:WuhunSkill1 image:WuhunSkill1_11"
	SkillIconData[1599]= "set:WuhunSkill1 image:WuhunSkill1_11"
	SkillIconData[1600]= "set:WuhunSkill1 image:WuhunSkill1_11"
	SkillIconData[1601]= "set:UyDanh image:UyDanh_14"
	SkillIconData[1602]= "set:UyDanh image:UyDanh_14"
	SkillIconData[1603]= "set:UyDanh image:UyDanh_14"
	SkillIconData[1604]= "set:UyDanh image:UyDanh_14"
	SkillIconData[1605]= "set:UyDanh image:UyDanh_14"
	SkillIconData[1606]= "set:UyDanh image:UyDanh_14"
	if SkillIconData[SkillID] then
		SkillIcon = SkillIconData[SkillID]
		return SkillIcon
	end
	return ""
end

--kfs equippoint clicked event
function Wuhun_Equip_Clicked( buttonIn )
	local button = tonumber( buttonIn );
	if( button == 1 ) then
		Wuhun_Equip:DoAction();
	else
		Wuhun_Equip:DoSubAction();
		WuhunResetUi()
	end
end

--model turn left
function Wuhun_Model_TurnLeft(start)
	--start
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		Wuhun_FakeObject:RotateBegin(-0.3);
	--stop
	else
		Wuhun_FakeObject:RotateEnd();
	end
end

--model turn right
function Wuhun_Model_TurnRight(start)
	--start
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		Wuhun_FakeObject:RotateBegin(0.3);
	--stop
	else
		Wuhun_FakeObject:RotateEnd();
	end
end

--kfs hidden event
function Wuhun_OnHiden()
	WuhunResetUi()
	this:Hide()
end

function Wuhun_Model_Clicked()
	Wuhun_OnHiden()
	if IsWindowShow("WuhunModel") then
		PushEvent("UI_COMMAND",190220241)
	else
		PushEvent("UI_COMMAND",1902202401)
		PushEvent("UI_COMMAND",1902202402)
		PushEvent("UI_COMMAND",19022024)
	end
end

--player's other info
function Wuhun_OtherInfo_Page_Switch()
	Wuhun_FakeObject:SetFakeObject( "" )
	Variable:SetVariable("SelfUnionPos", Wuhun_Frame:GetProperty("UnifiedPosition"), 1);
	OtherInfoPage();
end

--player's ride
function Wuhun_Ride_Page_Switch()
	Wuhun_FakeObject:SetFakeObject( "" )
	Variable:SetVariable("SelfUnionPos", Wuhun_Frame:GetProperty("UnifiedPosition"), 1);
	OpenRidePage();
end

--player's pet
function Wuhun_Pet_Page_Switch()
	Wuhun_FakeObject:SetFakeObject( "" )
	Variable:SetVariable("SelfUnionPos", Wuhun_Frame:GetProperty("UnifiedPosition"), 1);
	TogglePetPage();
end

--player's blog
function Wuhun_Blog_Page_Switch()
	Wuhun_FakeObject:SetFakeObject( "" )
	Variable:SetVariable("SelfUnionPos", Wuhun_Frame:GetProperty("UnifiedPosition"), 1);
	local strCharName =  Player:GetName();
	local strAccount =  Player:GetData("ACCOUNTNAME")
	Blog:OpenBlogPage(strAccount,strCharName,true);
end

--player's info
function Wuhun_SelfData_Page_Switch()
	Wuhun_FakeObject:SetFakeObject( "" )
	Variable:SetVariable("SelfUnionPos", Wuhun_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("self");
end

--player's equip
function Wuhun_SelfEquip_Page_Switch()
	Wuhun_FakeObject:SetFakeObject( "" )
	Variable:SetVariable("SelfUnionPos", Wuhun_Frame:GetProperty("UnifiedPosition"), 1);
	OpenEquip(1);
end

--xiu lian
function Wuhun_Xiulian_Page_Switch()
	PushDebugMessage("Ch—c nÂng t’m th∂i chﬂa m∑.")
	Wuhun_Xiulian:SetCheck(0)
	Wuhun_Wuhun:SetCheck(1)
end

function GetTypeMagicWuhun(ItemID)
	if ItemID == nil then
		return 0
	end
	local Type = 0
	if ItemID == 10308020 then
		Type = 1
	elseif ItemID == 10308040 then
		Type = 2
	elseif ItemID == 10308060 then
		Type = 3
	elseif ItemID == 10308080 then
		Type = 4
	end
	return Type
end
function GetModelShowWuhun(ItemID,Level)
	if ItemID == 0 then
		return 0
	end
	local Model = 0
	local WG = GetHumanData(359)
	local ModelShow = {600,601,602,603,604,605}
	local DataModel = {}
	DataModel[10308001] = {1080,1081,1082,1083,1084}
	DataModel[10308003] = {1080,1081,1082,1083,1084}
	DataModel[10308002] = {1085,1086,1087,1088,1089}
	DataModel[10308004] = {1085,1086,1087,1088,1089}
	DataModel[10308020] = {1080,1081,1082,1083,1084}
	DataModel[10308040] = {1080,1081,1082,1083,1084}
	DataModel[10308060] = {1085,1086,1087,1088,1089}
	DataModel[10308080] = {1085,1086,1087,1088,1089}
	if DataModel[ItemID] then
		if WG == 0 then
			Model = DataModel[ItemID][Level]
		else
			Model = ModelShow[WG]
		end
	end
	return Model
end
function WuhunResetUi()
	Wuhun_FakeObject:SetFakeObject( "" );
	Wuhun_NeedLevel_Text:SetText("")
	Wuhun_Level_Text:SetText("")
	Wuhun_ExtraLevel_Text:SetText("")
	Wuhun_Type:SetText("")
	Wuhun_Exp:SetText("#{WH_xml_XX(76)}")
	Wuhun_Growth1:SetText("")
	Wuhun_Growth1:SetToolTip("")
	for i=1,5 do
		Kfs_Base_Original_Value[i]:SetText("")
		Kfs_Base_Value[i]:SetText("")
	end
	for i =1,10 do
		Kfs_AttrEx_Text[i]:Hide()
		Kfs_AttrEx_Value[i]:Hide()
		Kfs_AttrEx_Text[i]:SetText("")
		Kfs_AttrEx_Value[i]:SetText("")
	end		
	Wuhun_Skill2:SetProperty("NormalImage" , "" )
	Wuhun_Skill3:SetProperty("NormalImage" , "" )
	Wuhun_Skill4:SetProperty("NormalImage" , "" )
	Wuhun_Skill2:SetToolTip("")
	Wuhun_Skill3:SetToolTip("")
	Wuhun_Skill4:SetToolTip("")
end