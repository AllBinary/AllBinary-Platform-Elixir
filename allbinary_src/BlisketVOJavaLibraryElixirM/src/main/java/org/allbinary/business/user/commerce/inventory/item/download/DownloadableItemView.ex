#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item.download

defmodule DownloadableItemView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :downloadableItem, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
    nil
  end


  def jnew(p_downloadableItem) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_downloadableItem)
    this
  end

  def jinit(this, p_downloadableItem) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :downloadableItem, p_downloadableItem)
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :PRODUCTSEARCHLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "toXmlNode"])
        end
        l_hashMap = JR.call(JR.get(this, :downloadableItem), :jm_toHashMap, [])
        l_totalTime = JR.call(JR.call(JR.get(this, :downloadableItem), :jm_getValidTime, []), :jm_longValue, [])
        l_calendar = J.Calendar.jm_getInstance()
        l_year = JR.call(l_calendar, :jm_get, [J.Calendar.jstatic_YEAR()])
        l_month = JR.call(l_calendar, :jm_get, [J.Calendar.jstatic_MONTH()])
        l_day = JR.call(l_calendar, :jm_get, [J.Calendar.jstatic_DAY_OF_MONTH()])
        l_hour = JR.call(l_calendar, :jm_get, [J.Calendar.jstatic_HOUR()])
        l_minute = JR.call(l_calendar, :jm_get, [J.Calendar.jstatic_MINUTE()])
        l_second = JR.call(l_calendar, :jm_get, [J.Calendar.jstatic_SECOND()])
        JR.call(l_calendar, :jm_setTimeInMillis, [JR.int64(JR.call(l_calendar, :jm_getTimeInMillis, []) + l_totalTime)])
        l_yearDelta = JR.call(l_calendar, :jm_get, [J.Calendar.jstatic_YEAR()])
        l_monthDelta = JR.call(l_calendar, :jm_get, [J.Calendar.jstatic_MONTH()])
        l_dayDelta = JR.call(l_calendar, :jm_get, [J.Calendar.jstatic_DAY_OF_MONTH()])
        l_hourDelta = JR.call(l_calendar, :jm_get, [J.Calendar.jstatic_HOUR()])
        l_minuteDelta = JR.call(l_calendar, :jm_get, [J.Calendar.jstatic_MINUTE()])
        l_secondDelta = JR.call(l_calendar, :jm_get, [J.Calendar.jstatic_SECOND()])
        JR.call(l_hashMap, :jm_put, [DownloadItemData.jstatic_VALID_TIME_YEARS(), JR.int32(l_yearDelta - l_year)])
        JR.call(l_hashMap, :jm_put, [DownloadItemData.jstatic_VALID_TIME_MONTHS(), JR.int32(l_monthDelta - l_month)])
        JR.call(l_hashMap, :jm_put, [DownloadItemData.jstatic_VALID_TIME_DAYS(), JR.int32(l_dayDelta - l_day)])
        JR.call(l_hashMap, :jm_put, [DownloadItemData.jstatic_VALID_TIME_HOURS(), JR.int32(l_hourDelta - l_hour)])
        JR.call(l_hashMap, :jm_put, [DownloadItemData.jstatic_VALID_TIME_MINUTES(), JR.int32(l_minuteDelta - l_minute)])
        JR.call(l_hashMap, :jm_put, [DownloadItemData.jstatic_VALID_TIME_SECONDS(), JR.int32(l_secondDelta - l_second)])
        l_keySet = JR.call(l_hashMap, :jm_keySet, [])
        l_node = JR.call(p_document, :jm_createElement, [DownloadItemData.jstatic_NAME()])
        l_stringUtil = StringUtil.jm_getInstance()
        l_nameArray = JR.call(l_keySet, :jm_toArray, [])
        l_size = JR.alength(l_nameArray)
        (jloop_n73259 = fn jloop_n73259, l_index ->
          if (l_index < l_size) do
            l_name = JR.aget(l_nameArray, l_index)
            JR.lset(f, :value, JR.call(l_hashMap, :jm_get, [l_name]))
            JR.lset(f, :value, JR.call(l_stringUtil, :jm_getNonNull, [JR.lget(f, :value)]))
            JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNameValueNodes(p_document, l_name, JR.lget(f, :value))])
            jloop_n73259.(jloop_n73259, JR.int32(l_index + 1))
          end
        end
        jloop_n73259.(jloop_n73259, 0))
        throw({:jreturn, l_node})
    end)
  end


  def jm_toXmlDoc(this) do
    _ = this
    nil
  end


  def jm_view(this) do
    _ = this
    nil
  end
end


