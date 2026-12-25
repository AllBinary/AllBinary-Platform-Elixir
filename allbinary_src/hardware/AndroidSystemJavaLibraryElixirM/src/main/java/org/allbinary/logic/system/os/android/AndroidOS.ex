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
# package org.allbinary.logic.system.os.android

defmodule AndroidOS do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GenericOperatingSystem
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :stringBuffer, nil)
    JR.put(this, :DEVICE_ID, nil)
    JR.put(this, :DEVICE_SOFTWARE_VERSION, nil)
    JR.put(this, :LINE_1_NUMBER, nil)
    JR.put(this, :OUYA, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :stringBuffer, StringMaker.jnew())
        JR.rput(this, :DEVICE_ID, "DeviceId")
        JR.rput(this, :DEVICE_SOFTWARE_VERSION, "DeviceSoftwareVersion")
        JR.rput(this, :LINE_1_NUMBER, "Line1Number")
        JR.rput(this, :OUYA, "ouya")
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      GenericOperatingSystem.jinit(this)
      jinitfields(this)
        l_SDK_VERSION = JR.call(AndroidInfoFactory.jm_getInstance(), :jm_getVersion, [])
        if (l_SDK_VERSION > 10) do
            JR.rput(this, :scalable, true)
        end
        l_properties = AndroidSystemProperties.jm_getInstance()
        l_commonStrings = CommonSeps.jm_getInstance()
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(this, :DEVICE_ID)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.call(l_properties, :jm_getDeviceId, [])])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :SPACE)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(this, :DEVICE_SOFTWARE_VERSION)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.call(l_properties, :jm_getDeviceSoftwareVersion, [])])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :SPACE)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(this, :LINE_1_NUMBER)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.call(l_properties, :jm_getLine1Number, [])])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :SPACE)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, ["NetworkCountryIso"])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.call(l_properties, :jm_getNetworkCountryIso, [])])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :SPACE)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, ["NetworkOperator"])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.call(l_properties, :jm_getNetworkOperator, [])])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :SPACE)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, ["NetworkOperatorName"])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.call(l_properties, :jm_getNetworkOperatorName, [])])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :SPACE)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, ["NetworkType"])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(JR.get(this, :stringBuffer), :jm_appendint, [JR.call(l_properties, :jm_getNetworkType, [])])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :SPACE)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, ["PhoneType"])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(JR.get(this, :stringBuffer), :jm_appendint, [JR.call(l_properties, :jm_getPhoneType, [])])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :SPACE)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, ["SimCountryIso"])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.call(l_properties, :jm_getSimCountryIso, [])])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :SPACE)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, ["SimOperator"])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.call(l_properties, :jm_getSimOperator, [])])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :SPACE)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, ["SimOperatorName"])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.call(l_properties, :jm_getSimOperatorName, [])])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :SPACE)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, ["SimSerialNumber"])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.call(l_properties, :jm_getSimSerialNumber, [])])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :SPACE)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, ["SubscriberId"])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.call(l_properties, :jm_getSubscriberId, [])])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :SPACE)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, ["VoiceMailAlphaTag"])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.call(l_properties, :jm_getVoiceMailAlphaTag, [])])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :SPACE)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, ["VoiceMailNumber"])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.call(l_properties, :jm_getVoiceMailNumber, [])])
        JR.call(JR.get(this, :stringBuffer), :jm_append, [JR.get(l_commonStrings, :SPACE)])
    end)
  end


  def jm_isOverScan(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_properties = AndroidSystemProperties.jm_getInstance()
        if (JR.index_of(JR.call(JR.call(l_properties, :jm_getDevice, []), :jm_toLowerCase, []), JR.get(this, :OUYA)) >= 0) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_getOverScanXPercent(this) do
    _ = this
    90
  end


  def jm_getOverScanYPercent(this) do
    _ = this
    90
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_osBuffer = StringMaker.jnew()
        JR.call(l_osBuffer, :jm_append, [JR.scall(GenericOperatingSystem, :jm_toString, [this])])
        JR.call(l_osBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        JR.call(l_osBuffer, :jm_append, ["Other System Info: \n"])
        JR.call(l_osBuffer, :jm_append, [JR.call(JR.get(this, :stringBuffer), :jm_toString, [])])
        throw({:jreturn, JR.call(l_osBuffer, :jm_toString, [])})
    end)
  end
end


