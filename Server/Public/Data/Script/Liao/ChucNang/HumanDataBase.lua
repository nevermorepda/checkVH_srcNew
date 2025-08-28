--Super Point Script, Dont Use ChangeMenpai()
--LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, XXXX)--Kiem tra Impact tren nguoi nhan vat--
--LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, XXXX, 0)--Them Impact len nhan vat--
--LuaFnCancelSpecificImpact(sceneId, selfId, XXXX)--Huy bo Impact tren nguoi nhan vat--

x045000_g_ScriptId = 045000
-------------------------------------------------
-------------------------------------------------
--Used t_function
x045000_g_CuongLuc		= 0; --Max: UnLimit
x045000_g_NoiLuc		= 0; --Max: UnLimit
x045000_g_TheLuc		= 0; --Max: UnLimit
x045000_g_TriLuc		= 0; --Max: UnLimit
x045000_g_ThanPhap		= 0; --Max: UnLimit

--Used Impact
x045000_g_BangCong		= 0; --Max: 19999
x045000_g_HoaCong		= 0; --Max: 19999
x045000_g_HuyenCong		= 0; --Max: 19999
x045000_g_DocCong		= 0; --Max: 19999

--Used Impact
x045000_g_KhangBang		= 0; --Max: 4096
x045000_g_KhangHoa		= 0; --Max: 4096
x045000_g_KhangHuyen	= 0; --Max: 4096
x045000_g_KhangDoc		= 0; --Max: 4096

--Used Impact
x045000_g_GKBang		= 0; --Max: 4096
x045000_g_GKHoa			= 0; --Max: 4096
x045000_g_GKHuyen		= 0; --Max: 4096
x045000_g_GKDoc			= 0; --Max: 4096

--Used (Self+Target)Impact
x045000_g_GKABang		= 0; --Max: 99
x045000_g_GKAHoa		= 0; --Max: 99
x045000_g_GKAHuyen		= 0; --Max: 99
x045000_g_GKADoc		= 0; --Max: 99

--Used Impact
x045000_g_HPMAX			= 0; --Max: 99%
x045000_g_MPMAX			= 0; --Max: 99%
x045000_g_HoiCong		= 0; --Max: 149
x045000_g_HoiThu		= 0; --Max: 149

--Used Impact + Xinfa
x045000_g_HP			= 0; --Max: 76799
x045000_g_MP			= 0; --Max: 51199
x045000_g_NgoaiCong		= 0; --Max: 51199
x045000_g_NoiCong		= 0; --Max: 51199
x045000_g_NgoaiThu		= 0; --Max: 51199
x045000_g_NoiThu		= 0; --Max: 51199
x045000_g_ChinhXac		= 0; --Max: 51199
x045000_g_NeTranh		= 0; --Max: 51199

function x045000_RemoveAnItemThatExpires(sceneId, selfId)
	local ItemID108 = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 108 )
	local Time = mytime()
	if ItemID108 ~= 0 then
		local _, szAuthor = LuaFnGetItemCreator(sceneId,selfId,108);
		if szAuthor ~= nil then
			local ItemTime = strsub(szAuthor,1,10)
			if ItemTime == "0000000000" then
				-- vinh vien
			else
				if tonumber(ItemTime) >= 86400 and tonumber(ItemTime) <= 86300 then
					LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId),"Thú cßÞi ".."#G"..GetItemName(sceneId,ItemID108).."#W s¡p hªt th¶i hÕng sØ døng, hãy chú ý!" )		
				end
				if Time >= tonumber(ItemTime) then
					LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId),"Thú cßÞi ".."#G"..GetItemName(sceneId,ItemID108).."#W ðã hªt th¶i hÕng sØ døng, h® th¯ng ðã tñ ðµng thu h°i v§t ph¦m" )		
					LuaFnEraseItem( sceneId, selfId, 108 )
					CallScriptFunction((351000),"UnEquipRide",sceneId,selfId)				
				end
			end
		end
	end
	local ItemID116 = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 116 )
	if ItemID116 ~= 0 then
		local _, szAuthor = LuaFnGetItemCreator(sceneId,selfId,116);
		if szAuthor ~= nil then
			local ItemTime = strsub(szAuthor,1,10)
			if ItemTime == "0000000000" then
				-- vinh vien
			else
				if tonumber(ItemTime) >= 86400 and tonumber(ItemTime) <= 86300 then
					LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId),"Th¶i trang ".."#G"..GetItemName(sceneId,ItemID116).."#W s¡p hªt th¶i hÕng sØ døng, hãy chú ý!" )		
				end
				if Time >= tonumber(ItemTime) then
					LuaFnSendSystemMail( sceneId, GetName(sceneId,selfId),"Th¶i trang ".."#G"..GetItemName(sceneId,ItemID116).."#W ðã hªt th¶i hÕng sØ døng, h® th¯ng ðã tñ ðµng thu h°i v§t ph¦m" )		
					LuaFnEraseItem( sceneId, selfId, 116 )
				end
			end
		end
	end	
end

function x045000_UpdateItemAnData(sceneId, selfId)
	x045000_RemoveAnItemThatExpires(sceneId, selfId)
	CallScriptFunction(359990,"CheckAgnameTime",sceneId,selfId)
	CallScriptFunction(900004,"BandLogAcInScene",sceneId,selfId)
	local Vigor = GetHumanVigor(sceneId,selfId)
	local MaxVigor = GetHumanMaxVigor(sceneId,selfId)
	if Vigor < MaxVigor then
		SetHumanVigor( sceneId, selfId, Vigor+5 )
	end
	local Energy = GetHumanEnergy(sceneId,selfId)  
	local MaxEnergy = GetHumanMaxEnergy(sceneId,selfId)
	if Energy < MaxEnergy then
		SetHumanEnergy( sceneId, selfId, Energy+5 )
	end	
end

function x045000_AddSkillKhinhCong(sceneId,selfId)
	local nKhinhCong = {23,24,25,26,27,28,29,30,31,110,111}
	for i = 1,getn(nKhinhCong) do
		if HaveSkill(sceneId,selfId,nKhinhCong[i]) == 1 then
			DelSkill(sceneId,selfId,34)
		else
			AddSkill(sceneId,selfId,34)
		end
	end 
end

function x045000_ResetDataDay(sceneId,playerId) -- reset data hang ngay
	if GetMissionData(sceneId,playerId,TIMESERVER) ~= GetNewTimeWorld(1) then
		SetMissionData(sceneId,playerId,TIMESERVER,GetNewTimeWorld(1))
		--SetMissionData(sceneId, playerId, CONGLUCDAN, 100);
		SetMissionDataEx(sceneId, playerId, MD_DOIBAOCHAU,0)
	end	
	local DayTime = GetNewTimeWorld(1)
	if GetMissionData(sceneId,playerId,HOTRO_HANGNGAY) ~= DayTime then
		SetMissionData(sceneId,playerId,HOTRO_HANGNGAY,DayTime)
		SetMissionData(sceneId,playerId,KINHHYTAMLIEN,0)
	end
	if IsHaveMission( sceneId, playerId, 9999 ) <= 0 then
		 AddMission(sceneId, playerId, 9999, 359992, 1, 1, 1)
	end
