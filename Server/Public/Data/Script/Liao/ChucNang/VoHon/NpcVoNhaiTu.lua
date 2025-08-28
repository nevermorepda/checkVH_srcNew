
x352007_g_scriptId = 352007
--**********************************
--
--**********************************
function x352007_OnDefaultEvent( sceneId, selfId, targetId )
	-- local _,szAuthor = LuaFnGetItemCreator(sceneId, selfId, 0)
	-- Whdex2 = tonumber(strsub(szAuthor,53,55))	
	-- HeThong( sceneId, Whdex2 )
	-- LuaFnSetItemCreator(sceneId, selfId, 0, "0060000000000100000000000000000000000000000000000000111")
	BeginEvent(sceneId)
		AddText(sceneId,"#{WH_090729_03}")
		if WuhunVersion == 2 then
			if GetMissionData(sceneId, selfId, MDCHECKSLECT) ~= 0 then
				SetMissionData(sceneId, selfId,MDCHECKSLECT,0)
			end
				local ItemOld = {30700230,30700231,30700232}
				local IsHaveItem = 0
				for i =1,3 do
					if LuaFnGetAvailableItemCount(sceneId, selfId, ItemOld[i]) > 0 then
						IsHaveItem = 1
					end
				end
				if IsHaveItem == 1 then
					AddNumText( sceneId, x352007_g_scriptId, "Trao Ğ±i Linh H°n Toái Phiªn Không Dùng Ğßşc", 6, 700 )
				end
				AddNumText( sceneId, x352007_g_scriptId, "Ğ±i Linh H°n Toái Phiªn", 6, 1 )
				AddNumText( sceneId, x352007_g_scriptId, "Kích hoÕt thuµc tính võ h°n", 6, 2 )
				AddNumText( sceneId, x352007_g_scriptId, "Thång c¤p hşp thành võ h°n", 6, 3 )
				AddNumText( sceneId, x352007_g_scriptId, "Lînh ngµ kÛ nång võ h°n", 6, 4 )
				AddNumText( sceneId, x352007_g_scriptId, "T¦y kÛ nång võ h°n", 6, 5 )
				AddNumText( sceneId, x352007_g_scriptId, "T¦y tÖ l® trß·ng thành (NL c¯ ğ¸nh)", 6, 6 )
				AddNumText( sceneId, x352007_g_scriptId, "T¦y tÖ l® trß·ng thành (NL không c¯ ğ¸nh)", 6, 60 )
		else
			AddNumText( sceneId, x352007_g_scriptId, "Tång C¤p Hşp Thành Võ H°n", 6, 101 )
			AddNumText( sceneId, x352007_g_scriptId, "M· Rµng Khung Thuµc Tính", 6, 102 )
			AddNumText( sceneId, x352007_g_scriptId, "H÷c Thuµc Tính M· Rµng", 6, 103 )
			AddNumText( sceneId, x352007_g_scriptId, "Thång C¤p Thuµc Tính M· Rµng", 6, 104 )
			AddNumText( sceneId, x352007_g_scriptId, "KÛ Nång Lînh Ngµ Võ H°n", 6, 105 )
			AddNumText( sceneId, x352007_g_scriptId, "Thång C¤p KÛ Nång Võ H°n", 6, 107 )
			AddNumText( sceneId, x352007_g_scriptId, "#{WH_xml_XX(12)}", 11, 110 )
		end
	EndEvent(sceneId)
	DispatchEventList(sceneId,selfId,targetId)	
end

