local TargetKfs_AttrEx_Text = {}
local TargetKfs_AttrEx_Value = {}
local TargetKfs_ATTREX_MAX_NUM = 7
local TargetKfs_Base_Original_Text = {}
local TargetKfs_Base_Original_Value = {}
local TargetKfs_Base_Text = {}
local TargetKfs_Base_Value = {}
local TargetKfs_Skills = {}
local TargetKfs_Magic
local TargetKfs_Magic_Image = {}
local TargetKfs_Skill_ID = {}
-- local TargetKfs_Magic_tips = {"#{WH_090817_04}" , "#{WH_090817_05}","#{WH_090817_06}","#{WH_090817_07}","#{WH_090817_08}"}
local TargetKfs_Magic_tips = {"Thuµc tính hàn bång kh¡c chª lôi ðình" , "Thuµc tính li®t hoä kh¡c chª vÕn ðµc","Thuµc tính lôi ðình kh¡c chª hàn bång","Thuµc tính vÕn ðµc kh¡c chª li®t hoä"}
local TargetKfs_Att_tips = {"#{WH_xml_XX(53)}" , "#{WH_xml_XX(52)}" , "#{WH_xml_XX(54)}"  , "#{WH_xml_XX(60)}" , "#{WH_xml_XX(01)}"}
local TargetKfs_AttrEx_Mask_L = {}
local	TargetKfs_AttrEx_Mask_R	=	{}
local DataVoHon = ""
function TargetWuhun_PreLoad()
	--open or close this window
	this:RegisterEvent("OPEN_OTHERPLAYER_WUHUN");
	--player quit game
	this:RegisterEvent("PLAYER_LEAVE_WORLD");
	--update equip
	this:RegisterEvent("OTHERPLAYER_UPDATE_EQUIP");
	--open or close this window Fake
	this:RegisterEvent("UI_COMMAND");
end