end
function x045000_DoAction(sceneId, selfId, type, version_value)
	if sceneId < 0 or selfId < 14999 or selfId > 29999 then
		return
	end
	if LuaFnIsObjValid(sceneId,selfId) ~= 1 or LuaFnIsCanDoScriptLogic(sceneId,selfId) ~= 1 then
		return
	end
	CallScriptFunction((351000),"UnEquipRide",sceneId,selfId)
	x045000_ResetDataDay(sceneId,selfId)
	if sceneId == 5 or sceneId == 402 or sceneId == 199 or sceneId == 433 then
	else
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, 22342) == 1 then
			LuaFnCancelSpecificImpact(sceneId, selfId, 22342)
		end
	end	
	x045000_RemoveAnItemThatExpires(sceneId, selfId)
	for i =402,404 do
		if GetMissionData( sceneId, selfId, i) >= 1000 then
			SetMissionData(sceneId,selfId,i,0)
			for j = 387,401 do
				SetMissionData(sceneId,selfId,j,0)
			end
		end
	end	
	if not version_value then
		BeginUICommand( sceneId )
			EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 1002001 )
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, 22341, 0)
	else
		if version_value == 10003 then --version_value in SelfEquip.lua--
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, 22341) == 1 then
				LuaFnCancelSpecificImpact(sceneId, selfId, 22341)
				LuaFnCancelSpecificImpact(sceneId,selfId,9800)
				LuaFnCancelSpecificImpact(sceneId,selfId,9801)
				LuaFnCancelSpecificImpact(sceneId,selfId,9802)
				LuaFnCancelSpecificImpact(sceneId,selfId,9803)
				LuaFnCancelSpecificImpact(sceneId,selfId,9804)
				LuaFnCancelSpecificImpact(sceneId,selfId,9805)
				LuaFnCancelSpecificImpact(sceneId,selfId,9806)
				LuaFnCancelSpecificImpact(sceneId,selfId,9807)
				LuaFnCancelSpecificImpact(sceneId,selfId,9808)
				LuaFnCancelSpecificImpact(sceneId,selfId,9809)		
			end
		else
			BeginUICommand( sceneId )
				EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId, 1002001 )
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, 22341, 0)
		end
	end
	x045000_AddSkillKhinhCong(sceneId,selfId)
	local nA = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
	nA[1],nA[2],nA[3],nA[4],nA[5],nA[6],nA[7],nA[8],nA[9],nA[10],nA[11],nA[12],nA[13],nA[14],nA[15],nA[16],nA[17],nA[18],nA[19],nA[20] = CallScriptFunction(359990,"GetAgnameEffectData",sceneId,selfId)	
	if GetMissionData(sceneId,selfId,TITLE_EFFECT) ~= 0 then
		x045000_g_HP = x045000_g_HP + nA[1]
		x045000_g_BangCong = x045000_g_BangCong + nA[2] + nA[20]
		x045000_g_HoaCong = x045000_g_HoaCong + nA[4] + nA[20]
		x045000_g_HuyenCong = x045000_g_HuyenCong + nA[6] + nA[20]
		x045000_g_DocCong = x045000_g_DocCong + nA[8] + nA[20]
		x045000_g_KhangBang = x045000_g_KhangBang + nA[3]
		x045000_g_KhangHoa = x045000_g_KhangHoa + nA[5]
		x045000_g_KhangHuyen = x045000_g_KhangHuyen + nA[7]
		x045000_g_KhangDoc = x045000_g_KhangDoc + nA[9]
		x045000_g_NgoaiCong = x045000_g_NgoaiCong + nA[10]
		x045000_g_NoiCong = x045000_g_NoiCong + nA[12]
		x045000_g_CuongLuc = x045000_g_CuongLuc + nA[14]+ nA[19]
		x045000_g_NoiLuc = x045000_g_NoiLuc + nA[15]+ nA[19]
		x045000_g_TheLuc = x045000_g_TheLuc + nA[16] + nA[19]
		x045000_g_TriLuc = x045000_g_TriLuc + nA[17]+ nA[19]
		x045000_g_ThanPhap = x045000_g_ThanPhap + nA[18] + nA[19]
	end	
	-- if GetName(sceneId, selfId) == "BOSS"  then
		-- x045000_g_BangCong = x045000_g_BangCong + 10000
		-- x045000_g_HoaCong = x045000_g_HoaCong + 10000
		-- x045000_g_HuyenCong = x045000_g_HuyenCong + 10000
		-- x045000_g_DocCong = x045000_g_DocCong + 10000
		-- x045000_g_NoiLuc = x045000_g_NoiLuc + 1000000
		-- x045000_g_TheLuc = x045000_g_TheLuc + 1000000
		-- x045000_g_ThanPhap = x045000_g_ThanPhap + 1000000
	-- end
	local guId = LuaFnObjId2Guid(sceneId, selfId) -- 1000101912 
	local Name = GetName(sceneId, selfId)
	local ItemID100 = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 100 )
	local Exterior = GetMissionData(sceneId,selfId,EXTERIOR)
	if ItemID100 ~= 0 then
		if Exterior ~= 0 then
			if Exterior == 1 then
				x045000_g_BangCong = x045000_g_BangCong+80
			elseif Exterior == 2 then
				x045000_g_HoaCong = x045000_g_HoaCong+80
			elseif Exterior == 3 then
				x045000_g_BangCong = x045000_g_BangCong+80
			elseif Exterior == 4 then
				x045000_g_HuyenCong = x045000_g_HuyenCong+80
			elseif Exterior == 5 then
				x045000_g_BangCong = x045000_g_BangCong+80
			elseif Exterior == 6 then
				x045000_g_DocCong = x045000_g_DocCong+60
				x045000_g_ThanPhap = x045000_g_ThanPhap+35
			elseif Exterior == 7 then
				x045000_g_DocCong = x045000_g_DocCong+50
				x045000_g_HoiCong = x045000_g_HoiCong+5
			elseif Exterior == 8 then
				x045000_g_HuyenCong = x045000_g_HuyenCong+50
				x045000_g_TheLuc = x045000_g_TheLuc+50		
			elseif Exterior == 9 then
				x045000_g_DocCong = x045000_g_DocCong+60
				x045000_g_ChinhXac = x045000_g_ChinhXac+1150
			elseif Exterior == 10 then
				x045000_g_HoaCong = x045000_g_HoaCong+60
				x045000_g_NgoaiCong = x045000_g_NgoaiCong+625		
			elseif Exterior == 11 then
				x045000_g_HuyenCong = x045000_g_HuyenCong+60
				x045000_g_NoiCong = x045000_g_NoiCong+625		
			elseif Exterior == 12 then
				x045000_g_BangCong = x045000_g_BangCong+60
				x045000_g_NoiCong = x045000_g_NoiCong+625		
			elseif Exterior == 13 then
				x045000_g_HuyenCong = x045000_g_HuyenCong+60
				x045000_g_NgoaiCong = x045000_g_NgoaiCong+625				
			elseif Exterior == 14 then
				x045000_g_BangCong = x045000_g_BangCong+80		
			elseif Exterior == 15 then
				x045000_g_HuyenCong = x045000_g_HuyenCong+80		
			elseif Exterior == 16 then
				x045000_g_HoaCong = x045000_g_HoaCong+80		
			elseif Exterior == 17 then
				x045000_g_TheLuc = x045000_g_TheLuc+70		
				x045000_g_ThanPhap = x045000_g_ThanPhap+45		
			elseif Exterior == 18 then
				x045000_g_HoaCong = x045000_g_HoaCong+50		
				x045000_g_GKHoa = x045000_g_GKHoa+20		
			elseif Exterior == 19 then
				x045000_g_BangCong = x045000_g_BangCong+50		
				x045000_g_GKBang = x045000_g_GKBang+20		
			elseif Exterior == 20 then
				x045000_g_HoiCong = x045000_g_HoiCong+10		
				x045000_g_HoiThu = x045000_g_HoiThu+10		
			elseif Exterior == 21 then
				x045000_g_TheLuc = x045000_g_TheLuc+95		
				x045000_g_ThanPhap = x045000_g_ThanPhap+55		
			elseif Exterior == 22 then
				x045000_g_DocCong = x045000_g_DocCong+50		
				x045000_g_GKDoc = x045000_g_GKDoc+20		
			elseif Exterior == 23 then
				x045000_g_DocCong = x045000_g_DocCong+50		
				x045000_g_GKDoc = x045000_g_GKDoc+20				
			elseif Exterior == 24 then
				x045000_g_BangCong = x045000_g_BangCong+50		
				x045000_g_GKBang = x045000_g_GKBang+20		
			elseif Exterior == 25 then
				x045000_g_DocCong = x045000_g_DocCong+50		
				x045000_g_GKDoc = x045000_g_GKDoc+20		
			elseif Exterior == 26 then
				x045000_g_BangCong = x045000_g_BangCong+60		
				x045000_g_ChinhXac = x045000_g_ChinhXac+1150
				-- chua co
			elseif Exterior == 27 then
				x045000_g_HuyenCong = x045000_g_HuyenCong+50		
				x045000_g_GKHuyen = x045000_g_GKHuyen+20
				-- chua co
			end
		end
	end
	local xHit = 0	
	local Item114 = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 114 ); --UYEN--
	if Item114 ~= 0 then
		local BaseHit = LuaFnGetBaseHit(sceneId, selfId)
		if Item114 == 10555010 then
			xHit = floor(BaseHit/2/100*5+BaseHit/2)
		end
		if Item114 == 10555023 then
			xHit = floor(BaseHit/2/100*10+BaseHit/2)
		end
	end
	x045000_g_ChinhXac = x045000_g_ChinhXac + xHit
	local Item116 = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 116 ); --ThoiTrang--
	if Item116 ~= 0 then
		local _, szAuthor = LuaFnGetItemCreator(sceneId,selfId,116);
		local number = 0
		if szAuthor == nil then
		else
			local ItemAttr1 = "0"
			local nItemAttr1 = 0
			local ItemAttr2 = "0"
			local nItemAttr2 = 0
			local ItemAttr3 = "0"
			local nItemAttr3 = 0
			number = tonumber(strlen(szAuthor))			
			if number >= 15 then
				ItemAttr1 = strsub(szAuthor,11,11)
				nItemAttr1 = tonumber(strsub(szAuthor,12,15))
			end
			if number >= 18 then
				ItemAttr2 = strsub(szAuthor,16,16)
				nItemAttr2 = tonumber(strsub(szAuthor,17,18))
			end
			if number >= 21 then
				ItemAttr3 = strsub(szAuthor,19,19)
				nItemAttr3 = tonumber(strsub(szAuthor,20,21))
			end
			if ItemAttr1 == "A" then
				x045000_g_HP = x045000_g_HP+nItemAttr1
			end
			if ItemAttr2 == "Z" then
				x045000_g_CuongLuc = x045000_g_CuongLuc+nItemAttr2
				x045000_g_NoiLuc = x045000_g_NoiLuc+nItemAttr2
				x045000_g_TheLuc = x045000_g_TheLuc+nItemAttr2
				x045000_g_TriLuc = x045000_g_TriLuc+nItemAttr2
				x045000_g_ThanPhap = x045000_g_ThanPhap+nItemAttr2
			end
			if ItemAttr3 == "Q" then
				x045000_g_CuongLuc = x045000_g_CuongLuc+nItemAttr3
				x045000_g_NoiLuc = x045000_g_NoiLuc+nItemAttr3
				x045000_g_TheLuc = x045000_g_TheLuc+nItemAttr3
				x045000_g_TriLuc = x045000_g_TriLuc+nItemAttr3
				x045000_g_ThanPhap = x045000_g_ThanPhap+nItemAttr3
			end
		end
	end
	local Item108 = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 108 ); --ky--
	if Item108 ~= 0 then
		local _, szAuthor = LuaFnGetItemCreator(sceneId,selfId,108);
		local number = 0
		if szAuthor == nil then
		else
			number = tonumber(strlen(szAuthor))
			local ItemAttr1 = "0"
			local nItemAttr1 = 0
			local ItemAttr2 = "0"
			local nItemAttr2 = 0
			local ItemAttr3 = "0"
			local nItemAttr3 = 0			
			if number >= 15 then
				ItemAttr1 = strsub(szAuthor,11,11)
				nItemAttr1 = tonumber(strsub(szAuthor,12,15))
			end
			if number >= 19 then
				ItemAttr2 = strsub(szAuthor,16,16)
				nItemAttr2 = tonumber(strsub(szAuthor,17,18))
			end
			if number >= 21 then
				ItemAttr3 = strsub(szAuthor,19,19)
				nItemAttr3 = tonumber(strsub(szAuthor,20,21))
			end			
			if ItemAttr1 == "A" then
				x045000_g_HP = x045000_g_HP+nItemAttr1
			end
			if ItemAttr2 == "Z" then
				x045000_g_CuongLuc = x045000_g_CuongLuc+nItemAttr2
				x045000_g_NoiLuc = x045000_g_NoiLuc+nItemAttr2
				x045000_g_TheLuc = x045000_g_TheLuc+nItemAttr2
				x045000_g_TriLuc = x045000_g_TriLuc+nItemAttr2
				x045000_g_ThanPhap = x045000_g_ThanPhap+nItemAttr2
			end
			if ItemAttr3 == "Q" then
				x045000_g_CuongLuc = x045000_g_CuongLuc+nItemAttr3
				x045000_g_NoiLuc = x045000_g_NoiLuc+nItemAttr3
				x045000_g_TheLuc = x045000_g_TheLuc+nItemAttr3
				x045000_g_TriLuc = x045000_g_TriLuc+nItemAttr3
				x045000_g_ThanPhap = x045000_g_ThanPhap+nItemAttr3
			end			
		end
	end
	--Dieu Van	
	local Item118 = LuaFnGetItemTableIndexByIndex( sceneId, selfId, 118 ); --VoHon--
	if WuhunVersion == 1 then
		local Item118_Author = "";
		if Item118 >= 10308001 and Item118 <= 10308008 then
			x045000_ModelWuHun(sceneId, selfId,Item118)
			local nWG = GetMissionData(sceneId,selfId,WUHUN_MODELACTIVE)
			if tonumber(nWG) ~= 0 then
				local WGActivate = {353,354,355,356,357,358}
				local WG = GetMissionData(sceneId, selfId, WGActivate[tonumber(nWG)])
				local _,_,_,attr1,attr2,attr3,_ = CallScriptFunction((359996),"GetItemWGInfo",sceneId,selfId,WG)
				local AtWg = {attr1,attr1,attr1,attr1,attr2,attr3}
				SetMissionData(sceneId,selfId,419,AtWg[nWG])
			end
			local WgBangCong,WgHoaCong,WgHuyenCong,WgDocCong,WgTheLuc,WgThanPhap = CallScriptFunction(359994,"GetWgDataProperty",sceneId,selfId)
			x045000_g_BangCong = x045000_g_BangCong+WgBangCong
			x045000_g_HoaCong = x045000_g_HoaCong+WgHoaCong
			x045000_g_HuyenCong = x045000_g_HuyenCong+WgHuyenCong
			x045000_g_DocCong = x045000_g_DocCong+WgDocCong
			x045000_g_TheLuc = x045000_g_TheLuc+WgTheLuc
			x045000_g_ThanPhap = x045000_g_ThanPhap+WgThanPhap
			x045000_g_NgoaiCong = x045000_g_NgoaiCong	
			x045000_g_NoiCong = x045000_g_NoiCong	
			x045000_g_NgoaiThu = x045000_g_NgoaiThu	
			x045000_g_NoiThu = x045000_g_NoiThu	
			
			local Author, szAuthor = LuaFnGetItemCreator(sceneId,selfId,118);
			if szAuthor then
				Item118_Author = szAuthor;
			else
				Item118_Author = "0010000050010----------------------------00";
			end		
			local VoHon_Property = {}
				VoHon_Property[1] = { 2, 1, 1, 1, 1, 2, 1, 1, 1, 1, 2, 1, 2, 2, 2, 3, 1, 2, 2, 2, 3, 1, 2, 2, 2 }
				VoHon_Property[2] = { 2, 1, 2, 1, 1, 3, 1, 3, 1, 1, 3, 1, 3, 2, 2, 3, 1, 3, 2, 2, 3, 1, 3, 2, 2 }
				VoHon_Property[3] = { 3, 1, 2, 2, 2, 3, 1, 3, 3, 3, 3, 1, 3, 3, 3, 4, 1, 3, 3, 3, 4, 1, 3, 3, 3 }
				VoHon_Property[4] = { 3, 1, 3, 2, 2, 3, 1, 3, 3, 3, 4, 1, 4, 3, 3, 4, 1, 4, 3, 3, 5, 1, 5, 3, 3 }
				VoHon_Property[5] = { 4, 1, 3, 3, 3, 5, 1, 3, 3, 3, 6, 2, 4, 4, 4, 6, 2, 4, 4, 4, 7, 2, 5, 5, 5 }
				VoHon_Property[6] = { 5, 1, 4, 3, 3, 6, 1, 5, 3, 3, 6, 2, 5, 4, 4, 7, 2, 6, 4, 4, 8, 2, 6, 5, 5 }
				VoHon_Property[7] = { 6, 1, 4, 3, 3, 6, 1, 5, 3, 3, 7, 2, 5, 4, 4, 8, 2, 6, 4, 4, 9, 2, 6, 5, 5 }
				VoHon_Property[8] = { 6, 1, 5, 4, 4, 6, 1, 6, 5, 5, 8, 2, 6, 5, 5, 9, 2, 7, 6, 6, 9, 2, 8, 6, 6 }
				VoHon_Property[9] = { 6, 1, 5, 4, 4, 7, 1, 6, 5, 5, 8, 2, 6, 5, 5, 9, 2, 7, 6, 6, 10, 2, 8, 6, 6 }
				VoHon_Property[10] = { 8, 2, 6, 5, 5, 9, 2, 6, 6, 6, 10, 2, 8, 6, 6, 11, 3, 9, 7, 7, 12, 3, 9, 8, 8 }
				VoHon_Property[11] = { 8, 2, 6, 5, 5, 9, 2, 6, 6, 6, 11, 2, 8, 6, 6, 12, 3, 9, 7, 7, 13, 3, 9, 8, 8 }
				VoHon_Property[12] = { 9, 2, 6, 5, 5, 10, 2, 8, 6, 6, 11, 2, 9, 6, 6, 12, 3, 10, 7, 7, 14, 3, 11, 8, 8 }
				VoHon_Property[13] = { 9, 2, 6, 6, 6, 10, 2, 8, 6, 6, 12, 2, 9, 8, 8, 13, 3, 10, 9, 9, 15, 3, 11, 9, 9 }
				VoHon_Property[14] = { 9, 2, 8, 6, 6, 11, 2, 9, 6, 6, 12, 2, 10, 8, 8, 14, 3, 11, 9, 9, 15, 3, 12, 9, 9 }
				VoHon_Property[15] = { 11, 2, 8, 6, 6, 12, 3, 9, 8, 8, 14, 3, 10, 9, 9, 16, 3, 11, 10, 10, 18, 3, 12, 11, 11 }
				VoHon_Property[16] = { 11, 2, 9, 6, 6, 13, 3, 10, 8, 8, 15, 3, 11, 9, 9, 17, 3, 12, 10, 10, 18, 3, 14, 11, 11 }
				VoHon_Property[17] = { 12, 2, 9, 6, 6, 14, 3, 10, 8, 8, 15, 3, 11, 9, 9, 18, 3, 12, 10, 10, 19, 3, 14, 11, 11 }
				VoHon_Property[18] = { 12, 2, 9, 8, 8, 14, 3, 11, 9, 9, 16, 3, 12, 10, 10, 18, 3, 14, 11, 11, 20, 3, 15, 12, 12 }
				VoHon_Property[19] = { 12, 2, 9, 8, 8, 15, 3, 11, 9, 9, 17, 3, 12, 10, 10, 18, 3, 14, 11, 11, 21, 3, 15, 12, 12 }
				VoHon_Property[20] = { 14, 3, 10, 9, 9, 16, 3, 12, 10, 10, 18, 3, 14, 11, 11, 21, 4, 15, 12, 12, 23, 4, 17, 14, 14 }
				VoHon_Property[21] = { 15, 3, 10, 9, 9, 17, 3, 12, 10, 10, 19, 3, 14, 11, 11, 21, 4, 15, 12, 12, 24, 4, 17, 14, 14 }
				VoHon_Property[22] = { 15, 3, 11, 9, 9, 17, 3, 13, 10, 10, 20, 3, 15, 11, 11, 22, 4, 17, 12, 12, 24, 4, 18, 14, 14 }
				VoHon_Property[23] = { 15, 3, 11, 9, 9, 18, 3, 13, 11, 11, 20, 3, 15, 12, 12, 23, 4, 17, 14, 14, 25, 4, 18, 15, 15 }
				VoHon_Property[24] = { 15, 3, 12, 9, 9, 18, 3, 14, 11, 11, 21, 3, 16, 12, 12, 24, 4, 18, 14, 14, 26, 4, 20, 15, 15 }
				VoHon_Property[25] = { 17, 3, 12, 10, 10, 20, 3, 14, 12, 12, 23, 4, 16, 14, 14, 25, 4, 18, 15, 15, 28, 5, 20, 17, 17 }
				VoHon_Property[26] = { 18, 3, 13, 10, 10, 21, 3, 15, 12, 12, 23, 4, 17, 14, 14, 26, 4, 19, 15, 15, 29, 5, 21, 17, 17 }
				VoHon_Property[27] = { 18, 3, 13, 10, 10, 21, 3, 15, 12, 12, 24, 4, 17, 14, 14, 27, 4, 19, 15, 15, 30, 5, 21, 17, 17 }
				VoHon_Property[28] = { 18, 3, 14, 11, 11, 21, 3, 16, 13, 13, 24, 4, 18, 15, 15, 27, 4, 21, 17, 17, 30, 5, 23, 18, 18 }
				VoHon_Property[29] = { 19, 3, 14, 11, 11, 22, 3, 16, 13, 13, 25, 4, 18, 15, 15, 28, 4, 21, 17, 17, 31, 5, 23, 18, 18 }
				VoHon_Property[30] = { 20, 3, 15, 12, 12, 24, 4, 17, 14, 14, 27, 5, 20, 16, 16, 30, 5, 22, 18, 18, 33, 6, 24, 20, 20 }
				VoHon_Property[31] = { 21, 3, 15, 12, 12, 24, 4, 17, 14, 14, 27, 5, 20, 16, 16, 31, 5, 22, 18, 18, 34, 6, 24, 20, 20 }
				VoHon_Property[32] = { 21, 3, 15, 12, 12, 24, 4, 18, 14, 14, 28, 5, 21, 16, 16, 31, 5, 24, 18, 18, 35, 6, 26, 20, 20 }
				VoHon_Property[33] = { 21, 3, 15, 13, 13, 25, 4, 18, 15, 15, 29, 5, 21, 17, 17, 32, 5, 24, 19, 19, 36, 6, 26, 21, 21 }
				VoHon_Property[34] = { 22, 3, 17, 13, 13, 26, 4, 19, 15, 15, 29, 5, 22, 17, 17, 33, 5, 24, 19, 19, 36, 6, 27, 21, 21 }
				VoHon_Property[35] = { 24, 4, 17, 14, 14, 27, 5, 19, 16, 16, 31, 5, 22, 18, 18, 35, 6, 24, 21, 21, 39, 6, 27, 23, 23 }
				VoHon_Property[36] = { 24, 4, 18, 14, 14, 27, 5, 21, 16, 16, 32, 5, 23, 18, 18, 36, 6, 26, 21, 21, 39, 6, 29, 23, 23 }
				VoHon_Property[37] = { 24, 4, 18, 14, 14, 28, 5, 21, 16, 16, 32, 5, 23, 18, 18, 36, 6, 26, 21, 21, 40, 6, 29, 23, 23 }
				VoHon_Property[38] = { 24, 4, 18, 15, 15, 29, 5, 21, 17, 17, 33, 5, 24, 20, 20, 37, 6, 27, 22, 22, 41, 6, 30, 24, 24 }
				VoHon_Property[39] = { 25, 4, 18, 15, 15, 30, 5, 21, 17, 17, 33, 5, 24, 20, 20, 38, 6, 27, 22, 22, 42, 6, 30, 24, 24 }
				VoHon_Property[40] = { 27, 4, 19, 15, 15, 31, 5, 22, 18, 18, 35, 6, 26, 21, 21, 39, 6, 29, 24, 24, 44, 7, 32, 26, 26 }
				VoHon_Property[41] = { 27, 4, 19, 15, 15, 31, 5, 22, 18, 18, 36, 6, 26, 21, 21, 40, 6, 29, 24, 24, 45, 7, 32, 26, 26 }
				VoHon_Property[42] = { 27, 4, 20, 15, 15, 32, 5, 24, 18, 18, 36, 6, 27, 21, 21, 41, 6, 30, 24, 24, 45, 7, 33, 26, 26 }
				VoHon_Property[43] = { 28, 4, 20, 17, 17, 33, 5, 24, 19, 19, 37, 6, 27, 22, 22, 42, 6, 30, 24, 24, 46, 7, 33, 27, 27 }
				VoHon_Property[44] = { 28, 4, 21, 17, 17, 33, 5, 24, 19, 19, 38, 6, 28, 22, 22, 42, 6, 31, 24, 24, 47, 7, 35, 27, 27 }
				VoHon_Property[45] = { 30, 5, 21, 18, 18, 35, 6, 24, 21, 21, 39, 6, 28, 23, 23, 45, 7, 31, 26, 26, 49, 8, 35, 29, 29 }
				VoHon_Property[46] = { 30, 5, 22, 18, 18, 35, 6, 26, 21, 21, 40, 6, 29, 23, 23, 45, 7, 33, 26, 26, 50, 8, 36, 29, 29 }
				VoHon_Property[47] = { 30, 5, 22, 18, 18, 36, 6, 26, 21, 21, 41, 6, 29, 23, 23, 45, 7, 33, 26, 26, 51, 8, 36, 29, 29 }
				VoHon_Property[48] = { 31, 5, 23, 18, 18, 36, 6, 27, 21, 21, 41, 6, 30, 24, 24, 46, 7, 34, 27, 27, 51, 8, 38, 30, 30 }
				VoHon_Property[49] = { 31, 5, 23, 18, 18, 36, 6, 27, 21, 21, 42, 6, 30, 24, 24, 47, 7, 34, 27, 27, 52, 8, 38, 30, 30 }
				VoHon_Property[50] = { 33, 6, 24, 19, 19, 38, 6, 27, 22, 22, 44, 7, 32, 26, 26, 49, 8, 36, 29, 29, 54, 9, 39, 32, 32 }
				VoHon_Property[51] = { 33, 6, 24, 19, 19, 39, 6, 27, 22, 22, 44, 7, 32, 26, 26, 50, 8, 36, 29, 29, 55, 9, 39, 32, 32 }
				VoHon_Property[52] = { 33, 6, 24, 19, 19, 39, 6, 29, 22, 22, 45, 7, 33, 26, 26, 51, 8, 37, 29, 29, 56, 9, 41, 32, 32 }
				VoHon_Property[53] = { 34, 6, 24, 20, 20, 40, 6, 29, 24, 24, 45, 7, 33, 27, 27, 51, 8, 37, 30, 30, 57, 9, 41, 33, 33 }
				VoHon_Property[54] = { 35, 6, 26, 20, 20, 40, 6, 30, 24, 24, 46, 7, 34, 27, 27, 51, 8, 38, 30, 30, 57, 9, 42, 33, 33 }
				VoHon_Property[55] = { 36, 6, 26, 21, 21, 42, 6, 30, 24, 24, 48, 8, 34, 28, 28, 54, 9, 38, 31, 31, 60, 9, 42, 35, 35 }
				VoHon_Property[56] = { 36, 6, 27, 21, 21, 42, 6, 31, 24, 24, 48, 8, 35, 28, 28, 54, 9, 39, 31, 31, 60, 9, 44, 35, 35 }
				VoHon_Property[57] = { 37, 6, 27, 21, 21, 43, 6, 31, 24, 24, 49, 8, 35, 28, 28, 55, 9, 39, 31, 31, 61, 9, 44, 35, 35 }
				VoHon_Property[58] = { 37, 6, 27, 22, 22, 43, 6, 32, 26, 26, 50, 8, 36, 29, 29, 56, 9, 41, 33, 33, 62, 9, 45, 36, 36 }
				VoHon_Property[59] = { 38, 6, 27, 22, 22, 44, 6, 32, 26, 26, 50, 8, 36, 29, 29, 57, 9, 41, 33, 33, 63, 9, 45, 36, 36 }
				VoHon_Property[60] = { 39, 6, 28, 23, 23, 45, 7, 33, 27, 27, 52, 8, 38, 30, 30, 58, 9, 42, 34, 34, 65, 10, 47, 38, 38 }
				VoHon_Property[61] = { 39, 6, 28, 23, 23, 46, 7, 33, 27, 27, 53, 8, 38, 30, 30, 59, 9, 42, 34, 34, 66, 10, 47, 38, 38 }
				VoHon_Property[62] = { 40, 6, 29, 23, 23, 47, 7, 34, 27, 27, 53, 8, 39, 30, 30, 60, 9, 44, 34, 34, 66, 10, 48, 38, 38 }
				VoHon_Property[63] = { 40, 6, 29, 24, 24, 47, 7, 34, 27, 27, 54, 8, 39, 32, 32, 60, 9, 44, 36, 36, 67, 10, 48, 39, 39 }
				VoHon_Property[64] = { 41, 6, 30, 24, 24, 48, 7, 35, 27, 27, 54, 8, 40, 32, 32, 61, 9, 45, 36, 36, 68, 10, 50, 39, 39 }
				VoHon_Property[65] = { 42, 6, 30, 24, 24, 49, 8, 35, 29, 29, 56, 9, 40, 33, 33, 63, 10, 45, 37, 37, 70, 11, 50, 41, 41 }
				VoHon_Property[66] = { 42, 6, 31, 24, 24, 50, 8, 36, 29, 29, 57, 9, 41, 33, 33, 64, 10, 46, 37, 37, 71, 11, 51, 41, 41 }
				VoHon_Property[67] = { 43, 6, 31, 24, 24, 51, 8, 36, 29, 29, 57, 9, 41, 33, 33, 65, 10, 46, 37, 37, 72, 11, 51, 41, 41 }
				VoHon_Property[68] = { 44, 6, 32, 26, 26, 51, 8, 37, 30, 30, 58, 9, 42, 34, 34, 65, 10, 48, 38, 38, 72, 11, 53, 42, 42 }
				VoHon_Property[69] = { 44, 6, 32, 26, 26, 51, 8, 37, 30, 30, 59, 9, 42, 34, 34, 66, 10, 48, 38, 38, 73, 11, 53, 42, 42 }
				VoHon_Property[70] = { 45, 7, 33, 27, 27, 53, 9, 38, 31, 31, 60, 9, 44, 35, 35, 68, 11, 49, 39, 39, 75, 12, 54, 44, 44 }
				VoHon_Property[71] = { 46, 7, 33, 27, 27, 54, 9, 38, 31, 31, 61, 9, 44, 35, 35, 69, 11, 49, 39, 39, 76, 12, 54, 44, 44 }
				VoHon_Property[72] = { 46, 7, 33, 27, 27, 54, 9, 39, 31, 31, 62, 9, 45, 35, 35, 69, 11, 51, 39, 39, 77, 12, 56, 44, 44 }
				VoHon_Property[73] = { 47, 7, 33, 27, 27, 54, 9, 39, 32, 32, 62, 9, 45, 36, 36, 70, 11, 51, 41, 41, 78, 12, 56, 45, 45 }
				VoHon_Property[74] = { 47, 7, 35, 27, 27, 55, 9, 40, 32, 32, 63, 9, 46, 36, 36, 71, 11, 51, 41, 41, 78, 12, 57, 45, 45 }
				VoHon_Property[75] = { 48, 8, 35, 28, 28, 57, 9, 40, 33, 33, 65, 10, 46, 38, 38, 72, 11, 51, 42, 42, 81, 12, 57, 47, 47 }
				VoHon_Property[76] = { 49, 8, 36, 28, 28, 57, 9, 42, 33, 33, 65, 10, 47, 38, 38, 73, 11, 53, 42, 42, 81, 12, 59, 47, 47 }
				VoHon_Property[77] = { 49, 8, 36, 28, 28, 57, 9, 42, 33, 33, 66, 10, 47, 38, 38, 74, 11, 53, 42, 42, 82, 12, 59, 47, 47 }
				VoHon_Property[78] = { 50, 8, 36, 29, 29, 58, 9, 42, 34, 34, 66, 10, 48, 39, 39, 75, 11, 54, 44, 44, 83, 12, 60, 48, 48 }
				VoHon_Property[79] = { 51, 8, 36, 29, 29, 59, 9, 42, 34, 34, 67, 10, 48, 39, 39, 75, 11, 54, 44, 44, 84, 12, 60, 48, 48 }
				VoHon_Property[80] = { 51, 8, 37, 30, 30, 60, 9, 43, 35, 35, 69, 11, 50, 40, 40, 78, 12, 56, 45, 45, 86, 13, 62, 50, 50 }
				VoHon_Property[81] = { 52, 8, 37, 30, 30, 61, 9, 43, 35, 35, 69, 11, 50, 40, 40, 78, 12, 56, 45, 45, 87, 13, 62, 50, 50 }
				VoHon_Property[82] = { 53, 8, 38, 30, 30, 61, 9, 45, 35, 35, 70, 11, 51, 40, 40, 78, 12, 57, 45, 45, 87, 13, 63, 50, 50 }
				VoHon_Property[83] = { 53, 8, 38, 31, 31, 62, 9, 45, 36, 36, 71, 11, 51, 41, 41, 79, 12, 57, 46, 46, 88, 13, 63, 51, 51 }
				VoHon_Property[84] = { 54, 8, 39, 31, 31, 63, 9, 45, 36, 36, 71, 11, 52, 41, 41, 80, 12, 58, 46, 46, 89, 13, 65, 51, 51 }
				VoHon_Property[85] = { 55, 9, 39, 32, 32, 64, 10, 45, 37, 37, 73, 11, 52, 42, 42, 82, 12, 58, 48, 48, 91, 14, 65, 53, 53 }
				VoHon_Property[86] = { 55, 9, 40, 32, 32, 64, 10, 47, 37, 37, 74, 11, 53, 42, 42, 83, 12, 60, 48, 48, 92, 14, 66, 53, 53 }
				VoHon_Property[87] = { 56, 9, 40, 32, 32, 65, 10, 47, 37, 37, 74, 11, 53, 42, 42, 84, 12, 60, 48, 48, 93, 14, 66, 53, 53 }
				VoHon_Property[88] = { 56, 9, 41, 33, 33, 66, 10, 48, 38, 38, 75, 11, 54, 44, 44, 84, 12, 61, 49, 49, 93, 14, 68, 54, 54 }
				VoHon_Property[89] = { 57, 9, 41, 33, 33, 66, 10, 48, 38, 38, 75, 11, 54, 44, 44, 85, 12, 61, 49, 49, 94, 14, 68, 54, 54 }
				VoHon_Property[90] = { 58, 9, 42, 33, 33, 68, 10, 48, 39, 39, 77, 12, 56, 45, 45, 87, 13, 63, 51, 51, 96, 15, 69, 56, 56 }
				VoHon_Property[91] = { 58, 9, 42, 33, 33, 68, 10, 48, 39, 39, 78, 12, 56, 45, 45, 87, 13, 63, 51, 51, 97, 15, 69, 56, 56 }
				VoHon_Property[92] = { 59, 9, 42, 33, 33, 69, 10, 50, 39, 39, 78, 12, 57, 45, 45, 88, 13, 64, 51, 51, 98, 15, 71, 56, 56 }
				VoHon_Property[93] = { 60, 9, 42, 35, 35, 69, 10, 50, 40, 40, 79, 12, 57, 46, 46, 89, 13, 64, 51, 51, 99, 15, 71, 57, 57 }
				VoHon_Property[94] = { 60, 9, 44, 35, 35, 69, 10, 51, 40, 40, 80, 12, 58, 46, 46, 90, 13, 65, 51, 51, 99, 15, 72, 57, 57 }
				VoHon_Property[95] = { 61, 9, 44, 36, 36, 72, 11, 51, 42, 42, 81, 12, 58, 47, 47, 92, 14, 65, 53, 53, 102, 15, 72, 59, 59 }
				VoHon_Property[96] = { 62, 9, 45, 36, 36, 72, 11, 52, 42, 42, 82, 12, 59, 47, 47, 92, 14, 66, 53, 53, 102, 15, 74, 59, 59 }
				VoHon_Property[97] = { 62, 9, 45, 36, 36, 72, 11, 52, 42, 42, 83, 12, 59, 47, 47, 93, 14, 66, 53, 53, 103, 15, 74, 59, 59 }
				VoHon_Property[98] = { 63, 9, 45, 36, 36, 73, 11, 53, 42, 42, 83, 12, 60, 48, 48, 93, 14, 68, 54, 54, 104, 15, 75, 60, 60 }
				VoHon_Property[99] = { 63, 9, 45, 36, 36, 73, 11, 53, 42, 42, 84, 12, 60, 48, 48, 94, 14, 68, 54, 54, 105, 15, 75, 60, 60 }
				VoHon_Property[100] = { 64, 10, 46, 37, 37, 75, 12, 54, 43, 43, 86, 13, 62, 50, 50, 96, 15, 69, 56, 56, 107, 16, 77, 62, 62 }
				VoHon_Property[101] = { 65, 10, 46, 37, 37, 75, 12, 54, 43, 43, 86, 13, 62, 50, 50, 97, 15, 69, 56, 56, 108, 16, 77, 62, 62 }
				VoHon_Property[102] = { 65, 10, 47, 37, 37, 76, 12, 55, 43, 43, 87, 13, 63, 50, 50, 98, 15, 71, 56, 56, 108, 16, 78, 62, 62 }
				VoHon_Property[103] = { 66, 10, 47, 38, 38, 77, 12, 55, 45, 45, 87, 13, 63, 51, 51, 99, 15, 71, 57, 57, 109, 16, 78, 63, 63 }
				VoHon_Property[104] = { 66, 10, 48, 38, 38, 77, 12, 56, 45, 45, 88, 13, 64, 51, 51, 99, 15, 72, 57, 57, 110, 16, 80, 63, 63 }
				VoHon_Property[105] = { 67, 10, 48, 39, 39, 78, 12, 56, 45, 45, 90, 14, 64, 52, 52, 101, 15, 72, 58, 58, 112, 17, 80, 65, 65 }
				VoHon_Property[106] = { 68, 10, 49, 39, 39, 79, 12, 57, 45, 45, 90, 14, 65, 52, 52, 102, 15, 73, 58, 58, 113, 17, 81, 65, 65 }
				VoHon_Property[107] = { 69, 10, 49, 39, 39, 80, 12, 57, 45, 45, 91, 14, 65, 52, 52, 102, 15, 73, 58, 58, 114, 17, 81, 65, 65 }
				VoHon_Property[108] = { 69, 10, 50, 40, 40, 80, 12, 58, 47, 47, 92, 14, 66, 53, 53, 103, 15, 75, 60, 60, 114, 17, 83, 66, 66 }
				VoHon_Property[109] = { 69, 10, 50, 40, 40, 81, 12, 58, 47, 47, 92, 14, 66, 53, 53, 104, 15, 75, 60, 60, 115, 17, 83, 66, 66 }
				VoHon_Property[110] = { 71, 11, 51, 41, 41, 82, 12, 59, 48, 48, 94, 14, 68, 54, 54, 105, 16, 76, 61, 61, 117, 18, 84, 68, 68 }
				VoHon_Property[111] = { 71, 11, 51, 41, 41, 83, 12, 59, 48, 48, 95, 14, 68, 54, 54, 106, 16, 76, 61, 61, 118, 18, 84, 68, 68 }
				VoHon_Property[112] = { 72, 11, 51, 41, 41, 84, 12, 60, 48, 48, 95, 14, 69, 54, 54, 107, 16, 78, 61, 61, 119, 18, 86, 68, 68 }
				VoHon_Property[113] = { 72, 11, 51, 42, 42, 84, 12, 60, 48, 48, 96, 14, 69, 56, 56, 108, 16, 78, 63, 63, 120, 18, 86, 69, 69 }
				VoHon_Property[114] = { 72, 11, 53, 42, 42, 84, 12, 61, 48, 48, 96, 14, 70, 56, 56, 108, 16, 78, 63, 63, 120, 18, 87, 69, 69 }
				VoHon_Property[115] = { 74, 11, 53, 42, 42, 86, 13, 61, 50, 50, 98, 15, 70, 57, 57, 111, 17, 78, 64, 64, 123, 18, 87, 71, 71 }
				VoHon_Property[116] = { 74, 11, 54, 42, 42, 87, 13, 63, 50, 50, 99, 15, 71, 57, 57, 111, 17, 80, 64, 64, 123, 18, 89, 71, 71 }
				VoHon_Property[117] = { 75, 11, 54, 42, 42, 87, 13, 63, 50, 50, 99, 15, 71, 57, 57, 112, 17, 80, 64, 64, 124, 18, 89, 71, 71 }
				VoHon_Property[118] = { 75, 11, 54, 44, 44, 87, 13, 63, 51, 51, 100, 15, 72, 58, 58, 112, 17, 81, 65, 65, 125, 18, 90, 72, 72 }
				VoHon_Property[119] = { 75, 11, 54, 44, 44, 88, 13, 63, 51, 51, 101, 15, 72, 58, 58, 113, 17, 81, 65, 65, 126, 18, 90, 72, 72 }
				VoHon_Property[120] = { 77, 12, 55, 45, 45, 90, 14, 64, 52, 52, 102, 15, 74, 59, 59, 115, 18, 83, 66, 66, 128, 19, 92, 74, 74 }
			
			local VoHon_Level = tonumber(strsub(Item118_Author,1,3));
			local VoHon_Base = tonumber(strsub(Item118_Author,9,9)) - 5;
			local VoHon_rate = (tonumber(strsub(Item118_Author,9,11)) - 400)/1000;
		
			local pExtra = floor(VoHon_Level*VoHon_rate)
			
			local VoHon_Magic = tonumber(strsub(Item118_Author,42,42));
			if Item118 == 10308001 or Item118 == 10308003 then
				x045000_g_CuongLuc = x045000_g_CuongLuc + VoHon_Property[VoHon_Level][VoHon_Base * 5 + 1] + pExtra;
				x045000_g_NoiLuc = x045000_g_NoiLuc + VoHon_Property[VoHon_Level][VoHon_Base * 5 + 2] + pExtra;
			end
			if Item118 == 10308002 or Item118 == 10308004 then
				x045000_g_CuongLuc = x045000_g_CuongLuc + VoHon_Property[VoHon_Level][VoHon_Base * 5 + 2] + pExtra;
				x045000_g_NoiLuc = x045000_g_NoiLuc + VoHon_Property[VoHon_Level][VoHon_Base * 5 + 1] + pExtra;
			end 		
			x045000_g_TheLuc = x045000_g_TheLuc + VoHon_Property[VoHon_Level][VoHon_Base * 5 + 3] + pExtra;
			x045000_g_TriLuc = x045000_g_TriLuc + VoHon_Property[VoHon_Level][VoHon_Base * 5 + 4] + pExtra;
			x045000_g_ThanPhap = x045000_g_ThanPhap + VoHon_Property[VoHon_Level][VoHon_Base * 5 + 5] + pExtra;
			
			if strsub(Item118_Author,14,34) ~= "---------------------" then
				local VoHon_OptionAttr = {}
					VoHon_OptionAttr[1] = {18, 21, 24, 27, 30}
					VoHon_OptionAttr[2] = {25, 29, 33, 37, 41}
					VoHon_OptionAttr[3] = {38, 44, 50, 57, 63}
					VoHon_OptionAttr[4] = {56, 65, 74, 84, 93}
					VoHon_OptionAttr[5] = {79, 92, 105, 118, 131}
					VoHon_OptionAttr[6] = {104, 122, 139, 157, 174}
					VoHon_OptionAttr[7] = {134, 156, 178, 201, 223}
					VoHon_OptionAttr[8] = {166, 194, 222, 249, 277}
					VoHon_OptionAttr[9] = {202, 235, 269, 302, 336}
					VoHon_OptionAttr[10] = {240, 280, 320, 360, 400}
					VoHon_OptionAttr[11] = {18, 21, 24, 27, 30}
					VoHon_OptionAttr[12] = {25, 29, 33, 37, 41}
					VoHon_OptionAttr[13] = {38, 44, 50, 57, 63}
					VoHon_OptionAttr[14] = {56, 65, 74, 84, 93}
					VoHon_OptionAttr[15] = {79, 92, 105, 118, 131}
					VoHon_OptionAttr[16] = {104, 122, 139, 157, 174}
					VoHon_OptionAttr[17] = {134, 156, 178, 201, 223}
					VoHon_OptionAttr[18] = {166, 194, 222, 249, 277}
					VoHon_OptionAttr[19] = {202, 235, 269, 302, 336}
					VoHon_OptionAttr[20] = {240, 280, 320, 360, 400}
					VoHon_OptionAttr[21] = {18, 21, 24, 27, 30}
					VoHon_OptionAttr[22] = {25, 29, 33, 37, 41}
					VoHon_OptionAttr[23] = {38, 44, 50, 57, 63}
					VoHon_OptionAttr[24] = {56, 65, 74, 84, 93}
					VoHon_OptionAttr[25] = {79, 92, 105, 118, 131}
					VoHon_OptionAttr[26] = {104, 122, 139, 157, 174}
					VoHon_OptionAttr[27] = {134, 156, 178, 201, 223}
					VoHon_OptionAttr[28] = {166, 194, 222, 249, 277}
					VoHon_OptionAttr[29] = {202, 235, 269, 302, 336}
					VoHon_OptionAttr[30] = {240, 280, 320, 360, 400}
					VoHon_OptionAttr[31] = {18, 21, 24, 27, 30}
					VoHon_OptionAttr[32] = {25, 29, 33, 37, 41}
					VoHon_OptionAttr[33] = {38, 44, 50, 57, 63}
					VoHon_OptionAttr[34] = {56, 65, 74, 84, 93}
					VoHon_OptionAttr[35] = {79, 92, 105, 118, 131}
					VoHon_OptionAttr[36] = {104, 122, 139, 157, 174}
					VoHon_OptionAttr[37] = {134, 156, 178, 201, 223}
					VoHon_OptionAttr[38] = {166, 194, 222, 249, 277}
					VoHon_OptionAttr[39] = {202, 235, 269, 302, 336}
					VoHon_OptionAttr[40] = {240, 280, 320, 360, 400}
					VoHon_OptionAttr[41] = {5, 6, 6, 7, 8}
					VoHon_OptionAttr[42] = {7, 8, 9, 10, 11}
					VoHon_OptionAttr[43] = {10, 11, 13, 14, 16}
					VoHon_OptionAttr[44] = {14, 17, 19, 22, 24}
					VoHon_OptionAttr[45] = {20, 23, 26, 30, 33}
					VoHon_OptionAttr[46] = {26, 31, 35, 40, 44}
					VoHon_OptionAttr[47] = {34, 39, 45, 50, 56}
					VoHon_OptionAttr[48] = {42, 49, 56, 63, 70}
					VoHon_OptionAttr[49] = {50, 59, 67, 76, 84}
					VoHon_OptionAttr[50] = {60, 70, 80, 90, 100}
					VoHon_OptionAttr[51] = {5, 6, 6, 7, 8}
					VoHon_OptionAttr[52] = {7, 8, 9, 10, 11}
					VoHon_OptionAttr[53] = {10, 11, 13, 14, 16}
					VoHon_OptionAttr[54] = {14, 17, 19, 22, 24}
					VoHon_OptionAttr[55] = {20, 23, 26, 30, 33}
					VoHon_OptionAttr[56] = {26, 31, 35, 40, 44}
					VoHon_OptionAttr[57] = {34, 39, 45, 50, 56}
					VoHon_OptionAttr[58] = {42, 49, 56, 63, 70}
					VoHon_OptionAttr[59] = {50, 59, 67, 76, 84}
					VoHon_OptionAttr[60] = {60, 70, 80, 90, 100}
					VoHon_OptionAttr[61] = {5, 6, 6, 7, 8}
					VoHon_OptionAttr[62] = {7, 8, 9, 10, 11}
					VoHon_OptionAttr[63] = {10, 11, 13, 14, 16}
					VoHon_OptionAttr[64] = {14, 17, 19, 22, 24}
					VoHon_OptionAttr[65] = {20, 23, 26, 30, 33}
					VoHon_OptionAttr[66] = {26, 31, 35, 40, 44}
					VoHon_OptionAttr[67] = {34, 39, 45, 50, 56}
					VoHon_OptionAttr[68] = {42, 49, 56, 63, 70}
					VoHon_OptionAttr[69] = {50, 59, 67, 76, 84}
					VoHon_OptionAttr[70] = {60, 70, 80, 90, 100}
					VoHon_OptionAttr[71] = {5, 6, 6, 7, 8}
					VoHon_OptionAttr[72] = {7, 8, 9, 10, 11}
					VoHon_OptionAttr[73] = {10, 11, 13, 14, 16}
					VoHon_OptionAttr[74] = {14, 17, 19, 22, 24}
					VoHon_OptionAttr[75] = {20, 23, 26, 30, 33}
					VoHon_OptionAttr[76] = {26, 31, 35, 40, 44}
					VoHon_OptionAttr[77] = {34, 39, 45, 50, 56}
					VoHon_OptionAttr[78] = {42, 49, 56, 63, 70}
					VoHon_OptionAttr[79] = {50, 59, 67, 76, 84}
					VoHon_OptionAttr[80] = {60, 70, 80, 90, 100}
					VoHon_OptionAttr[81] = {5, 6, 6, 7, 8}
					VoHon_OptionAttr[82] = {7, 8, 9, 10, 11}
					VoHon_OptionAttr[83] = {10, 11, 13, 14, 16}
					VoHon_OptionAttr[84] = {14, 17, 19, 22, 24}
					VoHon_OptionAttr[85] = {20, 23, 26, 30, 33}
					VoHon_OptionAttr[86] = {26, 31, 35, 40, 44}
					VoHon_OptionAttr[87] = {34, 39, 45, 50, 56}
					VoHon_OptionAttr[88] = {42, 49, 56, 63, 70}
					VoHon_OptionAttr[89] = {50, 59, 67, 76, 84}
					VoHon_OptionAttr[90] = {60, 70, 80, 90, 100}
					VoHon_OptionAttr[91] = {5, 6, 6, 7, 8}
					VoHon_OptionAttr[92] = {7, 8, 9, 10, 11}
					VoHon_OptionAttr[93] = {10, 11, 13, 14, 16}
					VoHon_OptionAttr[94] = {14, 17, 19, 22, 24}
					VoHon_OptionAttr[95] = {20, 23, 26, 30, 33}
					VoHon_OptionAttr[96] = {26, 31, 35, 40, 44}
					VoHon_OptionAttr[97] = {34, 39, 45, 50, 56}
					VoHon_OptionAttr[98] = {42, 49, 56, 63, 70}
					VoHon_OptionAttr[99] = {50, 59, 67, 76, 84}
					VoHon_OptionAttr[100] = {60, 70, 80, 90, 100}
					VoHon_OptionAttr[101] = {5, 6, 6, 7, 8}
					VoHon_OptionAttr[102] = {7, 8, 9, 10, 11}
					VoHon_OptionAttr[103] = {10, 11, 13, 14, 16}
					VoHon_OptionAttr[104] = {14, 17, 19, 22, 24}
					VoHon_OptionAttr[105] = {20, 23, 26, 30, 33}
					VoHon_OptionAttr[106] = {26, 31, 35, 40, 44}
					VoHon_OptionAttr[107] = {34, 39, 45, 50, 56}
					VoHon_OptionAttr[108] = {42, 49, 56, 63, 70}
					VoHon_OptionAttr[109] = {50, 59, 67, 76, 84}
					VoHon_OptionAttr[110] = {60, 70, 80, 90, 100}
					VoHon_OptionAttr[111] = {5, 6, 6, 7, 8}
					VoHon_OptionAttr[112] = {7, 8, 9, 10, 11}
					VoHon_OptionAttr[113] = {10, 11, 13, 14, 16}
					VoHon_OptionAttr[114] = {14, 17, 19, 22, 24}
					VoHon_OptionAttr[115] = {20, 23, 26, 30, 33}
					VoHon_OptionAttr[116] = {26, 31, 35, 40, 44}
					VoHon_OptionAttr[117] = {34, 39, 45, 50, 56}
					VoHon_OptionAttr[118] = {42, 49, 56, 63, 70}
					VoHon_OptionAttr[119] = {50, 59, 67, 76, 84}
					VoHon_OptionAttr[120] = {60, 70, 80, 90, 100}
					VoHon_OptionAttr[121] = {1, 1, 2, 2, 2}
					VoHon_OptionAttr[122] = {2, 2, 2, 3, 3}
					VoHon_OptionAttr[123] = {2, 3, 3, 4, 4}
					VoHon_OptionAttr[124] = {3, 4, 4, 5, 5}
					VoHon_OptionAttr[125] = {4, 5, 6, 6, 7}
					VoHon_OptionAttr[126] = {5, 6, 7, 8, 9}
					VoHon_OptionAttr[127] = {7, 8, 10, 11, 12}
					VoHon_OptionAttr[128] = {8, 10, 11, 13, 14}
					VoHon_OptionAttr[129] = {10, 12, 14, 15, 17}
					VoHon_OptionAttr[130] = {12, 14, 16, 18, 20}
					VoHon_OptionAttr[131] = {1, 1, 2, 2, 2}
					VoHon_OptionAttr[132] = {2, 2, 2, 3, 3}
					VoHon_OptionAttr[133] = {2, 3, 3, 4, 4}
					VoHon_OptionAttr[134] = {3, 4, 4, 5, 5}
					VoHon_OptionAttr[135] = {4, 5, 6, 6, 7}
					VoHon_OptionAttr[136] = {5, 6, 7, 8, 9}
					VoHon_OptionAttr[137] = {7, 8, 10, 11, 12}
					VoHon_OptionAttr[138] = {8, 10, 11, 13, 14}
					VoHon_OptionAttr[139] = {10, 12, 14, 15, 17}
					VoHon_OptionAttr[140] = {12, 14, 16, 18, 20}
					VoHon_OptionAttr[141] = {1, 1, 2, 2, 2}
					VoHon_OptionAttr[142] = {2, 2, 2, 3, 3}
					VoHon_OptionAttr[143] = {2, 3, 3, 4, 4}
					VoHon_OptionAttr[144] = {3, 4, 4, 5, 5}
					VoHon_OptionAttr[145] = {4, 5, 6, 6, 7}
					VoHon_OptionAttr[146] = {5, 6, 7, 8, 9}
					VoHon_OptionAttr[147] = {7, 8, 10, 11, 12}
					VoHon_OptionAttr[148] = {8, 10, 11, 13, 14}
					VoHon_OptionAttr[149] = {10, 12, 14, 15, 17}
					VoHon_OptionAttr[150] = {12, 14, 16, 18, 20}
					VoHon_OptionAttr[151] = {1, 1, 2, 2, 2}
					VoHon_OptionAttr[152] = {2, 2, 2, 3, 3}
					VoHon_OptionAttr[153] = {2, 3, 3, 4, 4}
					VoHon_OptionAttr[154] = {3, 4, 4, 5, 5}
					VoHon_OptionAttr[155] = {4, 5, 6, 6, 7}
					VoHon_OptionAttr[156] = {5, 6, 7, 8, 9}
					VoHon_OptionAttr[157] = {7, 8, 10, 11, 12}
					VoHon_OptionAttr[158] = {8, 10, 11, 13, 14}
					VoHon_OptionAttr[159] = {10, 12, 14, 15, 17}
					VoHon_OptionAttr[160] = {12, 14, 16, 18, 20}
				
				local VoHon_OpP1 = {14,17,20,23,26,29,32}
				local VoHon_OpP2 = {16,19,22,25,28,31,34}
				
				for i = 1, 7 do
					local VoHon_Option = strsub(Item118_Author,VoHon_OpP1[i],VoHon_OpP2[i]);
					if VoHon_Option ~= "---" then
						VoHon_Option = tonumber(VoHon_Option);
						if VoHon_Option >= 1 and VoHon_Option <= 10 then
							x045000_g_BangCong = x045000_g_BangCong + VoHon_OptionAttr[VoHon_Option][VoHon_Base + 1]
						end
						if VoHon_Option >= 11 and VoHon_Option <= 20 then
							x045000_g_HoaCong = x045000_g_HoaCong + VoHon_OptionAttr[VoHon_Option][VoHon_Base + 1]
						end
						if VoHon_Option >= 21 and VoHon_Option <= 30 then
							x045000_g_HuyenCong = x045000_g_HuyenCong + VoHon_OptionAttr[VoHon_Option][VoHon_Base + 1]
						end
						if VoHon_Option >= 31 and VoHon_Option <= 40 then
							x045000_g_DocCong = x045000_g_DocCong + VoHon_OptionAttr[VoHon_Option][VoHon_Base + 1]
						end
						
						if VoHon_Option >= 41 and VoHon_Option <= 50 then
							x045000_g_KhangBang = x045000_g_KhangBang + VoHon_OptionAttr[VoHon_Option][VoHon_Base + 1]
						end
						if VoHon_Option >= 51 and VoHon_Option <= 60 then
							x045000_g_KhangHoa = x045000_g_KhangHoa + VoHon_OptionAttr[VoHon_Option][VoHon_Base + 1]
						end
						if VoHon_Option >= 61 and VoHon_Option <= 70 then
							x045000_g_KhangHuyen = x045000_g_KhangHuyen + VoHon_OptionAttr[VoHon_Option][VoHon_Base + 1]
						end
						if VoHon_Option >= 71 and VoHon_Option <= 80 then
							x045000_g_KhangDoc = x045000_g_KhangDoc + VoHon_OptionAttr[VoHon_Option][VoHon_Base + 1]
						end
						
						if VoHon_Option >= 81 and VoHon_Option <= 90 then
							x045000_g_GKBang = x045000_g_GKBang + VoHon_OptionAttr[VoHon_Option][VoHon_Base + 1]
						end
						if VoHon_Option >= 91 and VoHon_Option <= 100 then
							x045000_g_GKHoa = x045000_g_GKHoa + VoHon_OptionAttr[VoHon_Option][VoHon_Base + 1]
						end
						if VoHon_Option >= 101 and VoHon_Option <= 110 then
							x045000_g_GKHuyen = x045000_g_GKHuyen + VoHon_OptionAttr[VoHon_Option][VoHon_Base + 1]
						end
						if VoHon_Option >= 111 and VoHon_Option <= 120 then
							x045000_g_GKDoc = x045000_g_GKDoc + VoHon_OptionAttr[VoHon_Option][VoHon_Base + 1]
						end
						
						if VoHon_Option >= 121 and VoHon_Option <= 130 then
							x045000_g_GKABang = x045000_g_GKABang + VoHon_OptionAttr[VoHon_Option][VoHon_Base + 1]
						end
						if VoHon_Option >= 131 and VoHon_Option <= 140 then
							x045000_g_GKAHoa = x045000_g_GKAHoa + VoHon_OptionAttr[VoHon_Option][VoHon_Base + 1]
						end
						if VoHon_Option >= 141 and VoHon_Option <= 150 then
							x045000_g_GKAHuyen = x045000_g_GKAHuyen + VoHon_OptionAttr[VoHon_Option][VoHon_Base + 1]
						end
						if VoHon_Option >= 151 and VoHon_Option <= 160 then
							x045000_g_GKADoc = x045000_g_GKADoc + VoHon_OptionAttr[VoHon_Option][VoHon_Base + 1]
						end
					end
				end
			end
			
			if strsub(Item118_Author,35,41) ~= "-------" then
				local VoHon_Skill1 = strsub(Item118_Author,35,36);
				if VoHon_Skill1 ~= "--" then
					VoHon_Skill1 = tonumber(VoHon_Skill1) + 1360;
					if HaveSkill(sceneId,selfId,VoHon_Skill1) == -1 then
						AddSkill(sceneId,selfId,VoHon_Skill1)
					end
				else
					for i = 1361, 1384 do
						if HaveSkill(sceneId,selfId,i) == 1 then
							DelSkill(sceneId,selfId,i)
						end
					end
				end
				
				local VoHon_Skill2 = strsub(Item118_Author,37,39);
				if VoHon_Skill2 ~= "---" then
					VoHon_Skill2 = tonumber(VoHon_Skill2) + 1384;
					if HaveSkill(sceneId,selfId,VoHon_Skill2) == -1 then
						AddSkill(sceneId,selfId,VoHon_Skill2)
					end
				else
					for i = 1385, 1516 do
						if HaveSkill(sceneId,selfId,i) == 1 then
							DelSkill(sceneId,selfId,i)
						end
					end
				end
				
				local VoHon_Skill3 = strsub(Item118_Author,40,41);
				if VoHon_Skill3 ~= "--" then
					VoHon_Skill3 = tonumber(VoHon_Skill3) + 1516;
					if HaveSkill(sceneId,selfId,VoHon_Skill3) == -1 then
						AddSkill(sceneId,selfId,VoHon_Skill3)
					end
				else
					for i = 1517, 1600 do
						if HaveSkill(sceneId,selfId,i) == 1 then
							DelSkill(sceneId,selfId,i)
						end
					end
				end
			else
				for i = 1361, 1600 do
					if HaveSkill(sceneId,selfId,i) == 1 then
						DelSkill(sceneId,selfId,i)
					end
				end
			end
		else
			Item118_Author = "NoWuhun";
			SetMissionData(sceneId, selfId,359,0)
			SetMissionData(sceneId, selfId,419,0)
			for i = 1361, 1606 do
				if HaveSkill(sceneId,selfId,i) == 1 then
					DelSkill(sceneId,selfId,i)
				end
			end
			for i = 9900,9907 do
				LuaFnCancelSpecificImpact(sceneId, selfId, i)
			end
			for i = 9918,9927 do
				LuaFnCancelSpecificImpact(sceneId, selfId, i)
			end
		end
	else 	-- end vo hon OLD
	-- vo hon new
		if Item118 >= 10308020 and Item118 <= 10308080 then
			x045000_ModelWuHun(sceneId, selfId,Item118)
			local NewWhAttr = x045000_GetAttrSkillWuhunPlus(sceneId, selfId)
			local WhCuongLuc,WhNoiLuc,WhTheLuc,WhTriLuc,WhThanPhap,WhBangCong,WhHoaCong,WhHuyenCong,WhDocCong,WhKhangBang,WhKhangHoa,WhKhangHuyen,WhKhangDoc,WhGiamKhangBang,WhGiamKhangHoa,WhGiamKhangHuyen,WhGiamKhangDoc,WhSkill1,WhSkill2,WhSkill3 = CallScriptFunction(352005,"GetVoHonAttr",sceneId,selfId)
			local nWG = GetMissionData(sceneId,selfId,WUHUN_MODELACTIVE)
			if tonumber(nWG) ~= 0 then
				local WGActivate = {353,354,355,356,357,358}
				local WG = GetMissionData(sceneId, selfId, WGActivate[tonumber(nWG)])
				local _,_,_,attr1,attr2,attr3,_ = CallScriptFunction((359996),"GetItemWGInfo",sceneId,selfId,WG)
				local AtWg = {attr1,attr1,attr1,attr1,attr2,attr3}
				SetMissionData(sceneId,selfId,419,AtWg[nWG])
			end
			local WgBangCong,WgHoaCong,WgHuyenCong,WgDocCong,WgTheLuc,WgThanPhap = CallScriptFunction(359994,"GetWgDataProperty",sceneId,selfId)
			x045000_g_BangCong = x045000_g_BangCong + WhBangCong + WgBangCong
			x045000_g_HoaCong = x045000_g_HoaCong + WhHoaCong + WgHoaCong
			x045000_g_HuyenCong = x045000_g_HuyenCong + WhHuyenCong + WgHuyenCong
			x045000_g_DocCong = x045000_g_DocCong + WhDocCong + WgDocCong
			x045000_g_KhangBang = x045000_g_KhangBang + WhKhangBang
			x045000_g_KhangHoa = x045000_g_KhangHoa + WhKhangHoa
			x045000_g_KhangHuyen = x045000_g_KhangHuyen + WhKhangHuyen
			x045000_g_KhangDoc = x045000_g_KhangDoc + WhKhangDoc
			x045000_g_GKBang = x045000_g_GKBang + WhGiamKhangBang
			x045000_g_GKHoa = x045000_g_GKHoa + WhGiamKhangHoa
			x045000_g_GKHuyen = x045000_g_GKHuyen + WhGiamKhangHuyen
			x045000_g_GKDoc = x045000_g_GKDoc + WhGiamKhangDoc
			x045000_g_CuongLuc = x045000_g_CuongLuc + WhCuongLuc + NewWhAttr
			x045000_g_NoiLuc = x045000_g_NoiLuc + WhNoiLuc + NewWhAttr
			x045000_g_TheLuc = x045000_g_TheLuc + WhTheLuc + WgTheLuc
			x045000_g_TriLuc = x045000_g_TriLuc + WhTriLuc
			x045000_g_ThanPhap = x045000_g_ThanPhap + WhThanPhap + WgThanPhap
			if WhSkill1 ~= 0 then
				if HaveSkill(sceneId,selfId,WhSkill1) == -1 then
					AddSkill(sceneId,selfId,WhSkill1)
				end
				if HaveSkill(sceneId,selfId,WhSkill2) == -1 then
					AddSkill(sceneId,selfId,WhSkill2)
				end
				if HaveSkill(sceneId,selfId,WhSkill3) == -1 then
					AddSkill(sceneId,selfId,WhSkill3)
				end
			end
		else
			SetMissionData(sceneId, selfId,359,0)
			SetMissionData(sceneId, selfId,419,0)
			for i = 1361, 1606 do
				if HaveSkill(sceneId,selfId,i) == 1 then
					DelSkill(sceneId,selfId,i)
				end
			end
			for i = 9900,9907 do
				LuaFnCancelSpecificImpact(sceneId, selfId, i)
			end
			for i = 9918,9927 do
				LuaFnCancelSpecificImpact(sceneId, selfId, i)
			end
		end
	end
	local _,nTvAttr,_,_,_ = CallScriptFunction(350210,"GetTuocViData",sceneId,selfId)
	local nStrXL,nSprXL,nConXL,nIntXL,nDexXL,nStr2,nSpr2,nStr3,nSpr3,nHitXL,nMissXL,nXx,nYy,nZz,nWw = CallScriptFunction(359981,"GetAttrTuLuyen",sceneId,selfId)
	x045000_g_CuongLuc = x045000_g_CuongLuc + nStrXL + nTvAttr
	x045000_g_NoiLuc = x045000_g_NoiLuc + nSprXL + nTvAttr
	x045000_g_TheLuc = x045000_g_TheLuc + nConXL + nTvAttr
	x045000_g_TriLuc = x045000_g_TriLuc + nIntXL + nTvAttr
	x045000_g_ThanPhap = x045000_g_ThanPhap + nDexXL + nTvAttr
	-- Long Van
	-- local nHPLW,nHP_PeserentLW,nIceAttr,nFireAttr,nLightAttr,nPosionAttr,nIceSubDecL,nFireSubDecL,nLightSubDecL,nPosionSubDecL,nStr,nSpr,nCon,nInt,nDex,nHitLW,n2Attark,nAttack_p,nAttack_m,nDefence_p,nDefence_m,nMissLW,nYuliu,nAll,nLwMp = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	local nHPLW,nHP_PeserentLW,nIceAttr,nFireAttr,nLightAttr,nPosionAttr,nIceSubDecL,nFireSubDecL,nLightSubDecL,nPosionSubDecL,nStr,nSpr,nCon,nInt,nDex,nHitLW,n2Attark,nAttack_p,nAttack_m,nDefence_p,nDefence_m,nMissLW,nYuliu,nAll,nLwMp = CallScriptFunction(892003,"GetLWPropertys",sceneId,selfId)
	-- Lenh Bai
	local LPHP,LPSTR,LPSPR,LPCON,LPINT,LPDEX,LPICE,LPFIRE,LPXUAN,LPPOSIDON,LPICE2,LPFIRE2,LPXUAN2,LPPOSIDON2,LPICE3,LPFIRE3,LPXUAN3,LPPOSIDON3,LPSTR2,LPSPR2,LPSTR3,LPSPR3,LPHIT,LPMISS,LPCRIT,LPDCRIT,LPSTRPLUS,LPSPRPLUS,LPMP,LPALL = CallScriptFunction(880010,"GetLenhBaiAttr",sceneId,selfId)
	local Dwstr,Dwspr,Dwcon,Dwint,Dwdex,Dwcold,Dwfire,Dwlight,Dwpoison,Dwcold2,Dwfire2,Dwlight2,Dwpoison2,Dwcold3,Dwfire3,Dwlight3,Dwpoison3 = x045000_GetAttrDieuVan(sceneId, selfId)
	x045000_BuffSuperWeapon(sceneId, selfId)
	local AttrWeaponnew = x045000_SuperWeaponBuffAttrPlus(sceneId, selfId)
	local CongWh = x045000_BuffAttrWeaponInSkillWuhun1(sceneId, selfId)
	local ThuWh = x045000_BuffAttrWeaponInSkillWuhun2(sceneId, selfId)

	x045000_g_HP = x045000_g_HP + nHPLW + LPHP 
	x045000_g_HPMAX = x045000_g_HPMAX + nHP_PeserentLW
	x045000_g_BangCong = x045000_g_BangCong + nIceAttr + LPICE + Dwcold
	x045000_g_HoaCong = x045000_g_HoaCong + nFireAttr + LPFIRE + Dwfire
	x045000_g_HuyenCong = x045000_g_HuyenCong + nLightAttr + LPXUAN + Dwlight
	x045000_g_DocCong = x045000_g_DocCong + nPosionAttr + LPPOSIDON + Dwpoison
	x045000_g_KhangBang = x045000_g_KhangBang + LPICE2 + Dwcold2
	x045000_g_KhangHoa = x045000_g_KhangHoa + LPFIRE2 + Dwfire2
	x045000_g_KhangHuyen = x045000_g_KhangHuyen + LPXUAN2 + Dwlight2
	x045000_g_KhangDoc = x045000_g_KhangDoc + LPPOSIDON2 + Dwpoison2
	x045000_g_GKBang = x045000_g_GKBang + nIceSubDecL + LPICE3 + Dwcold3
	x045000_g_GKHoa = x045000_g_GKHoa + nFireSubDecL + LPFIRE3 + Dwfire3
	x045000_g_GKHuyen = x045000_g_GKHuyen + nLightSubDecL + LPXUAN3 + Dwlight3
	x045000_g_GKDoc = x045000_g_GKDoc + nPosionSubDecL + LPPOSIDON3 + Dwpoison3
	x045000_g_CuongLuc = x045000_g_CuongLuc + nStr + nAll + LPSTR + LPALL + Dwstr
	x045000_g_NoiLuc = x045000_g_NoiLuc + nSpr + nAll + LPSPR + LPALL + Dwspr
	x045000_g_TheLuc = x045000_g_TheLuc + nCon + nAll + LPCON + LPALL + Dwcon
	x045000_g_TriLuc = x045000_g_TriLuc + nInt + nAll + LPINT + LPALL + Dwint
	x045000_g_ThanPhap = x045000_g_ThanPhap + nDex + nAll + LPDEX + LPALL + Dwdex
	x045000_g_ChinhXac = x045000_g_ChinhXac + nHitLW + LPHIT
	x045000_g_HoiCong = x045000_g_HoiCong + n2Attark + LPCRIT
	x045000_g_NgoaiCong = x045000_g_NgoaiCong + nAttack_p + LPSPR2 + AttrWeaponnew + CongWh
	x045000_g_NoiCong = x045000_g_NoiCong + nAttack_m + LPSTR2 + AttrWeaponnew + CongWh
	x045000_g_NgoaiThu = x045000_g_NgoaiThu + nDefence_p + LPSPR3 + ThuWh
	x045000_g_NoiThu = x045000_g_NoiThu + nDefence_m + LPSTR3 + ThuWh
	x045000_g_NeTranh = x045000_g_NeTranh + nMissLW + LPMISS
	x045000_g_HoiThu = x045000_g_HoiThu + nYuliu + LPDCRIT
	x045000_g_MP = x045000_g_MP + nLwMp + LPMP
	local CuongLucMD = GetMissionData(sceneId,selfId,CHARPOINT_CUONGLUC)
	if x045000_g_CuongLuc ~= CuongLucMD then
		local nCuongLuc = CuongLucMD - x045000_g_CuongLuc;
		local RemainPoint = GetPlayerRemainPoints(sceneId,selfId)
		LuaFnWashSomePoints(sceneId, selfId, 0, nCuongLuc)
		SetPlayerRemainPoints(sceneId,selfId,RemainPoint)
		SetMissionData(sceneId,selfId,CHARPOINT_CUONGLUC,x045000_g_CuongLuc)
	end
	local NoiLucMD = GetMissionData(sceneId,selfId,CHARPOINT_NOILUC)
	if x045000_g_NoiLuc ~= NoiLucMD then
		local nNoiLuc = NoiLucMD - x045000_g_NoiLuc;
		local RemainPoint = GetPlayerRemainPoints(sceneId,selfId)
		LuaFnWashSomePoints(sceneId, selfId, 1, nNoiLuc)
		SetPlayerRemainPoints(sceneId,selfId,RemainPoint)
		SetMissionData(sceneId,selfId,CHARPOINT_NOILUC,x045000_g_NoiLuc)
	end
	local TheLucMD = GetMissionData(sceneId,selfId,CHARPOINT_THELUC)
	if x045000_g_TheLuc ~= TheLucMD then
		local nTheLuc = TheLucMD - x045000_g_TheLuc;
		local RemainPoint = GetPlayerRemainPoints(sceneId,selfId)
		LuaFnWashSomePoints(sceneId, selfId, 2, nTheLuc)
		SetPlayerRemainPoints(sceneId,selfId,RemainPoint)
		SetMissionData(sceneId,selfId,CHARPOINT_THELUC,x045000_g_TheLuc)
	end
	local TriLucMD = GetMissionData(sceneId,selfId,CHARPOINT_TRILUC)
	if x045000_g_TriLuc ~= TriLucMD then
		local nTriLuc = TriLucMD - x045000_g_TriLuc;
		local RemainPoint = GetPlayerRemainPoints(sceneId,selfId)
		LuaFnWashSomePoints(sceneId, selfId, 3, nTriLuc)
		SetPlayerRemainPoints(sceneId,selfId,RemainPoint)
		SetMissionData(sceneId,selfId,CHARPOINT_TRILUC,x045000_g_TriLuc)
	end
	local ThanPhapMD = GetMissionData(sceneId,selfId,CHARPOINT_THANPHAP)
	if x045000_g_ThanPhap ~= ThanPhapMD then
		local nThanPhap = ThanPhapMD - x045000_g_ThanPhap;
		local RemainPoint = GetPlayerRemainPoints(sceneId,selfId)
		LuaFnWashSomePoints(sceneId, selfId, 4, nThanPhap)
		SetPlayerRemainPoints(sceneId,selfId,RemainPoint)
		SetMissionData(sceneId,selfId,CHARPOINT_THANPHAP,x045000_g_ThanPhap)
	end
	--Load Point With t_Impact
	if x045000_g_BangCong ~= 0 then
		local ImpactX = mod(x045000_g_BangCong,100) + 21000;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactX) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactX, 0)
		end
		if x045000_g_BangCong >= 100 then
			local ImpactY = floor(x045000_g_BangCong/100) + 21100;
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactY) == 0 then
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactY, 0)
			end
		else
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 21100, 0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 21000, 0)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 21100, 0)
	end
	if x045000_g_HoaCong ~= 0 then
		local ImpactX = mod(x045000_g_HoaCong,100) + 21300;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactX) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactX, 0)
		end
		if x045000_g_HoaCong >= 100 then
			local ImpactY = floor(x045000_g_HoaCong/100) + 21400;
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactY) == 0 then
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactY, 0)
			end
		else
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 21400, 0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 21300, 0)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 21400, 0)
	end
	if x045000_g_HuyenCong ~= 0 then
		local ImpactX = mod(x045000_g_HuyenCong,100) + 21600;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactX) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactX, 0)
		end
		if x045000_g_HuyenCong >= 100 then
			local ImpactY = floor(x045000_g_HuyenCong/100) + 21700;
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactY) == 0 then
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactY, 0)
			end
		else
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 21700, 0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 21600, 0)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 21700, 0)
	end
	if x045000_g_DocCong ~= 0 then
		local ImpactX = mod(x045000_g_DocCong,100) + 21900;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactX) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactX, 0)
		end
		if x045000_g_DocCong >= 100 then
			local ImpactY = floor(x045000_g_DocCong/100) + 22000;
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactY) == 0 then
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactY, 0)
			end
		else
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22000, 0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 21900, 0)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22000, 0)
	end
	
	if x045000_g_KhangBang ~= 0 then
		local ImpactX = mod(x045000_g_KhangBang,100) + 22200;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactX) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactX, 0)
		end
		if x045000_g_KhangBang >= 100 then
			local ImpactY = floor(x045000_g_KhangBang/100) + 22300;
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactY) == 0 then
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactY, 0)
			end
		else
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22300, 0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22200, 0)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22300, 0)
	end
	if x045000_g_KhangHoa ~= 0 then
		local ImpactX = mod(x045000_g_KhangHoa,100) + 22350;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactX) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactX, 0)
		end
		if x045000_g_KhangHoa >= 100 then
			local ImpactY = floor(x045000_g_KhangHoa/100) + 22450;
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactY) == 0 then
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactY, 0)
			end
		else
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22450, 0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22350, 0)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22450, 0)
	end
	if x045000_g_KhangHuyen ~= 0 then --00 -> 99
		local ImpactX = mod(x045000_g_KhangHuyen,100) + 22500;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactX) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactX, 0)
		end
		if x045000_g_KhangHuyen >= 100 then --0100 -> 4000
			local ImpactY = floor(x045000_g_KhangHuyen/100) + 22600;
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactY) == 0 then
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactY, 0)
			end
		else
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22600, 0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22500, 0)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22600, 0)
	end
	if x045000_g_KhangDoc ~= 0 then --00 -> 99
		local ImpactX = mod(x045000_g_KhangDoc,100) + 22650;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactX) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactX, 0)
		end
		if x045000_g_KhangDoc >= 100 then --0100 -> 4000
			local ImpactY = floor(x045000_g_KhangDoc/100) + 22750;
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactY) == 0 then
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactY, 0)
			end
		else
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22750, 0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22650, 0)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22750, 0)
	end
	if x045000_g_GKBang ~= 0 then --00 -> 99
		local ImpactX = mod(x045000_g_GKBang,100) + 22800;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactX) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactX, 0)
		end
		if x045000_g_GKBang >= 100 then --0100 -> 4000
			local ImpactY = floor(x045000_g_GKBang/100) + 22900;
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactY) == 0 then
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactY, 0)
			end
		else
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22900, 0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22800, 0)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22900, 0)
	end
	if x045000_g_GKHoa ~= 0 then --00 -> 99
		local ImpactX = mod(x045000_g_GKHoa,100) + 22950;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactX) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactX, 0)
		end
		if x045000_g_GKHoa >= 100 then --0100 -> 4000
			local ImpactY = floor(x045000_g_GKHoa/100) + 23050;
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactY) == 0 then
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactY, 0)
			end
		else
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 23050, 0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 22950, 0)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 23050, 0)
	end
	if x045000_g_GKHuyen ~= 0 then --00 -> 99
		local ImpactX = mod(x045000_g_GKHuyen,100) + 23100;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactX) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactX, 0)
		end
		if x045000_g_GKHuyen >= 100 then --0100 -> 4000
			local ImpactY = floor(x045000_g_GKHuyen/100) + 23200;
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactY) == 0 then
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactY, 0)
			end
		else
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 23200, 0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 23100, 0)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 23200, 0)
	end
	if x045000_g_GKDoc ~= 0 then --00 -> 99
		local ImpactX = mod(x045000_g_GKDoc,100) + 23250;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactX) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactX, 0)
		end
		if x045000_g_GKDoc >= 100 then --0100 -> 4000
			local ImpactY = floor(x045000_g_GKDoc/100) + 23350;
			if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactY) == 0 then
				LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, ImpactY, 0)
			end
		else
			LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 23350, 0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 23250, 0)
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 23350, 0)
	end
	
	--GK Am
	if x045000_g_GKABang + x045000_g_GKAHoa + x045000_g_GKAHuyen + x045000_g_GKADoc ~= 0 then
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, 23392) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,23392,0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,23391,0)
	end
	--GK Am
	
	if x045000_g_HPMAX ~= 0 then
		local ImpactZ = 24100 + x045000_g_GKADoc;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactZ) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,ImpactZ,0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,24100,0)
	end
	if x045000_g_MPMAX ~= 0 then
		local ImpactZ = 24400 + x045000_g_GKADoc;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactZ) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,ImpactZ,0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,24400,0)
	end
	if x045000_g_HoiCong ~= 0 then
		local ImpactZ = 25700 + x045000_g_HoiCong;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactZ) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,ImpactZ,0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,25700,0)
	end
	if x045000_g_HoiThu ~= 0 then
		local ImpactZ = 25850 + x045000_g_HoiThu;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, ImpactZ) == 0 then
			LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,ImpactZ,0)
		end
	else
		LuaFnSendSpecificImpactToUnit(sceneId,selfId,selfId,selfId,25850,0)
	end

	--Load Point With t_Impact + t_Xinfa
	if x045000_g_HP ~= 0 then
		local Impact = mod(x045000_g_HP,300) + 23800;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, Impact) == 0 then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, Impact, 0)
		end
		local Xinfa = floor(x045000_g_HP/300);
		if LuaFnGetXinFaLevel(sceneId, selfId, 101) ~= Xinfa then
			LuaFnSetXinFaLevel(sceneId, selfId, 101, Xinfa)
		end
	else
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, 23800, 0)
		if LuaFnGetXinFaLevel(sceneId, selfId, 101) ~= 0 then
			LuaFnSetXinFaLevel(sceneId, selfId, 101, 0)
		end
	end
	if x045000_g_MP ~= 0 then
		local Impact = mod(x045000_g_MP,200) + 24200;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, Impact) == 0 then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, Impact, 0)
		end
		local Xinfa = floor(x045000_g_MP/200);
		if LuaFnGetXinFaLevel(sceneId, selfId, 102) ~= Xinfa then
			LuaFnSetXinFaLevel(sceneId, selfId, 102, Xinfa)
		end
	else
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, 24200, 0)
		if LuaFnGetXinFaLevel(sceneId, selfId, 102) ~= 0 then
			LuaFnSetXinFaLevel(sceneId, selfId, 102, 0)
		end
	end
	if x045000_g_NgoaiCong ~= 0 then
		local Impact = mod(x045000_g_NgoaiCong,200) + 24500;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, Impact) == 0 then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, Impact, 0)
		end
		local Xinfa = floor(x045000_g_NgoaiCong/200);
		if LuaFnGetXinFaLevel(sceneId, selfId, 103) ~= Xinfa then
			LuaFnSetXinFaLevel(sceneId, selfId, 103, Xinfa)
		end
	else
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, 24500, 0)
		if LuaFnGetXinFaLevel(sceneId, selfId, 103) ~= 0 then
			LuaFnSetXinFaLevel(sceneId, selfId, 103, 0)
		end
	end
	if x045000_g_NoiCong ~= 0 then
		local Impact = mod(x045000_g_NoiCong,200) + 24700;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, Impact) == 0 then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, Impact, 0)
		end
		local Xinfa = floor(x045000_g_NoiCong/200);
		if LuaFnGetXinFaLevel(sceneId, selfId, 104) ~= Xinfa then
			LuaFnSetXinFaLevel(sceneId, selfId, 104, Xinfa)
		end
	else
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, 24700, 0)
		if LuaFnGetXinFaLevel(sceneId, selfId, 104) ~= 0 then
			LuaFnSetXinFaLevel(sceneId, selfId, 104, 0)
		end
	end
	if x045000_g_NgoaiThu ~= 0 then
		local Impact = mod(x045000_g_NgoaiThu,200) + 24900;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, Impact) == 0 then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, Impact, 0)
		end
		local Xinfa = floor(x045000_g_NgoaiThu/200);
		if LuaFnGetXinFaLevel(sceneId, selfId, 105) ~= Xinfa then
			LuaFnSetXinFaLevel(sceneId, selfId, 105, Xinfa)
		end
	else
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, 24900, 0)
		if LuaFnGetXinFaLevel(sceneId, selfId, 105) ~= 0 then
			LuaFnSetXinFaLevel(sceneId, selfId, 105, 0)
		end
	end
	if x045000_g_NoiThu ~= 0 then
		local Impact = mod(x045000_g_NoiThu,200) + 25100;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, Impact) == 0 then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, Impact, 0)
		end
		local Xinfa = floor(x045000_g_NoiThu/200);
		if LuaFnGetXinFaLevel(sceneId, selfId, 106) ~= Xinfa then
			LuaFnSetXinFaLevel(sceneId, selfId, 106, Xinfa)
		end
	else
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, 25100, 0)
		if LuaFnGetXinFaLevel(sceneId, selfId, 106) ~= 0 then
			LuaFnSetXinFaLevel(sceneId, selfId, 106, 0)
		end
	end
	if x045000_g_ChinhXac ~= 0 then
		local Impact = mod(x045000_g_ChinhXac,200) + 25300;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, Impact) == 0 then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, Impact, 0)
		end
		local Xinfa = floor(x045000_g_ChinhXac/200);
		if LuaFnGetXinFaLevel(sceneId, selfId, 107) ~= Xinfa then
			LuaFnSetXinFaLevel(sceneId, selfId, 107, Xinfa)
		end
	else
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, 25300, 0)
		if LuaFnGetXinFaLevel(sceneId, selfId, 107) ~= 0 then
			LuaFnSetXinFaLevel(sceneId, selfId, 107, 0)
		end
	end
	if x045000_g_NeTranh ~= 0 then
		local Impact = mod(x045000_g_NeTranh,200) + 25500;
		if LuaFnHaveImpactOfSpecificDataIndex(sceneId, selfId, Impact) == 0 then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, Impact, 0)
		end
		local Xinfa = floor(x045000_g_NeTranh/200);
		if LuaFnGetXinFaLevel(sceneId, selfId, 108) ~= Xinfa then
			LuaFnSetXinFaLevel(sceneId, selfId, 108, Xinfa)
		end
	else
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, 25500, 0)
		if LuaFnGetXinFaLevel(sceneId, selfId, 108) ~= 0 then
			LuaFnSetXinFaLevel(sceneId, selfId, 108, 0)
		end
	end
	SetMissionData(sceneId,selfId,OLDPOINT_GKABANG,x045000_g_GKABang)
	SetMissionData(sceneId,selfId,OLDPOINT_GKAHOA,x045000_g_GKAHoa)
	SetMissionData(sceneId,selfId,OLDPOINT_GKAHUYEN,x045000_g_GKAHuyen)
	SetMissionData(sceneId,selfId,OLDPOINT_GKADOC,x045000_g_GKADoc)
	local VoHonData = ""
	local _, szAuthor = LuaFnGetItemCreator(sceneId, selfId, 118);
	if szAuthor == nil then
		if WuhunVersion == 1 then
			VoHonData = "0010000050010----------------------------00";
		else
			VoHonData = "106000010000000001001001001001001001001001001000"
		end
	else
		VoHonData = szAuthor
	end
	if LuaFnGetItemTableIndexByIndex(sceneId, selfId,118) ~= 0 then
		BeginUICommand(sceneId)
			UICommand_AddString(sceneId,VoHonData)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId,74130101)
	end