--**********************************
--
--**********************************
function x352007_OnEventRequest( sceneId, selfId, targetId, eventId )
	local key = GetNumText()
	local nKeyItem = {30700246,30700247,30700248,30700249,30700250}
	local nNeedExp = {5000000,10000000,15000000,30000000,50000000}
	local nMoney = {50,100,150,300,500}
	if key == 700 then
		local ItemOld = {30700230,30700231,30700232}
		BeginEvent(sceneId)
			AddText(sceneId,"Hãy ch÷n 1 loÕi linh h°n toái phiªn bên dß¾i")
			for i =1,3 do
				AddNumText( sceneId, x352007_g_scriptId, "Ğ±i #G"..(GetItemName(sceneId,ItemOld[i])).."", 6, i+30 )
			end
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)		
		return
	end
	if key >= 30 and key <= 40 then
		if LuaFnGetPropertyBagSpace( sceneId, selfId) <= 0  then
			x352007_ShowMsg( sceneId, selfId, "Hãy ğ¬ tr¯ng 1 ô túi ğÕo cø" )
			return
		end
		local ItemOld = {30700230,30700231,30700232}
		local nKey = key-30
		if LuaFnGetAvailableItemCount(sceneId, selfId, ItemOld[nKey]) <= 0 then
			x352007_ShowMsg( sceneId, selfId, "Các hä không ğü "..GetItemName(sceneId,ItemOld[nKey]).." không th¬ ğ±i")
			return
		end
		LuaFnDelAvailableItem(sceneId,selfId,ItemOld[nKey],1)
		local Try = TryRecieveItem(sceneId,selfId, 30700246,1)
		x352007_ShowMsg( sceneId, selfId, "Ğ±i thành công")
		x352007_OnDefaultEvent( sceneId, selfId, targetId )
		return
	end
	if key == 1 then
		BeginEvent(sceneId)
			AddText(sceneId,"Hãy ch÷n 1 loÕi linh h°n toái phiªn bên dß¾i")
			for i =1,5 do
				AddText(sceneId,("Ğ±i #G"..GetItemName(sceneId,nKeyItem[i])).." #Wc¥n #G"..nNeedExp[i].." #Wği¬m kinh ngi®m và #G"..nMoney[i].." #Wvàng không khoá")
				AddNumText( sceneId, x352007_g_scriptId, "Ğ±i #G"..(GetItemName(sceneId,nKeyItem[i])).."", 6, i+10 )
			end
		EndEvent(sceneId)
		DispatchEventList(sceneId,selfId,targetId)
		return
	end
	if key >= 2 and key <= 5 then
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, key-1 )
			EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 17082024 )
		return
	end
	if key == 6 then
		SetMissionData(sceneId, selfId,MDCHECKSLECT,1)
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, 5 )
			EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 17082024 )
		return	
	end
	if key == 60 then
		SetMissionData(sceneId, selfId,MDCHECKSLECT,2)
		BeginUICommand( sceneId )
			UICommand_AddInt( sceneId, 5 )
			EndUICommand( sceneId )
		DispatchUICommand( sceneId, selfId, 17082024 )
		return	
	end
	if key == 6000 then
	-- local Slot = GetBagGemCount( sceneId, selfId, 0 ) -- get so lo da duc
		local equipEmbededGemCount = GetGemEmbededCount( sceneId, selfId, 0 )	-- get so ngoc da kham
		if equipEmbededGemCount <= 0 then
			return
		end
		-- x352007_ShowMsg( sceneId, selfId, "gem = "..equipEmbededGemCount )
		local GemAdd = {}
		if equipEmbededGemCount > 0 then -- co ngoc
			for i =0,equipEmbededGemCount do
				gemEmbededIdx = GetGemEmbededType( sceneId, selfId, 0, i )
				GemAdd[i+1] = gemEmbededIdx
			end
		else -- khong co ngoc
			GemAdd = {-1,-1,-1,-1}
		end
		x352007_ShowMsg( sceneId, selfId, "GemAdd = "..GemAdd[1].."/"..GemAdd[2].."/"..GemAdd[3].."/"..GemAdd[4] )
		return	
	end
	if key >= 11 and key <= 15 then
		if LuaFnGetPropertyBagSpace( sceneId, selfId) < 1  then
			x352007_ShowMsg( sceneId, selfId, "Hãy ğ¬ tr¯ng 1 ô túi ğÕo cø" )
			return
		end		
		nKey = key-10
		if GetExp(sceneId,selfId) < nNeedExp[nKey] then
			x352007_ShowMsg(sceneId,selfId,"Các hÕ không ğü "..nNeedExp[nKey].." ği¬m kinh ngi®m ğ¬ trao ğ±i")
			return
		end
		if GetMoney(sceneId,selfId) < nMoney[nKey]*10000 then
			x352007_ShowMsg(sceneId,selfId,"Các hÕ không ğü "..nMoney[nKey].." vàng ğ¬ trao ğ±i")
			return
		end
		CostMoney(sceneId,selfId,nMoney[nKey]*10000)
		AddExp(sceneId,selfId,0-nNeedExp[nKey])
		local Try = TryRecieveItem(sceneId,selfId, nKeyItem[nKey],1)
		-- LuaFnItemBind( sceneId, selfId,Try)
		x352007_ShowMsg(sceneId,selfId,"Chúc m×ng trao ğ±i thành công")
		LuaFnSendSpecificImpactToUnit(sceneId, selfId, selfId, selfId, 149, 0)		
		return
	end
	if key == 0 then
		x352007_OnDefaultEvent( sceneId, selfId, targetId )
	end	
	if key >= 100 and key <= 200 then
		if key == 110 then
			BeginEvent(sceneId)
				AddNumText( sceneId, x352007_g_scriptId, "#{WH_xml_XX(105)}", 11, 111 )
				--AddNumText( sceneId, x352007_g_scriptId, "Cách nh§n Võ H°n", 11, 112 )
				AddNumText( sceneId, x352007_g_scriptId, "#{WH_xml_XX(13)}", 11, 113 )
				AddNumText( sceneId, x352007_g_scriptId, "#{WH_xml_XX(14)}", 11, 114 )
				AddNumText( sceneId, x352007_g_scriptId, "#{WH_xml_XX(15)}", 11, 115 )
				AddNumText( sceneId, x352007_g_scriptId, "#{WH_xml_XX(16)}", 11, 116 )
				AddNumText( sceneId, x352007_g_scriptId, "#{WH_xml_XX(17)}", 11, 117 )
				AddNumText( sceneId, x352007_g_scriptId, "Trang trß¾c", 8, 0 )
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
		end
		
		if key == 111 then
			BeginEvent(sceneId)
				AddText( sceneId, "#{WH_090820_01}", 11, 11 )
				AddNumText( sceneId, x352007_g_scriptId, "Trang trß¾c", 8, 110 )
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
		end
		
		if key == 113 then
			BeginEvent(sceneId)
				AddText( sceneId, "#{WH_090729_45}", 11, 11 )
				AddNumText( sceneId, x352007_g_scriptId, "Trang trß¾c", 8, 110 )
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
		end
		
		if key == 114 then
			BeginEvent(sceneId)
				AddText( sceneId, "#{WH_090729_46}", 11, 11 )
				AddNumText( sceneId, x352007_g_scriptId, "Trang trß¾c", 8, 110 )
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
		end
		
		if key == 115 then
			BeginEvent(sceneId)
				AddText( sceneId, "#{WH_090729_47}", 11, 11 )
				AddNumText( sceneId, x352007_g_scriptId, "Trang trß¾c", 8, 110 )
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
		end
		
		if key == 116 then
			BeginEvent(sceneId)
				AddText( sceneId, "#{WH_090729_48}", 11, 11 )
				AddNumText( sceneId, x352007_g_scriptId, "Trang trß¾c", 8, 110 )
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
		end
		
		if key == 117 then
			BeginEvent(sceneId)
				AddText( sceneId, "#{WH_090729_49}", 11, 11 )
				AddNumText( sceneId, x352007_g_scriptId, "Trang trß¾c", 8, 110 )
			EndEvent(sceneId)
			DispatchEventList(sceneId,selfId,targetId)
		end
		
		if key == 101 then
			BeginUICommand( sceneId )
				UICommand_AddInt( sceneId, targetId )
				UICommand_AddInt( sceneId, 2 )
				EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId, 20090721 )
		end
		
		if key == 102 then
			BeginUICommand( sceneId )
				UICommand_AddInt( sceneId, targetId )
				UICommand_AddInt( sceneId, 4 )
				EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId, 20090721 )
		end
		
		if key == 103 then
			BeginUICommand( sceneId )
				UICommand_AddInt( sceneId, targetId )
				UICommand_AddInt( sceneId, 1 )
				EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId, 20090721 )
		end
		
		if key == 104 then
			BeginUICommand( sceneId )
				UICommand_AddInt( sceneId, targetId )
				--UICommand_AddInt( sceneId, 1 )
				EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId, 20090720 )
		end

		if key == 105 then
			BeginUICommand( sceneId )
				UICommand_AddInt( sceneId, targetId )
				UICommand_AddInt( sceneId, 1 )
				EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId, 20090722 )
		end
		
		if key == 106 then
			BeginUICommand( sceneId )
				UICommand_AddInt( sceneId, targetId )
				UICommand_AddInt( sceneId, 2 )
				EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId, 20090722 )
		end
		
		if key == 107 then
			BeginUICommand( sceneId )
				UICommand_AddInt( sceneId, targetId )
				--UICommand_AddInt( sceneId, 2 )
				EndUICommand( sceneId )
			DispatchUICommand( sceneId, selfId, 20090723 )
		end
		return
	end
end

--**********************************
--
--**********************************
function x352007_ShowMsg( sceneId, selfId, strMsg)
	BeginEvent( sceneId )
		AddText( sceneId, strMsg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )    
end