function TargetWuhun_OnLoad()
	--AttrEx text
	TargetKfs_AttrEx_Mask_L[1] = TargetWuhun_Property1_Text
	TargetKfs_AttrEx_Mask_L[2] = TargetWuhun_Property2_Text
	TargetKfs_AttrEx_Mask_L[3] = TargetWuhun_Property3_Text
	TargetKfs_AttrEx_Mask_L[4] = TargetWuhun_Property4_Text
	TargetKfs_AttrEx_Mask_L[5] = TargetWuhun_Property5_Text
	TargetKfs_AttrEx_Mask_L[6] = TargetWuhun_Property6_Text
	TargetKfs_AttrEx_Mask_L[7] = TargetWuhun_Property7_Text
	TargetKfs_AttrEx_Mask_L[8] = TargetWuhun_Property8_Text
	TargetKfs_AttrEx_Mask_L[9] = TargetWuhun_Property9_Text
	TargetKfs_AttrEx_Mask_L[10] = TargetWuhun_Property10_Text
	--AttrEx value
	TargetKfs_AttrEx_Mask_R[1] = TargetWuhun_Property1
	TargetKfs_AttrEx_Mask_R[2] = TargetWuhun_Property2
	TargetKfs_AttrEx_Mask_R[3] = TargetWuhun_Property3
	TargetKfs_AttrEx_Mask_R[4] = TargetWuhun_Property4
	TargetKfs_AttrEx_Mask_R[5] = TargetWuhun_Property5
	TargetKfs_AttrEx_Mask_R[6] = TargetWuhun_Property6
	TargetKfs_AttrEx_Mask_R[7] = TargetWuhun_Property7
	TargetKfs_AttrEx_Mask_R[8] = TargetWuhun_Property8
	TargetKfs_AttrEx_Mask_R[9] = TargetWuhun_Property9
	TargetKfs_AttrEx_Mask_R[10] = TargetWuhun_Property10

	TargetKfs_AttrEx_Text[1] = TargetWuhun_Property1_Text_UnVisible;
	TargetKfs_AttrEx_Text[2] = TargetWuhun_Property2_Text_UnVisible;
	TargetKfs_AttrEx_Text[3] = TargetWuhun_Property3_Text_UnVisible;
	TargetKfs_AttrEx_Text[4] = TargetWuhun_Property4_Text_UnVisible;
	TargetKfs_AttrEx_Text[5] = TargetWuhun_Property5_Text_UnVisible;
	TargetKfs_AttrEx_Text[6] = TargetWuhun_Property6_Text_UnVisible;
	TargetKfs_AttrEx_Text[7] = TargetWuhun_Property7_Text_UnVisible;
	TargetKfs_AttrEx_Text[8] = TargetWuhun_Property8_Text_UnVisible;
	TargetKfs_AttrEx_Text[9] = TargetWuhun_Property9_Text_UnVisible;
	TargetKfs_AttrEx_Text[10] = TargetWuhun_Property10_Text_UnVisible;

	TargetKfs_AttrEx_Value[1] = TargetWuhun_Property1_UnVisible;
	TargetKfs_AttrEx_Value[2] = TargetWuhun_Property2_UnVisible;
	TargetKfs_AttrEx_Value[3] = TargetWuhun_Property3_UnVisible;
	TargetKfs_AttrEx_Value[4] = TargetWuhun_Property4_UnVisible;
	TargetKfs_AttrEx_Value[5] = TargetWuhun_Property5_UnVisible;
	TargetKfs_AttrEx_Value[6] = TargetWuhun_Property6_UnVisible;
	TargetKfs_AttrEx_Value[7] = TargetWuhun_Property7_UnVisible;
	TargetKfs_AttrEx_Value[8] = TargetWuhun_Property8_UnVisible;
	TargetKfs_AttrEx_Value[9] = TargetWuhun_Property9_UnVisible;
	TargetKfs_AttrEx_Value[10] = TargetWuhun_Property10_UnVisible;
	--Original five text
	TargetKfs_Base_Original_Text[1] = TargetWuhun_OriginalStr_Text
	TargetKfs_Base_Original_Text[2] = TargetWuhun_OriginalNimbus_Text
	TargetKfs_Base_Original_Text[3] = TargetWuhun_OriginalPhysicalStrength_Text
	TargetKfs_Base_Original_Text[4] = TargetWuhun_OriginalStability_Text
	TargetKfs_Base_Original_Text[5] = TargetWuhun_OriginalFootwork_Text
	--Original five value
	TargetKfs_Base_Value[1] = TargetWuhun_OriginalStr
	TargetKfs_Base_Value[2] = TargetWuhun_OriginalNimbus
	TargetKfs_Base_Value[3] = TargetWuhun_OriginalPhysicalStrength
	TargetKfs_Base_Value[4] = TargetWuhun_OriginalStability
	TargetKfs_Base_Value[5] = TargetWuhun_OriginalDexterity
	--five text
	TargetKfs_Base_Text[1] = TargetWuhun_Str_Text
	TargetKfs_Base_Text[2] = TargetWuhun_Nimbus_Text
	TargetKfs_Base_Text[3] = TargetWuhun_PhysicalStrength_Text
	TargetKfs_Base_Text[4] = TargetWuhun_Stability_Text
	TargetKfs_Base_Text[5] = TargetWuhun_Footwork_Text
	--five value 
	TargetKfs_Base_Original_Value[1] = TargetWuhun_Str
	TargetKfs_Base_Original_Value[2] = TargetWuhun_Nimbus
	TargetKfs_Base_Original_Value[3] = TargetWuhun_PhysicalStrength
	TargetKfs_Base_Original_Value[4] = TargetWuhun_Stability
	TargetKfs_Base_Original_Value[5] = TargetWuhun_Dexterity
	--skills
	TargetKfs_Skills[1] = TargetWuhun_Skill2
	TargetKfs_Skills[2] = TargetWuhun_Skill3
	TargetKfs_Skills[3] = TargetWuhun_Skill4
	--magic
	TargetKfs_Magic = TargetWuhun_Skill1
	--magic image
	TargetKfs_Magic_Image[1] = "set:PetPossJian1 image:PetPossJian1_14"
	TargetKfs_Magic_Image[2] = "set:PetPossJian1 image:PetPossJian1_1"
	TargetKfs_Magic_Image[3] = "set:PetPossJian1 image:PetPossJian1_12"
	TargetKfs_Magic_Image[4] = "set:PetPossJian1 image:PetPossJian1_16"