end

WUHUN_MODELACTIVE = 359
x045000_ModelFT ={}
x045000_ModelFT[1] = 9900 -- duoc than dinh
x045000_ModelFT[2] = 9901 -- bang hai thuong long
x045000_ModelFT[3] = 9902 -- phuong vu sa hoan
x045000_ModelFT[4] = 9905 -- huyen lien dao anh
x045000_ModelFT[5] = 9904 -- luu ly kim trang
x045000_ModelFT[6] = 9903 -- linh ky dao ban
x045000_ModelFT[10308001] = 9917 -- lu ly diem
x045000_ModelFT[10308003] = 9917 -- lu ly diem
x045000_ModelFT[10308002] = 9922 -- ngu dao ban
x045000_ModelFT[10308004] = 9922 -- ngu dao ban
x045000_ModelFT[10308020] = 9917 -- lu ly diem
x045000_ModelFT[10308040] = 9917 -- lu ly diem
x045000_ModelFT[10308060] = 9922 -- ngu dao ban
x045000_ModelFT[10308080] = 9922 -- ngu dao ban
function x045000_ModelWuHun(sceneId, selfId,ItemId)
	for i = 9900,9907 do
		 LuaFnCancelSpecificImpact(sceneId, selfId, i)
	end
	for i = 9918,9927 do
		LuaFnCancelSpecificImpact(sceneId, selfId, i)
	end
	local nWG = GetMissionData(sceneId,selfId,WUHUN_MODELACTIVE)
	local nHopThanh = 0
	if WuhunVersion == 1 then
		nHopThanh = CallScriptFunction((45001),"GetWuhunAuthor",sceneId,selfId,118,12,12)
	else
		nHopThanh,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_ = CallScriptFunction((352005),"GetVoHonDataPlus",sceneId,selfId)
	end
	Model = tonumber(nWG)
	xx =0
	if Model == 0 then
		if tonumber(nHopThanh) == 0 then
			nHopThanh = 1
		end
		if tonumber(nHopThanh) >= 5 then
			nHopThanh = 5
		end
		-- TalkToMe(sceneId, selfId,x045000_ModelFT[ItemId]+tonumber(nHopThanh))
		-- TalkToMe(sceneId, selfId,nHopThanh)
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, x045000_ModelFT[ItemId]+tonumber(nHopThanh), 0)
	else
		LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, x045000_ModelFT[Model], 0)
	end
	
