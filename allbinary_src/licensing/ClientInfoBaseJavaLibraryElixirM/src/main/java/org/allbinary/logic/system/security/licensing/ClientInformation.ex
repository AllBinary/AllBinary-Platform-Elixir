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
# package org.allbinary.logic.system.security.licensing

# This is the information sent to the license server
defmodule ClientInformation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AbeClientInformationInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isSameId), do: String
  def jparam_type(:jm_isLargerOrDifferentServerList), do: BasicArrayList
  def jparam_type(:jm_setOperatingSystemInterface), do: GenericOperatingSystem
  def jparam_type(:jm_setLicenseId), do: String
  def jparam_type(:jm_setLicenseServers), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :operatingSystemInterface, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :name, nil)
    JR.put(this, :shortName, nil)
    JR.put(this, :version, nil)
    JR.put(this, :specialName, nil)
    JR.put(this, :hardSale, false)
    JR.put(this, :licenseId, nil)
    JR.put(this, :licenseServers, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :operatingSystemInterface, NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        
        
        
        
        JR.put(this, :hardSale, true)
        JR.rput(this, :licenseId, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :licenseServers, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))
    nil
  end


  def jnew(p_name, p_version, p_specialName, p_shortName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_version) or is_nil(p_version)) and (is_binary(p_specialName) or is_nil(p_specialName)) and (is_binary(p_shortName) or is_nil(p_shortName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_version, p_specialName, p_shortName)
    this
  end

  def jinit(this, p_name, p_version, p_specialName, p_shortName) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_version) or is_nil(p_version)) and (is_binary(p_specialName) or is_nil(p_specialName)) and (is_binary(p_shortName) or is_nil(p_shortName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.rput(this, :version, p_version)
        JR.rput(this, :specialName, p_specialName)
        JR.rput(this, :shortName, JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [p_shortName]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_append, [p_version]), :jm_toString, []))
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getOperatingSystemInterface(this) do
    _ = this
    JR.get(this, :operatingSystemInterface)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getSpecialName(this) do
    _ = this
    JR.get(this, :specialName)
  end


  def jm_getVersion(this) do
    _ = this
    JR.get(this, :version)
  end


  def jm_getLicenseId(this) do
    _ = this
    JR.get(this, :licenseId)
  end


  def jm_getLicenseServers(this) do
    _ = this
    JR.get(this, :licenseServers)
  end


  def jm_getLicenseServer(this, p_index) when is_integer(p_index) do
    _ = this
    JR.aget(JR.get(JR.get(this, :licenseServers), :objectArray), p_index)
  end


  def jm_getNumberOfLicenseServers(this) do
    _ = this
    JR.call(JR.get(this, :licenseServers), :jm_size, [])
  end


  def jm_toHashtable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_abeClientInformationData = AbeClientInformationData.jm_getInstance()
        l_genericOperatingSystem = JR.call(this, :jm_getOperatingSystemInterface, [])
        l_clientInfoHashtable = JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, [])
        JR.call(l_clientInfoHashtable, :jm_put, [JR.get(l_abeClientInformationData, :NAME), JR.get(this, :name)])
        JR.call(l_clientInfoHashtable, :jm_put, [JR.get(l_abeClientInformationData, :VERSION), JR.get(this, :version)])
        JR.call(l_clientInfoHashtable, :jm_put, [JR.get(l_abeClientInformationData, :SPECIALNAME), JR.get(this, :specialName)])
        JR.call(l_clientInfoHashtable, :jm_put, [JR.get(l_abeClientInformationData, :LICENSEID), JR.call(this, :jm_getLicenseId, [])])
        JR.call(l_clientInfoHashtable, :jm_put, [JR.get(l_abeClientInformationData, :OSNAME), JR.call(l_genericOperatingSystem, :jm_getName, [])])
        JR.call(l_clientInfoHashtable, :jm_put, [JR.get(l_abeClientInformationData, :OSARCH), JR.call(l_genericOperatingSystem, :jm_getArch, [])])
        JR.call(l_clientInfoHashtable, :jm_put, [JR.get(l_abeClientInformationData, :OSVERSION), JR.call(l_genericOperatingSystem, :jm_getVersion, [])])
        JR.call(l_clientInfoHashtable, :jm_put, [JR.get(l_abeClientInformationData, :OS), JR.call(l_genericOperatingSystem, :jm_toString, [])])
        l_hardwareInterface = JR.call(SystemHardwareFactory.jm_getInstance(), :jm_getInstance, [l_genericOperatingSystem])
        l_hardwareString = JR.call(l_hardwareInterface, :jm_toString, [])
        JR.call(l_clientInfoHashtable, :jm_put, [JR.get(l_abeClientInformationData, :HARDWARE), l_hardwareString])
        throw({:jreturn, l_clientInfoHashtable})
    end)
  end


  def jm_isSameId(this, p_alicenseId) when (is_binary(p_alicenseId) or is_nil(p_alicenseId)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.call(this, :jm_getLicenseId, []), p_alicenseId]) == 0) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isLargerOrDifferentServerList(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.int32(JR.call(p_list, :jm_size, []) - 1)
        l_currentSize = JR.int32(JR.call(JR.get(this, :licenseServers), :jm_size, []) - 1)
        if (l_size > l_currentSize) do
            throw({:jreturn, true})
        end
        (jloop_n90085 = fn jloop_n90085, l_index ->
          if (l_index >= 0) do
            l_newServerName = JR.aget(JR.get(p_list, :objectArray), l_index)
            (jloop_n90167 = fn jloop_n90167, l_index2 ->
              if (l_index2 >= 0) do
                l_nextOldServerName = JR.aget(JR.get(JR.get(this, :licenseServers), :objectArray), l_index)
                if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [l_newServerName, l_nextOldServerName]) != 0) do
                    throw({:jreturn, true})
                end
                jloop_n90167.(jloop_n90167, JR.int32(l_index2 - 1))
              end
            end
            jloop_n90167.(jloop_n90167, l_currentSize))
            jloop_n90085.(jloop_n90085, JR.int32(l_index - 1))
          end
        end
        jloop_n90085.(jloop_n90085, l_size))
        throw({:jreturn, false})
    end)
  end


  def jm_setHardSale(this, p_hardSale) when is_boolean(p_hardSale) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :hardSale, p_hardSale)
    end)
  end


  def jm_isHardSale(this) do
    _ = this
    JR.get(this, :hardSale)
  end


  def jm_setOperatingSystemInterface(this, p_operatingSystemInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :operatingSystemInterface, p_operatingSystemInterface)
    end)
  end


  def jm_setLicenseId(this, p_licenseId) when (is_binary(p_licenseId) or is_nil(p_licenseId)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :licenseId, p_licenseId)
    end)
  end


  def jm_setLicenseServers(this, p_licenseServers) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :licenseServers, p_licenseServers)
    end)
  end


  def jm_toShortString(this) do
    _ = this
    JR.get(this, :shortName)
  end
end