end
local WG = 0
local WGATTR = 0

function TargetWuhun_OnEvent(event)
	
	if( event == "PLAYER_LEAVE_WORLD") then
		TargetWuhun_OnHiden()
		return;
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 20111213) then
		DataVoHon = Get_XParam_STR(0)
		PushEvent("UI_COMMAND",190220241)
		PushEvent("UI_COMMAND",1902202401)
		WG = Get_XParam_INT(0)	
		WGATTR = Get_XParam_INT(1)	
		-- g_objCared = CachedTarget:GetData("NPCID", 1)
		-- if (type(g_objCared) ~="number") then
			-- PushDebugMessage ("#{JSCK_90507_1}")				-- ¾àÀë¸ÃÍæ¼ÒÌ«Ô¶£¬ÎÞ·¨²é¿´×ÊÁÏ¡£
			-- return
		-- end
		TargetWuhun_Update();
		this:Show();		
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 18082024) then
		PushEvent("UI_COMMAND",190220241)
		PushEvent("UI_COMMAND",1902202401)		
		TargetWuhun_Update();
		this:Show();
	elseif( event == "OTHERPLAYER_UPDATE_EQUIP" and this:IsVisible() ) then
		Variable:SetVariable("SelfUnionPos", TargetWuhun_Frame:GetProperty("UnifiedPosition"), 1);
		TargetWuhun_Update()
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 1902202402) then
		TargetWuhun_OnHiden()
	end
end