end

function x045000_AddFirstPoint(sceneId, selfId)
	SetMissionData(sceneId,selfId,CHARPOINT_CUONGLUC,0)
	SetMissionData(sceneId,selfId,CHARPOINT_NOILUC,0)
	SetMissionData(sceneId,selfId,CHARPOINT_THELUC,0)
	SetMissionData(sceneId,selfId,CHARPOINT_TRILUC,0)
	SetMissionData(sceneId,selfId,CHARPOINT_THANPHAP,0)
	LuaFnWashPoints(sceneId,selfId)
	local RemainPoint = GetPlayerRemainPoints(sceneId, selfId)
	SetPlayerRemainPoints(sceneId, selfId, RemainPoint + 5)
	BeginUICommand(sceneId)
	EndUICommand(sceneId)
	DispatchUICommand(sceneId, selfId, 32001)
	x045000_DoAction(sceneId, selfId, 1, 10003)
end

function x045000_OnImpactFadeOut( sceneId, selfId, impactId )
	if selfId == nil then
		return
	end

	local targetId = LuaFnGetTargetObjID(sceneId, selfId)
	if targetId == nil then
		return
	end

	-- local CheckObj = GetHumanGUID(sceneId, targetId)
	-- if CheckObj < 1010000038 then
		-- return
	-- end
	
	local GKBangA	= GetMissionData(sceneId,selfId,OLDPOINT_GKABANG)
	local GKHoaA	= GetMissionData(sceneId,selfId,OLDPOINT_GKAHOA)
	local GKHuyenA	= GetMissionData(sceneId,selfId,OLDPOINT_GKAHUYEN)
	local GKDocA	= GetMissionData(sceneId,selfId,OLDPOINT_GKADOC)
	
	if GKBangA ~= 0 then
		LuaFnSendSpecificImpactToUnit( sceneId, targetId, targetId, targetId, 23400 + GKBangA, 0)
	end
	
	if GKHoaA ~= 0 then
		LuaFnSendSpecificImpactToUnit( sceneId, targetId, targetId, targetId, 23500 + GKHoaA, 0)
	end
	
	if GKHuyenA ~= 0 then
		LuaFnSendSpecificImpactToUnit( sceneId, targetId, targetId, targetId, 23600 + GKHuyenA, 0)
	end
	
	if GKDocA ~= 0 then
		LuaFnSendSpecificImpactToUnit( sceneId, targetId, targetId, targetId, 23700 + GKDocA, 0)
	end
