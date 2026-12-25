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

defmodule DownloadableItem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :id, nil)
    JR.put(this, :basicItemId, nil)
    JR.put(this, :enabled, nil)
    JR.put(this, :system, nil)
    JR.put(this, :platform, nil)
    JR.put(this, :specialName, nil)
    JR.put(this, :version, nil)
    JR.put(this, :changes, nil)
    JR.put(this, :licenseFile, nil)
    JR.put(this, :file, nil)
    JR.put(this, :size, nil)
    JR.put(this, :validTime, nil)
    JR.put(this, :retries, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_id) when (is_binary(p_id) or is_nil(p_id)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_id)
    this
  end

  def jnew(p_hashMap) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap)
    this
  end

  def jinit(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_EMPTY_STRING = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
        JR.rput(this, :id, JR.call(ProductIdGenerator.jnew(), :jm_getNext, []))
        JR.rput(this, :basicItemId, p_id)
        JR.rput(this, :enabled, JR.get(EntryData.jm_getInstance(), :YES))
        JR.rput(this, :system, "Java")
        JR.rput(this, :platform, "Android")
        JR.rput(this, :specialName, l_EMPTY_STRING)
        JR.rput(this, :version, l_EMPTY_STRING)
        JR.rput(this, :changes, l_EMPTY_STRING)
        JR.rput(this, :licenseFile, l_EMPTY_STRING)
        JR.rput(this, :file, l_EMPTY_STRING)
        JR.rput(this, :size, 0)
        JR.rput(this, :validTime, 0)
        JR.rput(this, :retries, l_EMPTY_STRING)
    end)
  end

  def jinit(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :id, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_ID()]))
        JR.rput(this, :basicItemId, JR.call(p_hashMap, :jm_get, [JR.get(BasicItemData.jm_getInstance(), :ID)]))
        JR.rput(this, :enabled, JR.call(p_hashMap, :jm_get, [JR.get(EntryData.jm_getInstance(), :ENABLE)]))
        JR.rput(this, :system, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_SYSTEM()]))
        JR.rput(this, :platform, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_PLATFORM()]))
        JR.rput(this, :specialName, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_SPECIAL_NAME()]))
        JR.rput(this, :version, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_VERSION()]))
        JR.rput(this, :changes, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_CHANGES()]))
        JR.rput(this, :licenseFile, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_LICENSE_FILE()]))
        JR.rput(this, :file, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_FILE()]))
        l_value = JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_SIZE()])
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_value]) do
            JR.rput(this, :size, l_value)
        else
            JR.rput(this, :size, 0)
        end
        l_validTime = JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_VALID_TIME()])
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_validTime]) do
            JR.rput(this, :validTime, l_validTime)
        else
            l_totalYears = JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_VALID_TIME_YEARS()])
            l_totalMonths = JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_VALID_TIME_MONTHS()])
            l_totalDays = JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_VALID_TIME_DAYS()])
            l_totalHours = JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_VALID_TIME_HOURS()])
            l_totalMinutes = JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_VALID_TIME_MINUTES()])
            l_totalSeconds = JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_VALID_TIME_SECONDS()])
            l_totalTime = JR.call(TimeUtil.jm_getInstance(), :jm_getTotalTime, [l_totalYears, l_totalMonths, l_totalDays, l_totalHours, l_totalMinutes, l_totalSeconds])
            JR.rput(this, :validTime, l_totalTime)
        end
        JR.rput(this, :retries, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_RETRIES()]))
    end)
  end
  def jctors_1(), do: [{:jctor_N70909, [String]}, {:jctor_N71438, [J.HashMap]}]


  def jctor_N70909(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_EMPTY_STRING = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
        JR.rput(this, :id, JR.call(ProductIdGenerator.jnew(), :jm_getNext, []))
        JR.rput(this, :basicItemId, p_id)
        JR.rput(this, :enabled, JR.get(EntryData.jm_getInstance(), :YES))
        JR.rput(this, :system, "Java")
        JR.rput(this, :platform, "Android")
        JR.rput(this, :specialName, l_EMPTY_STRING)
        JR.rput(this, :version, l_EMPTY_STRING)
        JR.rput(this, :changes, l_EMPTY_STRING)
        JR.rput(this, :licenseFile, l_EMPTY_STRING)
        JR.rput(this, :file, l_EMPTY_STRING)
        JR.rput(this, :size, 0)
        JR.rput(this, :validTime, 0)
        JR.rput(this, :retries, l_EMPTY_STRING)
    end)
  end

  def jctor_N71438(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :id, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_ID()]))
        JR.rput(this, :basicItemId, JR.call(p_hashMap, :jm_get, [JR.get(BasicItemData.jm_getInstance(), :ID)]))
        JR.rput(this, :enabled, JR.call(p_hashMap, :jm_get, [JR.get(EntryData.jm_getInstance(), :ENABLE)]))
        JR.rput(this, :system, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_SYSTEM()]))
        JR.rput(this, :platform, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_PLATFORM()]))
        JR.rput(this, :specialName, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_SPECIAL_NAME()]))
        JR.rput(this, :version, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_VERSION()]))
        JR.rput(this, :changes, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_CHANGES()]))
        JR.rput(this, :licenseFile, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_LICENSE_FILE()]))
        JR.rput(this, :file, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_FILE()]))
        l_value = JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_SIZE()])
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_value]) do
            JR.rput(this, :size, l_value)
        else
            JR.rput(this, :size, 0)
        end
        l_validTime = JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_VALID_TIME()])
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_validTime]) do
            JR.rput(this, :validTime, l_validTime)
        else
            l_totalYears = JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_VALID_TIME_YEARS()])
            l_totalMonths = JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_VALID_TIME_MONTHS()])
            l_totalDays = JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_VALID_TIME_DAYS()])
            l_totalHours = JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_VALID_TIME_HOURS()])
            l_totalMinutes = JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_VALID_TIME_MINUTES()])
            l_totalSeconds = JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_VALID_TIME_SECONDS()])
            l_totalTime = JR.call(TimeUtil.jm_getInstance(), :jm_getTotalTime, [l_totalYears, l_totalMonths, l_totalDays, l_totalHours, l_totalMinutes, l_totalSeconds])
            JR.rput(this, :validTime, l_totalTime)
        end
        JR.rput(this, :retries, JR.call(p_hashMap, :jm_get, [DownloadItemData.jstatic_RETRIES()]))
    end)
  end



  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_calendar = J.Calendar.jm_getInstance()
        l_time = JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, [])
        l_values = BasicArrayListD.jnew()
        JR.call(l_values, :jm_add, [JR.implicit(this, __MODULE__, :jm_getId, [])])
        JR.call(l_values, :jm_add, [JR.get(this, :basicItemId)])
        JR.call(l_values, :jm_add, [JR.get(this, :enabled)])
        JR.call(l_values, :jm_add, [JR.call(this, :jm_getSpecialName, [])])
        JR.call(l_values, :jm_add, [JR.call(this, :jm_getVersion, [])])
        JR.call(l_values, :jm_add, [JR.call(this, :jm_getChanges, [])])
        JR.call(l_values, :jm_add, [JR.call(this, :jm_getSystem, [])])
        JR.call(l_values, :jm_add, [JR.call(this, :jm_getPlatform, [])])
        JR.call(l_values, :jm_add, [JR.call(this, :jm_getLicenseFile, [])])
        JR.call(l_values, :jm_add, [JR.call(this, :jm_getFile, [])])
        JR.call(l_values, :jm_add, [JR.call(JR.call(this, :jm_getSize, []), :jm_toString, [])])
        JR.call(l_values, :jm_add, [JR.call(JR.call(this, :jm_getValidTime, []), :jm_toString, [])])
        JR.call(l_values, :jm_add, [JR.call(this, :jm_getRetries, [])])
        JR.call(l_values, :jm_add, [l_time])
        JR.call(l_values, :jm_add, [l_time])
        throw({:jreturn, l_values})
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_values = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_values, :jm_put, [DownloadItemData.jstatic_ID(), JR.call(this, :jm_getId, [])])
        JR.call(l_values, :jm_put, [JR.get(BasicItemData.jm_getInstance(), :ID), JR.get(this, :basicItemId)])
        JR.call(l_values, :jm_put, [JR.get(EntryData.jm_getInstance(), :ENABLE), JR.get(this, :enabled)])
        JR.call(l_values, :jm_put, [DownloadItemData.jstatic_SYSTEM(), JR.call(this, :jm_getSystem, [])])
        JR.call(l_values, :jm_put, [DownloadItemData.jstatic_PLATFORM(), JR.call(this, :jm_getPlatform, [])])
        JR.call(l_values, :jm_put, [DownloadItemData.jstatic_SPECIAL_NAME(), JR.call(this, :jm_getSpecialName, [])])
        JR.call(l_values, :jm_put, [DownloadItemData.jstatic_VERSION(), JR.call(this, :jm_getVersion, [])])
        JR.call(l_values, :jm_put, [DownloadItemData.jstatic_CHANGES(), JR.call(this, :jm_getChanges, [])])
        JR.call(l_values, :jm_put, [DownloadItemData.jstatic_LICENSE_FILE(), JR.call(this, :jm_getLicenseFile, [])])
        JR.call(l_values, :jm_put, [DownloadItemData.jstatic_FILE(), JR.call(this, :jm_getFile, [])])
        JR.call(l_values, :jm_put, [DownloadItemData.jstatic_SIZE(), JR.call(JR.call(this, :jm_getSize, []), :jm_toString, [])])
        JR.call(l_values, :jm_put, [DownloadItemData.jstatic_VALID_TIME(), JR.call(JR.call(this, :jm_getValidTime, []), :jm_toString, [])])
        JR.call(l_values, :jm_put, [DownloadItemData.jstatic_RETRIES(), JR.call(this, :jm_getRetries, [])])
        l_calendar = J.Calendar.jm_getInstance()
        l_time = JR.new_string(JR.call(JR.call(l_calendar, :jm_getTimeInMillis, []), :jm_toString, []))
        JR.call(l_values, :jm_put, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED), l_time])
        throw({:jreturn, l_values})
    end)
  end


  def jm_getId(this) do
    _ = this
    JR.get(this, :id)
  end


  def jm_getSystem(this) do
    _ = this
    JR.get(this, :system)
  end


  def jm_getPlatform(this) do
    _ = this
    JR.get(this, :platform)
  end


  def jm_getSpecialName(this) do
    _ = this
    JR.get(this, :specialName)
  end


  def jm_getVersion(this) do
    _ = this
    JR.get(this, :version)
  end


  def jm_getChanges(this) do
    _ = this
    JR.get(this, :changes)
  end


  def jm_getLicenseFile(this) do
    _ = this
    JR.get(this, :licenseFile)
  end


  def jm_getFile(this) do
    _ = this
    JR.get(this, :file)
  end


  def jm_getSize(this) do
    _ = this
    JR.get(this, :size)
  end


  def jm_getValidTime(this) do
    _ = this
    JR.get(this, :validTime)
  end


  def jm_getRetries(this) do
    _ = this
    JR.get(this, :retries)
  end
end