--Update
function TargetWuhun_Update()
	TargetWuhun_TargetWuhun:SetCheck(1)
	--Pos
	local otherUnionPos = Variable:GetVariable("OtherUnionPos");
	if(otherUnionPos ~= nil) then
		TargetWuhun_Frame:SetProperty("UnifiedPosition", otherUnionPos);
	end
	--Title
	TargetWuhun_PageHeader:SetText("#gFF0FA0#{WH_xml_XX(95)}")
	--ICON
	TargetWuhun_Equip_Mask:Hide()
	TargetWuhun_Equip:SetActionItem(-1)
	local ActionKFS = EnumAction(18, "targetequip")
	local ItemID = ActionKFS:GetDefineID()
	if ItemID >= 10308001 and ItemID <= 10308099 then
		TargetWuhun_Equip:SetActionItem(ActionKFS:GetID());
	end
	local MagicType = GetTypeMagicWuhun(ItemID) -- !!!reloadscript =TargetWuhun
	if MagicType == 0 then
		TargetKfs_Magic:SetProperty("NormalImage" , "" )
		TargetKfs_Magic:SetToolTip("")
	else
		TargetKfs_Magic:SetProperty("NormalImage" , TargetKfs_Magic_Image[MagicType] )
		TargetKfs_Magic:SetToolTip(TargetKfs_Magic_tips[MagicType])
	end
	if ItemID == -1 then
		TargetWuhun_FakeObject:SetFakeObject("");
		TargetWuhun_NeedLevel_Text:SetText("")	
		TargetWuhun_Level_Text:SetText("")
		TargetWuhun_ExtraLevel_Text:SetText("")	
		TargetWuhun_Type:SetText("")
		TargetWuhun_Exp:SetText("#{WH_xml_XX(76)}")
		TargetWuhun_Growth1:SetText("")
		TargetWuhun_Growth1:SetToolTip("")
		for i=1,5 do
			TargetKfs_Base_Original_Value[i]:SetText("")
			TargetKfs_Base_Value[i]:SetText("")
		end
		for i =1,10 do
			TargetKfs_AttrEx_Text[i]:Hide()
			TargetKfs_AttrEx_Value[i]:Hide()
			TargetKfs_AttrEx_Text[i]:SetText("")
			TargetKfs_AttrEx_Value[i]:SetText("")
		end		
		TargetWuhun_Skill2:SetProperty("NormalImage" , "" )
		TargetWuhun_Skill3:SetProperty("NormalImage" , "" )
		TargetWuhun_Skill4:SetProperty("NormalImage" , "" )
		TargetWuhun_Skill2:SetToolTip("")
		TargetWuhun_Skill3:SetToolTip("")
		TargetWuhun_Skill4:SetToolTip("")
	else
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
			TargetWuhun_NeedLevel_Text:SetText("#G65")
			TargetWuhun_Type:SetText("")
			TargetWuhun_Level_Text:SetText("#G"..WhLvExp)
			TargetWuhun_ExtraLevel_Text:SetText("#G"..WhLv)
			local EXP_Table={325,422,548,712,925,1202,1562,2030,2639,3166,3799,4558,5469,6562,7874,9448,11337,13604,16324,17956,19751,21726,23898,26287,28915,31806,34986,38484,42332,44448,46670,49003,51453,54025,56726,59562,62540,65667,68950,71708,74576,77559,80661,83887,87242,90731,94360,98134,102059,107161,112519,118144,124051,130253,136765,143603,150783,158322,167821,177890,188563,199876,211868,224580,238054,252337,267477,283525,297701,312586,328215,344625,361856,379948,398945,418892,439836,461827,494154,528744,565756,605358,647733,693074,741589,793500,849045,908478,999325,1099257,1209182,1330100,1463110,1609421,1770363,1947399,2142138,2356351,2591986,2691986}
			TargetWuhun_Exp:SetText("#cfff263Kinh nghi®m: "..tonumber(WhExp).."/"..EXP_Table[WhLvExp])
			local VoHonGrow = {"S½ c¤p", "Xu¤t s¡c", "Ki®t xu¤t", "Trác vi®t", "Toàn mÛ"}
			local GrowType = GetVoHonGrowData(Grow)
			TargetWuhun_Growth1:SetText("#cfff263Trß·ng thành: "..Grow.." ("..VoHonGrow[GrowType]..")")
			for i=1,5 do 
				TargetKfs_Base_Value[i]:SetText(TableAttr1[i])		
				TargetKfs_Base_Original_Value[i]:SetText(TableAttr2[i])
			end
			local IsVoHon,SkillPlus,Attr1,Attr2,Attr3,Attr4 = GetThongTinVoHonTarget(ItemID)
			local TableExtraAttr = {Attr1,Attr2,Attr3,Attr4}
			local nAttr1 ={71,96,141,173,420}
			local nAttr2 ={29,39,57,70,168}
			local nAttr3 ={29,39,57,70,168}
			local nAttr4 ={36,48,71,87,210}
			if WhLv >= 1 then
				for i =1,4 do
					TargetKfs_AttrEx_Text[i]:Show()
					TargetKfs_AttrEx_Value[i]:Show()
					TargetKfs_AttrEx_Text[i]:SetText(TableExtraAttr[i])
				end
				TargetKfs_AttrEx_Value[1]:SetText(nAttr1[WhLv])
				TargetKfs_AttrEx_Value[2]:SetText(nAttr2[WhLv])
				TargetKfs_AttrEx_Value[3]:SetText(nAttr3[WhLv])
				TargetKfs_AttrEx_Value[4]:SetText(nAttr4[WhLv])
			end
			local HuyenHonAttrText = {"#GHuy­n h°n ðµc công +","#HHuy­n h°n bång công +","#cFF0000Huy­n h°n höa công +","#YHuy­n h°n huy«n công +","#cFF0000Huy­n h°n th¬ lñc +","#cFF0000Huy­n h°n thân pháp +"}
			local WgActive = WG
			local nWgAttr = WGATTR
			if WgActive > 0 then
				if WhLv >= 1 then
					TargetKfs_AttrEx_Text[5]:Show()
					TargetKfs_AttrEx_Value[5]:Show()
					TargetKfs_AttrEx_Text[5]:SetText(HuyenHonAttrText[WgActive])
					TargetKfs_AttrEx_Value[5]:SetText("+"..nWgAttr)
				else
					TargetKfs_AttrEx_Text[1]:Show()
					TargetKfs_AttrEx_Value[1]:Show()
					TargetKfs_AttrEx_Text[1]:SetText(HuyenHonAttrText[WgActive])
					TargetKfs_AttrEx_Value[1]:SetText("+"..nWgAttr)					
				end
			end
			local ModelShow = GetModelShowWuhunTarget(ItemID,WhLv)
			TargetWuhun_FakeObject:SetFakeObject("");
			Player:SetHorseModel(ModelShow);
			TargetWuhun_FakeObject:SetFakeObject("My_Horse");
			if Skill1 ~= "0" then
				TargetWuhun_Skill2:SetProperty("NormalImage" , "")
				TargetWuhun_Skill3:SetProperty("NormalImage" , "")
				TargetWuhun_Skill4:SetProperty("NormalImage" , "")
				TargetWuhun_Skill2:SetToolTip("")
				TargetWuhun_Skill3:SetToolTip("")
				TargetWuhun_Skill4:SetToolTip("")
				local nSkill1 = GetVoHonSkillDataWuhun(Skill1,WhLv)
				local nSkill2 = GetVoHonSkillDataWuhun(Skill2,WhLv)
				local nSkill3 = GetVoHonSkillDataWuhun(Skill3,WhLv)
				local SkillIcon1 = ShowIconSkillWuhun(nSkill1)
				local SkillIcon2 = ShowIconSkillWuhun(nSkill2)
				local SkillIcon3 = ShowIconSkillWuhun(nSkill3)
				local SkillName1,SkillInfo1 = GetVoHonSkillData(Skill1,WhLv)
				local SkillName2,SkillInfo2 = GetVoHonSkillData(Skill2,WhLv)
				local SkillName3,SkillInfo3 = GetVoHonSkillData(Skill3,WhLv)
				TargetWuhun_Skill2:SetToolTip(SkillName1.."#r"..SkillInfo1)
				TargetWuhun_Skill3:SetToolTip(SkillName2.."#r"..SkillInfo2)
				TargetWuhun_Skill4:SetToolTip(SkillName3.."#r"..SkillInfo3)
				TargetWuhun_Skill2:SetProperty("NormalImage" , SkillIcon1)
				TargetWuhun_Skill3:SetProperty("NormalImage" , SkillIcon2)
				TargetWuhun_Skill4:SetProperty("NormalImage" , SkillIcon3)
			end
		end
	end