end

function x045000_EventParamReset(sceneId, selfId)
	if GetMissionData(sceneId, selfId, EVENT_PARAM_RESET) ~= 20200527 then
		SetMissionData(sceneId, selfId, EVENT_PARAM_RESET, 20200527)
		
		SetMissionData(sceneId, selfId, EVENT_PARAM1, 0)
		SetMissionData(sceneId, selfId, EVENT_PARAM2, 0)
		SetMissionData(sceneId, selfId, EVENT_PARAM3, 0)
		SetMissionData(sceneId, selfId, EVENT_PARAM4, 0)
		SetMissionData(sceneId, selfId, EVENT_PARAM5, 0)
		SetMissionData(sceneId, selfId, EVENT_PARAM6, 0)
		SetMissionData(sceneId, selfId, EVENT_PARAM7, 0)
		SetMissionData(sceneId, selfId, EVENT_PARAM8, 0)
		SetMissionData(sceneId, selfId, EVENT_PARAM9, 0)
	end
end
x045000_DWINFO = {
"A01","B01","C01","D01","E01","F01","G01","H01","Y01","J01","K01","L01","M01","N01","O01","P01","Q01",
"A02","B02","C02","D02","E02","F02","G02","H02","Y02","J02","K02","L02","M02","N02","O02","P02","Q02",
"A03","B03","C03","D03","E03","F03","G03","H03","Y03","J03","K03","L03","M03","N03","O03","P03","Q03",
"A04","B04","C04","D04","E04","F04","G04","H04","Y04","J04","K04","L04","M04","N04","O04","P04","Q04",
"A05","B05","C05","D05","E05","F05","G05","H05","Y05","J05","K05","L05","M05","N05","O05","P05","Q05",
"A06","B06","C06","D06","E06","F06","G06","H06","Y06","J06","K06","L06","M06","N06","O06","P06","Q06",
"A07","B07","C07","D07","E07","F07","G07","H07","Y07","J07","K07","L07","M07","N07","O07","P07","Q07",
"A08","B08","C08","D08","E08","F08","G08","H08","Y08","J08","K08","L08","M08","N08","O08","P08","Q08",
"A09","B09","C09","D09","E09","F09","G09","H09","Y09","J09","K09","L09","M09","N09","O09","P09","Q09",
"A10","B10","C10","D10","E10","F10","G10","H10","Y10","J10","K10","L10","M10","N10","O10","P10","Q10",
}
function x045000_GetAttrDieuVan(sceneId, selfId)
	local Dwstr,Dwspr,Dwcon,Dwint,Dwdex,Dwcold,Dwfire,Dwlight,Dwpoison,Dwcold2,Dwfire2,Dwlight2,Dwpoison2,Dwcold3,Dwfire3,Dwlight3,Dwpoison3 = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	for i =100,115 do
		if i ~= 108 then
			local ItemId = LuaFnGetItemTableIndexByIndex(sceneId, selfId,i)
			if ItemId ~= 0 then
				local _,szAuthor = LuaFnGetItemCreator(sceneId, selfId, i);
				if szAuthor ~= nil then
					local check = strsub(szAuthor,1,1)
					if check ~= "&" then
						local IsDw = 0
						local DwInfoNow = strsub(szAuthor,1,3)
						for i, nIsDw in x045000_DWINFO do
							if nIsDw == DwInfoNow then
								IsDw = 1
							end
						end
						if IsDw == 0 then
							Dwstr = Dwstr+0
							Dwspr = Dwspr+0
							Dwcon = Dwcon+0
							Dwint = Dwint+0
							Dwdex = Dwdex+0
							Dwcold = Dwcold+0
							Dwfire = Dwfire+0
							Dwlight = Dwlight+0
							Dwpoison = Dwpoison+0
							Dwcold2 = Dwcold2+0
							Dwfire2 = Dwfire2+0
							Dwlight2 = Dwlight2+0
							Dwpoison2 = Dwpoison2+0
							Dwcold3 = Dwcold3+0
							Dwfire3 = Dwfire3+0
							Dwlight3 = Dwlight3+0
							Dwpoison3 = Dwpoison3+0
							-- return 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
						end					
						if IsDw == 1 then
							local DwType1 = ""
							local Type1Lv = 0
							DwType1 = strsub(szAuthor,1,1)
							Type1Lv = tonumber(strsub(szAuthor,2,3))
							local Attr1 = {10,20,40,70,110,140,170,210,240,280}
							local Attr2 = {10,20,30,60,100,120,140,170,200,240}
							local Attr3 = {3,8,17,35,42,50,60,70,80,90}
							local Attr4 = {3,8,17,35,42,50,60,70,80,90}
							if DwType1 ~= "0" then
								if DwType1 == "A" then
									Dwstr = Dwstr+Attr1[Type1Lv]
								end		
								if DwType1 == "B" then
									Dwspr = Dwspr+Attr1[Type1Lv]
								end		
								if DwType1 == "C" then
									Dwcon = Dwcon+Attr1[Type1Lv]
								end		
								if DwType1 == "D" then
									Dwint = Dwint+Attr1[Type1Lv]
								end		
								if DwType1 == "E" then
									Dwdex = Dwdex+Attr1[Type1Lv]
								end		
								if DwType1 == "F" then
									Dwcold = Dwcold+Attr2[Type1Lv]
								end		
								if DwType1 == "G" then
									Dwfire = Dwfire+Attr2[Type1Lv]
								end		
								if DwType1 == "H" then
									Dwlight = Dwlight+Attr2[Type1Lv]
								end		
								if DwType1 == "Y" then
									Dwpoison = Dwpoison+Attr2[Type1Lv]
								end		
								if DwType1 == "J" then
									Dwcold2 = Dwcold2+Attr3[Type1Lv]
								end		
								if DwType1 == "K" then
									Dwfire2 = Dwfire2+Attr3[Type1Lv]
								end		
								if DwType1 == "L" then
									Dwlight2 = Dwlight2+Attr3[Type1Lv]
								end		
								if DwType1 == "M" then
									Dwpoison2 = Dwpoison2+Attr3[Type1Lv]
								end		
								if DwType1 == "N" then
									Dwcold3 = Dwcold3+Attr4[Type1Lv]
								end		
								if DwType1 == "O" then
									Dwfire3 = Dwfire3+Attr4[Type1Lv]
								end		
								if DwType1 == "P" then
									Dwlight3 = Dwlight3+Attr4[Type1Lv]
								end		
								if DwType1 == "Q" then
									Dwpoison3 = Dwpoison3+Attr4[Type1Lv]
								end		
							end
						end
					end
				end
			end
		end
	end
	return Dwstr,Dwspr,Dwcon,Dwint,Dwdex,Dwcold,Dwfire,Dwlight,Dwpoison,Dwcold2,Dwfire2,Dwlight2,Dwpoison2,Dwcold3,Dwfire3,Dwlight3,Dwpoison3
end

function x045000_GetAttrSkillWuhunPlus(sceneId, selfId)
	local ItemId = LuaFnGetItemTableIndexByIndex(sceneId, selfId,118)
	if ItemId == 0 then
		return 0
	end	
	local WhLv,_,_,_,_,_,_,Whstr1,Whstr2,Whspr1,Whspr2,_,_,_,_,_,_ = CallScriptFunction((352005),"GetVoHonDataPlus",sceneId,selfId)
	local final = 0
	local Menpai = GetMenPai(sceneId,selfId)
	if Menpai == 9 then
		Menpai = 6
	end
	if Menpai == 0 or Menpai == 1 or Menpai == 2 or Menpai == 7 then
		final = Whstr1+Whstr2
	elseif Menpai == 3 or Menpai == 4 or Menpai == 5 or Menpai == 8 or Menpai == 10 or Menpai == 11 then	
		final = Whspr1+Whspr2
	elseif Menpai == 6 then
		final = Whstr1+Whspr1
	end
	local xxx2 = 0
	local bonus = {60,120,180,240,300}
	local xxx = final*bonus[WhLv]/100
	xxx2 = floor(xxx)
	return xxx2
end

function x045000_BuffSuperWeapon(sceneId, selfId)
	for i =8700,8862 do
		LuaFnCancelSpecificImpact(sceneId, selfId, i)
	end
	local ItemId = LuaFnGetItemTableIndexByIndex(sceneId, selfId,100)
	if ItemId ~= 0 then
		local nImpact = x045000_GetWeaponImpactID(ItemId)
		if nImpact ~= 0 then
			LuaFnSendSpecificImpactToUnit( sceneId, selfId, selfId, selfId, nImpact, 0)
		end
	end