end
function GetThongTinVoHonTarget(ItemID)
	if ItemID == -1 then
		return
	end
	local ItemName = ItemID
	local IsVoHon = 0
	local SkillPlus = "no"
	local Attr1 = "0"
	local Attr2 = "0"
	local Attr3 = "0"
	local Attr4 = "0"
	if ItemName then
		if ItemName == 10308010 then
			IsVoHon = 1
			SkillPlus = "#ccc33ccThuµc tính: Chßa kích hoÕt"
		elseif ItemName == 10308020 then
			IsVoHon = 2
			SkillPlus = "#HThuµc tính Hàn Bång, kh¡c chª Lôi Ðình"
			Attr1 = "#YBång công +"
			Attr2 = "#YKháng bång +"
			Attr3 = "#YKháng huy«n +"
			Attr4 = "#YGiäm kháng bång +"
		elseif ItemName == 10308040 then
			IsVoHon = 2
			SkillPlus = "#cFF0000Thuµc tính Li®t Höa, kh¡c chª VÕn Ðµc"
			Attr1 = "#YHöa công +"
			Attr2 = "#YKháng höa +"
			Attr3 = "#YKháng ðµc +"
			Attr4 = "#YGiäm kháng höa +"
		elseif ItemName == 10308060 then
			IsVoHon = 2
			SkillPlus = "#YThuµc tính Lôi Ðình, kh¡c chª Hàn Bång"
			Attr1 = "#YHuy«n công +"
			Attr2 = "#YKháng huy«n +"
			Attr3 = "#YKháng bång +"
			Attr4 = "#YGiäm kháng huy«n +"
		elseif ItemName == 10308080 then
			IsVoHon = 2
			SkillPlus = "#GThuµc tính VÕn Ðµc, kh¡c chª Li®t Höa"
			Attr1 = "#YÐµc công +"
			Attr2 = "#YKháng ðµc +"
			Attr3 = "#YKháng höa +"
			Attr4 = "#YGiäm kháng ðµc +"
		end
	end
	return IsVoHon,SkillPlus,Attr1,Attr2,Attr3,Attr4