end

function x045000_GetWeaponImpactID(ItemId)
	if ItemId == nil or ItemId == 0 then
		return 0
	end
	local nItemId = {}
	nItemId[10300000] = {"(Th¥n) Dung Kim LÕc Nh§t Ðao",42,8700}
	nItemId[10300001] = {"(Th¥n) Dung Kim LÕc Nh§t Ðao",52,8701}
	nItemId[10300002] = {"(Th¥n) Dung Kim LÕc Nh§t Ðao",62,8702}
	nItemId[10300003] = {"(Th¥n) Dung Kim LÕc Nh§t Ðao",72,8704}
	nItemId[10300004] = {"(Th¥n) Dung Kim LÕc Nh§t Ðao",82,8705}
	nItemId[10300005] = {"(Th¥n) Dung Kim LÕc Nh§t Ðao",92,8706}
	
	nItemId[10302000] = {"(Th¥n) Thu ThuÖ Vô Ngân Kiªm",42,8707}
	nItemId[10302001] = {"(Th¥n) Thu ThuÖ Vô Ngân Kiªm",52,8708}
	nItemId[10302002] = {"(Th¥n) Thu ThuÖ Vô Ngân Kiªm",62,8709}
	nItemId[10302003] = {"(Th¥n) Thu ThuÖ Vô Ngân Kiªm",72,8710}
	nItemId[10302004] = {"(Th¥n) Thu ThuÖ Vô Ngân Kiªm",82,8711}
	nItemId[10302005] = {"(Th¥n) Thu ThuÖ Vô Ngân Kiªm",92,8712}
	
	nItemId[10304000] = {"(Th¥n) VÕn Hác Tùng Phong Phiªn",42,8713}
	nItemId[10304001] = {"(Th¥n) VÕn Hác Tùng Phong Phiªn",52,8714}
	nItemId[10304002] = {"(Th¥n) VÕn Hác Tùng Phong Phiªn",62,8715}
	nItemId[10304003] = {"(Th¥n) VÕn Hác Tùng Phong Phiªn",72,8716}
	nItemId[10304004] = {"(Th¥n) VÕn Hác Tùng Phong Phiªn",82,8717}
	nItemId[10304005] = {"(Th¥n) VÕn Hác Tùng Phong Phiªn",92,8718}
	
	nItemId[10305000] = {"(Th¥n) Bích Häi Ngân Ðào Hoàn",42,8719}
	nItemId[10305001] = {"(Th¥n) Bích Häi Ngân Ðào Hoàn",52,8720}
	nItemId[10305002] = {"(Th¥n) Bích Häi Ngân Ðào Hoàn",62,8721}
	nItemId[10305003] = {"(Th¥n) Bích Häi Ngân Ðào Hoàn",72,8722}
	nItemId[10305004] = {"(Th¥n) Bích Häi Ngân Ðào Hoàn",82,8723}
	nItemId[10305005] = {"(Th¥n) Bích Häi Ngân Ðào Hoàn",92,8724}
	
	nItemId[10306800] = {"(Th¥n) TØ Dß½ng Tuy®t Linh Nö",42,8725}
	nItemId[10306801] = {"(Th¥n) TØ Dß½ng Tuy®t Linh Nö",52,8726}
	nItemId[10306802] = {"(Th¥n) TØ Dß½ng Tuy®t Linh Nö",62,8727}
	nItemId[10306803] = {"(Th¥n) TØ Dß½ng Tuy®t Linh Nö",72,8728}
	nItemId[10306804] = {"(Th¥n) TØ Dß½ng Tuy®t Linh Nö",82,8729}
	nItemId[10306805] = {"(Th¥n) TØ Dß½ng Tuy®t Linh Nö",92,8730}
	
	nItemId[10300006] = {"(Th¥n) Xích Di­m CØu Vån Ðao",86,8731}
	nItemId[10301000] = {"(Th¥n) Träm ¿u ÐoÕn S¥u Thß½ng",86,8732}
	nItemId[10301002] = {"(Th¥n) D¸ch Thiên Phá Tà Trßþng",86,8733}
	nItemId[10302006] = {"(Th¥n) Hàm Quang Lµng Änh Kiªm",86,8734}
	nItemId[10302008] = {"(Th¥n) VÕn Nh§n Long Uyên Kiªm",86,8735}
	nItemId[10302010] = {"(Th¥n) Tinh Di Vô Ngân Kiªm",86,8736}
	nItemId[10303000] = {"(Th¥n) Chuy¬n H°n Di®t Phách Câu",86,8737}
	nItemId[10304006] = {"(Th¥n) Lôi Minh Ly Höa Phiªn",86,8738}
	nItemId[10305006] = {"(Th¥n) Toái Tình Vø Änh Hoàn",86,8739}
	nItemId[10305008] = {"(Th¥n) Thiên Tinh Di®u Dß½ng Hoàn",86,8740}
	nItemId[10306806] = {"(Th¥n) CØu Tiêu Ng÷c QuÏnh Nö",86,8741}
	
	nItemId[10300008] = {"(Th¥n) Sí Di®m CØu Long Ðao",89,8742}
	nItemId[10301004] = {"(Th¥n) Vong ¿u Tiêu H°n Thß½ng",89,8743}
	nItemId[10301005] = {"(Th¥n) Pháp Thiên Tích Tà Trßþng",89,8744}
	nItemId[10302012] = {"(Th¥n) CØu Chuy¬n Long Tuy«n Kiªm",89,8745}
	nItemId[10302013] = {"(Th¥n) Thiên Quang Lßu Änh Kiªm",89,8746}
	nItemId[10302014] = {"(Th¥n) Tinh Di Nguy®t Ðµng Kiªm",89,8747}
	nItemId[10303002] = {"(Th¥n) Di®t H°n Luân H°i Câu",89,8748}
	nItemId[10304008] = {"(Th¥n) Thiên Lôi Chân Höa Phiªn",89,8749}
	nItemId[10305010] = {"(Th¥n) Tuy®t Tình Li®t Änh Hoàn",89,8750}
	nItemId[10305011] = {"(Th¥n) Tinh Vân Tø Nh§t Hoàn",89,8751}
	nItemId[10306808] = {"(Th¥n) CØu Tiêu Hoa QuÏnh Nö",89,8752}
		
	nItemId[10300007] = {"(Th¥n) Xích Di­m CØu Vån Ðao",96,8753}
	nItemId[10301001] = {"(Th¥n) Träm ¿u ÐoÕn S¥u Thß½ng",96,8754}
	nItemId[10301003] = {"(Th¥n) D¸ch Thiên Phá Tà Trßþng",96,8755}
	nItemId[10302007] = {"(Th¥n) Hàm Quang Lµng Änh Kiªm",96,8756}
	nItemId[10302009] = {"(Th¥n) VÕn Nh§n Long Uyên Kiªm",96,8757}
	nItemId[10302011] = {"(Th¥n) Tinh Di Vô Ngân Kiªm",96,8758}
	nItemId[10303001] = {"(Th¥n) Chuy¬n H°n Di®t Phách Câu",96,8759}
	nItemId[10304007] = {"(Th¥n) Lôi Minh Ly Höa Phiªn",96,8760}
	nItemId[10305007] = {"(Th¥n) Toái Tình Vø Änh Hoàn",96,8761}
	nItemId[10305009] = {"(Th¥n) Thiên Tinh Di®u Dß½ng Hoàn",96,8762}
	nItemId[10306807] = {"(Th¥n) CØu Tiêu Ng÷c QuÏnh Nö",96,8763}
	
	nItemId[10300009] = {"(Th¥n) ÐÕi HÕ Long Tß¾c",102,8764}
	nItemId[10300010] = {"(Th¥n) ÐÕi HÕ Long Tß¾c",102,8765}
	nItemId[10300011] = {"(Th¥n) ÐÕi HÕ Long Tß¾c",102,8766}
	nItemId[10301006] = {"(Th¥n) ÐÕi T¥n Phong Ðích",102,8767}
	nItemId[10301007] = {"(Th¥n) ÐÕi T¥n Phong Ðích",102,8768}
	nItemId[10301008] = {"(Th¥n) ÐÕi T¥n Phong Ðích",102,8769}
	nItemId[10301009] = {"(Th¥n) ÐÕi Ðß¶ng Côn NhÕc",102,8770}
	nItemId[10301010] = {"(Th¥n) ÐÕi Ðß¶ng Côn NhÕc",102,8771}
	nItemId[10301011] = {"(Th¥n) ÐÕi Ðß¶ng Côn NhÕc",102,8772}
	nItemId[10302015] = {"(Th¥n) ÐÕi Thß½ng Tr¥n Änh",102,8773}
	nItemId[10302016] = {"(Th¥n) ÐÕi Thß½ng Tr¥n Änh",102,8774}
	nItemId[10302017] = {"(Th¥n) ÐÕi Thß½ng Tr¥n Änh",102,8775}
	nItemId[10302018] = {"(Th¥n) ÐÕi Yªn V§n Chß½ng",102,8776}
	nItemId[10302019] = {"(Th¥n) ÐÕi Yªn V§n Chß½ng",102,8777}
	nItemId[10302020] = {"(Th¥n) ÐÕi Yªn V§n Chß½ng",102,8778}
	nItemId[10303003] = {"(Th¥n) ÐÕi Châu Lam DÕ",102,8779}
	nItemId[10303004] = {"(Th¥n) ÐÕi Châu Lam DÕ",102,8780}
	nItemId[10303005] = {"(Th¥n) ÐÕi Châu Lam DÕ",102,8781}
	nItemId[10303006] = {"(Th¥n) ÐÕi T¤n Tinh Ngân",102,8782}
	nItemId[10303007] = {"(Th¥n) ÐÕi T¤n Tinh Ngân",102,8783}
	nItemId[10303008] = {"(Th¥n) ÐÕi T¤n Tinh Ngân",102,8784}
	nItemId[10304009] = {"(Th¥n) ÐÕi T¯ng Quân S¥m",102,8785}
	nItemId[10304010] = {"(Th¥n) ÐÕi T¯ng Quân S¥m",102,8786}
	nItemId[10304011] = {"(Th¥n) ÐÕi T¯ng Quân S¥m",102,8787}
	nItemId[10305012] = {"(Th¥n) ÐÕi Hán Ho¢ng Cß½ng",102,8788}
	nItemId[10305013] = {"(Th¥n) ÐÕi Hán Ho¢ng Cß½ng",102,8789}
	nItemId[10305014] = {"(Th¥n) ÐÕi Hán Ho¢ng Cß½ng",102,8790}
	nItemId[10305015] = {"(Th¥n) ÐÕi TuÏ Ngßng Sß½ng",102,8791}
	nItemId[10305016] = {"(Th¥n) ÐÕi TuÏ Ngßng Sß½ng",102,8792}
	nItemId[10305017] = {"(Th¥n) ÐÕi TuÏ Ngßng Sß½ng",102,8793}
	nItemId[10306809] = {"(Th¥n) ÐÕi Lß½ng Bích Thiên",102,8794}
	nItemId[10306810] = {"(Th¥n) ÐÕi Lß½ng Bích Thiên",102,8795}
	nItemId[10306811] = {"(Th¥n) ÐÕi Lß½ng Bích Thiên",102,8796}
	
	nItemId[10300012] = {"(Th¥n) CØu Tiêu Di®m Dß½ng",102,8797}
	nItemId[10300013] = {"(Th¥n) CØu Tiêu Di®m Dß½ng",102,8798}
	nItemId[10300014] = {"(Th¥n) CØu Tiêu Di®m Dß½ng",102,8799}
	nItemId[10300015] = {"(Th¥n) CØu Tiêu Di®m Dß½ng",105,8797}
	nItemId[10300016] = {"(Th¥n) CØu Tiêu Di®m Dß½ng",105,8798}
	nItemId[10300017] = {"(Th¥n) CØu Tiêu Di®m Dß½ng",105,8799}
	
	nItemId[10301012] = {"(Th¥n) H°ng Hoang Long Vû",102,8800}
	nItemId[10301013] = {"(Th¥n) H°ng Hoang Long Vû",102,8801}
	nItemId[10301014] = {"(Th¥n) H°ng Hoang Long Vû",102,8802}
	nItemId[10301018] = {"(Th¥n) H°ng Hoang Long Vû",105,8800}
	nItemId[10301019] = {"(Th¥n) H°ng Hoang Long Vû",105,8801}
	nItemId[10301020] = {"(Th¥n) H°ng Hoang Long Vû",105,8802}
	
	nItemId[10301015] = {"(Th¥n) ÐÕt Ma Nh¤t Thán",102,8803}
	nItemId[10301016] = {"(Th¥n) ÐÕt Ma Nh¤t Thán",102,8804}
	nItemId[10301017] = {"(Th¥n) ÐÕt Ma Nh¤t Thán",102,8805}
	nItemId[10301021] = {"(Th¥n) ÐÕt Ma Nh¤t Thán",105,8803}
	nItemId[10301022] = {"(Th¥n) ÐÕt Ma Nh¤t Thán",105,8804}
	nItemId[10301023] = {"(Th¥n) ÐÕt Ma Nh¤t Thán",105,8805}
	
	nItemId[10302021] = {"(Th¥n) ÐÕi Di­n Thiên Huy«n",102,8806}
	nItemId[10302022] = {"(Th¥n) ÐÕi Di­n Thiên Huy«n",102,8807}
	nItemId[10302023] = {"(Th¥n) ÐÕi Di­n Thiên Huy«n",102,8808}
	nItemId[10302027] = {"(Th¥n) ÐÕi Di­n Thiên Huy«n",105,8806}
	nItemId[10302028] = {"(Th¥n) ÐÕi Di­n Thiên Huy«n",105,8807}
	nItemId[10302029] = {"(Th¥n) ÐÕi Di­n Thiên Huy«n",105,8808}
	
	nItemId[10302024] = {"(Th¥n) MÕt Thª Vß½ng Quy«n",102,8809}
	nItemId[10302025] = {"(Th¥n) MÕt Thª Vß½ng Quy«n",102,8810}
	nItemId[10302026] = {"(Th¥n) MÕt Thª Vß½ng Quy«n",102,8811}
	nItemId[10302030] = {"(Th¥n) MÕt Thª Vß½ng Quy«n",105,8809}
	nItemId[10302031] = {"(Th¥n) MÕt Thª Vß½ng Quy«n",105,8810}
	nItemId[10302032] = {"(Th¥n) MÕt Thª Vß½ng Quy«n",105,8811}
	
	nItemId[10303009] = {"(Th¥n) Ö Thiên Trß¶ng Sinh",102,8812}
	nItemId[10303010] = {"(Th¥n) Ö Thiên Trß¶ng Sinh",102,8813}
	nItemId[10303011] = {"(Th¥n) Ö Thiên Trß¶ng Sinh",102,8814}
	nItemId[10303015] = {"(Th¥n) Ö Thiên Trß¶ng Sinh",105,8812}
	nItemId[10303016] = {"(Th¥n) Ö Thiên Trß¶ng Sinh",105,8813}
	nItemId[10303017] = {"(Th¥n) Ö Thiên Trß¶ng Sinh",105,8814}
	
	nItemId[10303012] = {"(Th¥n) Løc ÐÕo Hoàng Tuy«n",102,8815}
	nItemId[10303013] = {"(Th¥n) Løc ÐÕo Hoàng Tuy«n",102,8816}
	nItemId[10303014] = {"(Th¥n) Løc ÐÕo Hoàng Tuy«n",102,8817}
	nItemId[10303018] = {"(Th¥n) Løc ÐÕo Hoàng Tuy«n",105,8815}
	nItemId[10303019] = {"(Th¥n) Løc ÐÕo Hoàng Tuy«n",105,8816}
	nItemId[10303020] = {"(Th¥n) Løc ÐÕo Hoàng Tuy«n",105,8817}
	
	nItemId[10304012] = {"(Th¥n) Thái C± Phiêu Linh",102,8818}
	nItemId[10304013] = {"(Th¥n) Thái C± Phiêu Linh",102,8819}
	nItemId[10304014] = {"(Th¥n) Thái C± Phiêu Linh",102,8820}
	nItemId[10304015] = {"(Th¥n) Thái C± Phiêu Linh",105,8818}
	nItemId[10304016] = {"(Th¥n) Thái C± Phiêu Linh",105,8819}
	nItemId[10304017] = {"(Th¥n) Thái C± Phiêu Linh",105,8820}
	
	nItemId[10305018] = {"(Th¥n) VÕn Thª Khô Vinh",102,8821}
	nItemId[10305019] = {"(Th¥n) VÕn Thª Khô Vinh",102,8822}
	nItemId[10305020] = {"(Th¥n) VÕn Thª Khô Vinh",102,8823}
	nItemId[10305024] = {"(Th¥n) VÕn Thª Khô Vinh",105,8821}
	nItemId[10305025] = {"(Th¥n) VÕn Thª Khô Vinh",105,8822}
	nItemId[10305026] = {"(Th¥n) VÕn Thª Khô Vinh",105,8823}
	
	nItemId[10305021] = {"(Th¥n) Vô Tß¾ng Tuy®t Tung",102,8824}
	nItemId[10305022] = {"(Th¥n) Vô Tß¾ng Tuy®t Tung",102,8825}
	nItemId[10305023] = {"(Th¥n) Vô Tß¾ng Tuy®t Tung",102,8826}
	nItemId[10305027] = {"(Th¥n) Vô Tß¾ng Tuy®t Tung",105,8824}
	nItemId[10305028] = {"(Th¥n) Vô Tß¾ng Tuy®t Tung",105,8825}
	nItemId[10305029] = {"(Th¥n) Vô Tß¾ng Tuy®t Tung",105,8826}
	
	nItemId[10306812] = {"(Th¥n) Di®t Änh Thiên Tru",102,8827}
	nItemId[10306813] = {"(Th¥n) Di®t Änh Thiên Tru",102,8828}
	nItemId[10306814] = {"(Th¥n) Di®t Änh Thiên Tru",102,8829}
	nItemId[10306815] = {"(Th¥n) Di®t Änh Thiên Tru",105,8827}
	nItemId[10306816] = {"(Th¥n) Di®t Änh Thiên Tru",105,8828}
	nItemId[10306817] = {"(Th¥n) Di®t Änh Thiên Tru",105,8829}
	
	nItemId[10300018] = {"(Th¥n) Minh Tôn",119,8830}
	nItemId[10300019] = {"(Th¥n) Minh Tôn",119,8831}
	nItemId[10300020] = {"(Th¥n) Minh Tôn",119,8832}
	nItemId[10301024] = {"(Th¥n) Phøc Long",119,8833}
	nItemId[10301025] = {"(Th¥n) Phøc Long",119,8834}
	nItemId[10301026] = {"(Th¥n) Phøc Long",119,8835}
	nItemId[10301027] = {"(Th¥n) Thích Ca",119,8836}
	nItemId[10301028] = {"(Th¥n) Thích Ca",119,8837}
	nItemId[10301029] = {"(Th¥n) Thích Ca",119,8838}
	nItemId[10302033] = {"(Th¥n) ÐÕo Xung",119,8839}
	nItemId[10302034] = {"(Th¥n) ÐÕo Xung",119,8840}
	nItemId[10302035] = {"(Th¥n) ÐÕo Xung",119,8841}
	nItemId[10302036] = {"(Th¥n) Ðª Khuyªt",119,8842}
	nItemId[10302037] = {"(Th¥n) Ðª Khuyªt",119,8843}
	nItemId[10302038] = {"(Th¥n) Ðª Khuyªt",119,8844}
	nItemId[10303021] = {"(Th¥n) TÕo hóa",119,8845}
	nItemId[10303022] = {"(Th¥n) TÕo hóa",119,8846}
	nItemId[10303023] = {"(Th¥n) TÕo hóa",119,8847}
	nItemId[10303024] = {"(Th¥n) U Minh",119,8848}
	nItemId[10303025] = {"(Th¥n) U Minh",119,8849}
	nItemId[10303026] = {"(Th¥n) U Minh",119,8850}
	nItemId[10304018] = {"(Th¥n) Phù Sinh",119,8851}
	nItemId[10304019] = {"(Th¥n) Phù Sinh",119,8852}
	nItemId[10304020] = {"(Th¥n) Phù Sinh",119,8853}
	nItemId[10305030] = {"(Th¥n) Nh§p Di®t",119,8854}
	nItemId[10305031] = {"(Th¥n) Nh§p Di®t",119,8855}
	nItemId[10305032] = {"(Th¥n) Nh§p Di®t",119,8856}
	nItemId[10305033] = {"(Th¥n) Th¥n †n",119,8857}
	nItemId[10305034] = {"(Th¥n) Th¥n †n",119,8858}
	nItemId[10305035] = {"(Th¥n) Th¥n †n",119,8859}
	nItemId[10306818] = {"(Th¥n) Quy Khß",119,8860}
	nItemId[10306819] = {"(Th¥n) Quy Khß",119,8861}
	nItemId[10306820] = {"(Th¥n) Quy Khß",119,8862}
	local ImpactID = 0
	if nItemId[ItemId] then
		if nItemId[ItemId][3] ~= 0 then
			ImpactID = nItemId[ItemId][3]
		end
	end
	return ImpactID
end

function x045000_SuperWeaponBuffAttrPlus(sceneId, selfId)
	local attr = 0
	local Weapon = LuaFnGetItemTableIndexByIndex(sceneId,selfId,100)
	if Weapon ~= 0 then
		local TableEquip = {10300018,10300019,10300020,10301024,10301025,10301026,10301027,10301028,10301029,10302033,10302034,10302035,10302036,10302037,10302038,10303021,10303022,10303023,10303024,10303025,10303026,10304018,10304019,10304020,10305030,10305031,10305032,10305033,10305034,10305035,10306818,10306819,10306820,10300015,10300016,10300017,10301018,10301019,10301020,10301021,10301022,10301023,10302027,10302028,10302029,10302030,10302031,10302032,10303015,10303016,10303017,10303018,10303019,10303020,10304015,10304016,10304017,10305024,10305025,10305026,10305027,10305028,10305029,10306815,10306816,10306817}
		local find = 0
		for i, gem in TableEquip do
			if gem == Weapon then
				find = 1
			end
		end
		if find == 1 then
			local Enchence = LuaFnGetEquipEnhanceLevel(sceneId,selfId,100)
			local Aptitude = LuaFnGetEquipAptitude(sceneId, selfId, 100, 0)
			local Aptitude2 = LuaFnGetEquipAptitude(sceneId, selfId, 100, 2)
			local nIsJudge = LuaFnIsJudgeApt(sceneId, selfId, 100);
			if nIsJudge == 1 then
				if Enchence >= 9 and (Aptitude == 254 or Aptitude2 == 254 ) then
					attr = 3000
				end
				if Enchence >= 9 and (Aptitude == 255 or Aptitude2 == 255 ) then
					attr = 6000
				end
			end
		end
	end
	return attr
end

function x045000_BuffAttrWeaponInSkillWuhun1(sceneId, selfId)
	local ItemId = LuaFnGetItemTableIndexByIndex(sceneId, selfId,118)
	-- if ItemId == 0 then
		-- return 0
	-- end
	local Base = 0
	local nLevelSkill = 0
	if HaveSkill(sceneId,selfId,1361) == 1 or HaveSkill(sceneId,selfId,1367) == 1 or HaveSkill(sceneId,selfId,1373) == 1 then
		nLevelSkill = 1
	elseif HaveSkill(sceneId,selfId,1362) == 1 or HaveSkill(sceneId,selfId,1368) == 1 or HaveSkill(sceneId,selfId,1374) == 1 then
		nLevelSkill = 2
	elseif HaveSkill(sceneId,selfId,1363) == 1 or HaveSkill(sceneId,selfId,1369) == 1 or HaveSkill(sceneId,selfId,1375) == 1 then
		nLevelSkill = 3
	elseif HaveSkill(sceneId,selfId,1364) == 1 or HaveSkill(sceneId,selfId,1370) == 1 or HaveSkill(sceneId,selfId,1376) == 1 then
		nLevelSkill = 4
	elseif HaveSkill(sceneId,selfId,1365) == 1 or HaveSkill(sceneId,selfId,1371) == 1 or HaveSkill(sceneId,selfId,1377) == 1 then
		nLevelSkill = 5
	elseif HaveSkill(sceneId,selfId,1366) == 1 or HaveSkill(sceneId,selfId,1372) == 1 or HaveSkill(sceneId,selfId,1378) == 1 then
		nLevelSkill = 6
	end
	if nLevelSkill >= 1 and nLevelSkill <= 6 then
		local nItemId = LuaFnGetItemTableIndexByIndex(sceneId, selfId,100)
		local BuffSkill = {70,80,90,100,110,120}
		if nItemId ~= 0 then
			local itemlv = GeEquipReqLevel(nItemId)
			local BaseAttrWeapon = x045000_GetEquipLevelBaseAttr(itemlv,1)
			local nEnchenceLv = LuaFnGetEquipEnhanceLevel(sceneId,selfId,100)
			if nEnchenceLv >= 1 then
				local nBase = 0
				local nLvEc = {10,15,21,30,44,64,93,135,195}
				nBase = floor(BaseAttrWeapon/100*nLvEc[nEnchenceLv])
				Base = floor(nBase/100*BuffSkill[nLevelSkill])
			else
				Base = floor(BaseAttrWeapon/100*BuffSkill[nLevelSkill])
			end
		end
	end
	return tonumber(Base)
end

function x045000_BuffAttrWeaponInSkillWuhun2(sceneId, selfId)
	local ItemId = LuaFnGetItemTableIndexByIndex(sceneId, selfId,118)
	-- if ItemId == 0 then
		-- return 0
	-- end
	local Base = 0
	local nLevelSkill = 0
	if HaveSkill(sceneId,selfId,1379) == 1 then
		nLevelSkill = 1
	elseif HaveSkill(sceneId,selfId,1380) == 1 then
		nLevelSkill = 2
	elseif HaveSkill(sceneId,selfId,1381) == 1 then
		nLevelSkill = 3
	elseif HaveSkill(sceneId,selfId,1382) == 1 then
		nLevelSkill = 4
	elseif HaveSkill(sceneId,selfId,1383) == 1 then
		nLevelSkill = 5
	elseif HaveSkill(sceneId,selfId,1384) == 1 then
		nLevelSkill = 6
	end
	if nLevelSkill >= 1 and nLevelSkill <= 6 then
		local ItemId101 = LuaFnGetItemTableIndexByIndex(sceneId, selfId,101) -- mao
		local ItemId102 = LuaFnGetItemTableIndexByIndex(sceneId, selfId,102) -- giap
		local ItemId103 = LuaFnGetItemTableIndexByIndex(sceneId, selfId,103) -- ho thu	
		local ItemId115 = LuaFnGetItemTableIndexByIndex(sceneId, selfId,115) -- khien
		local nLvEc = {10,15,21,30,44,64,93,135,195}
		local BuffSkill = {70,80,90,100,110,120}
		if ItemId101 ~= 0 then
			local itemlv = GeEquipReqLevel(ItemId101)
			local BaseAttrEquip = x045000_GetEquipLevelBaseAttr(itemlv,2)
			local nEnchenceLv = LuaFnGetEquipEnhanceLevel(sceneId,selfId,101)
			if nEnchenceLv >= 1 then
				local nBase = 0
				nBase = floor(BaseAttrEquip/100*nLvEc[nEnchenceLv])
				Base = Base+floor(nBase/100*BuffSkill[nLevelSkill])
			else
				Base = Base+floor(BaseAttrEquip/100*BuffSkill[nLevelSkill])
			end
		end
		if ItemId102 ~= 0 then
			local itemlv = GeEquipReqLevel(ItemId102)
			local BaseAttrEquip = x045000_GetEquipLevelBaseAttr(itemlv,2)
			local nEnchenceLv = LuaFnGetEquipEnhanceLevel(sceneId,selfId,102)
			if nEnchenceLv >= 1 then
				local nBase = 0
				nBase = floor(BaseAttrEquip/100*nLvEc[nEnchenceLv])
				Base = Base+floor(nBase/100*BuffSkill[nLevelSkill])
			else
				Base = Base+floor(BaseAttrEquip/100*BuffSkill[nLevelSkill])
			end
		end
		if ItemId103 ~= 0 then
			local itemlv = GeEquipReqLevel(ItemId103)
			local BaseAttrEquip = x045000_GetEquipLevelBaseAttr(itemlv,2)
			local nEnchenceLv = LuaFnGetEquipEnhanceLevel(sceneId,selfId,103)
			if nEnchenceLv >= 1 then
				local nBase = 0
				nBase = floor(BaseAttrEquip/100*nLvEc[nEnchenceLv])
				Base = Base+floor(nBase/100*BuffSkill[nLevelSkill])
			else
				Base = Base+floor(BaseAttrEquip/100*BuffSkill[nLevelSkill])
			end
		end
		if ItemId115 ~= 0 then
			local itemlv = GeEquipReqLevel(ItemId115)
			local BaseAttrEquip = x045000_GetEquipLevelBaseAttr(itemlv,2)
			local nEnchenceLv = LuaFnGetEquipEnhanceLevel(sceneId,selfId,115)
			if nEnchenceLv >= 1 then
				local nBase = 0
				nBase = floor(BaseAttrEquip/100*nLvEc[nEnchenceLv])
				Base = Base+floor(nBase/100*BuffSkill[nLevelSkill])
			else
				Base = Base+floor(BaseAttrEquip/100*BuffSkill[nLevelSkill])
			end
		end
	end
	return tonumber(Base)
end

function x045000_GetEquipLevelBaseAttr(Level,type)
	if Level == nil then
		return 0
	end
	if type <= 0 or type > 2 then
		return 0
	end
	local Data = {}
	local nLvData1 = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,102,110,120,130,140,150}
	local Data1 = {75,75,75,75,75,75,75,75,75,117,117,117,202,117,202,117,117,202,117,202,202,287,202,202,287,202,202,202,202,287,287,287,287,287,373,287,287,287,287,373,373,458,373,373,458,373,373,458,373,458,458,543,543,458,543,458,458,458,458,543,543,628,543,543,628,543,628,543,543,628,628,713,628,628,713,628,628,713,628,713,713,799,713,713,799,830,799,713,713,799,799,884,799,884,799,920,799,884,884,884,969,969,1054,1139,1224,1310}
	local nLvData2 = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,102,112,122,132,142}
	local Data2 = {26,26,26,26,26,26,26,26,42,74,42,42,74,42,42,42,42,42,42,106,74,74,74,74,106,74,74,74,74,138,106,106,106,106,106,106,106,138,106,170,138,138,138,138,138,138,138,170,138,202,170,170,170,170,202,170,170,170,170,234,202,202,202,202,234,202,202,202,202,266,234,234,234,234,234,234,234,234,234,298,266,266,266,266,266,266,266,266,266,330,298,298,298,298,298,298,298,330,298,362,330,362,394,426,458}
	if type == 1 then
		for i =1,getn(nLvData1) do
			Data[nLvData1[i]] = Data1[i]
		end
	elseif type == 2 then
		for i =1,getn(nLvData2) do
			Data[nLvData2[i]] = Data2[i]
		end		
	else
		for i =1,getn(nLvData2) do
			Data[nLvData2[i]] = Data2[i]
		end				
	end
	if Data[Level] then
		return Data[Level]
	end
	return 0
end 

function x045000_NotifyTip(sceneId, selfId, Msg)
	BeginEvent( sceneId )
		AddText( sceneId, Msg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )
end