end
function GetModelShowWuhunTarget(ItemID,Level)
	if ItemID == 0 then
		return 0
	end
	local Model = 0
	-- local WG = GetHumanData(359)
	local ModelShow = {600,601,602,603,604,605}
	local DataModel = {}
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
--model turn left
function TargetWuhun_Model_TurnLeft(start)
	--start
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		TargetWuhun_FakeObject:RotateBegin(-0.3);
	--stop
	else
		TargetWuhun_FakeObject:RotateEnd();
	end
end

--model turn right
function TargetWuhun_Model_TurnRight(start)
	--start
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		TargetWuhun_FakeObject:RotateBegin(0.3);
	--stop
	else
		TargetWuhun_FakeObject:RotateEnd();
	end
end

--kfs hidden event
function TargetWuhun_OnHiden()
	TargetWuhun_FakeObject:SetFakeObject("");
	this:Hide();
end



--============================================================================================================
-- ´ò¿ªÍæ¼ÒÐÅÏ¢½çÃæ
function TargetWuhun_OtherData_Page_Switch()
	TargetWuhun_FakeObject:SetFakeObject("");
	Variable:SetVariable("OtherUnionPos", TargetWuhun_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("other")
end
-- ´ò¿ªÍæ¼Ò×°±¸UI
function TargetWuhun_OtherEquip_Page_Switch()
	TargetWuhun_FakeObject:SetFakeObject("");
	Variable:SetVariable("OtherUnionPos", TargetWuhun_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenEquipFrame("other");
end
-- ´ò¿ªÍæ¼Ò³èÎïUI
function TargetWuhun_OtherPet_Page_Switch()
	TargetWuhun_FakeObject:SetFakeObject("");
	Variable:SetVariable("OtherUnionPos", TargetWuhun_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPetFrame("other");
end
--´ò¿ªÍæ¼ÒÆï³ËUI
function TargetWuhun_OtherRide_Page_Switch()
	TargetWuhun_FakeObject:SetFakeObject("");
	Variable:SetVariable("OtherUnionPos", TargetWuhun_Frame:GetProperty("UnifiedPosition"), 1);
	
	SystemSetup:OpenRidePage("other");
end
-- ´ò¿ªÍæ¼Ò²©¿ÍUI
function TargetWuhun_OtherBlog_Page_Switch()
	TargetWuhun_FakeObject:SetFakeObject("");
	Variable:SetVariable("OtherUnionPos", TargetWuhun_Frame:GetProperty("UnifiedPosition"), 1);
	local strCharName =  CachedTarget:GetData("NAME");
	local strAccount =  CachedTarget:GetData("ACCOUNTNAME")
	Blog:OpenBlogPage(strAccount,strCharName,false);
end