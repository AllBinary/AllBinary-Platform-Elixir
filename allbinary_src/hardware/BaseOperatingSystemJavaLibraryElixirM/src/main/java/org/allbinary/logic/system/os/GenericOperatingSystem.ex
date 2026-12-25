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
# package org.allbinary.logic.system.os

defmodule GenericOperatingSystem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [OperatingSystemInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :osName, nil)
    JR.put(this, :osArch, nil)
    JR.put(this, :osVersion, nil)
    JR.put(this, :characterSet, nil)
    JR.put(this, :scalable, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        JR.rput(this, :characterSet, CharacterSet.jnew())
        JR.put(this, :scalable, false)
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
      JObject.jinit(this)
      jinitfields(this)
        l_systemProperties = SystemProperties.jm_getInstance()
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        l_EMPTY_STRING = JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
        if JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.call(l_systemProperties, :jm_getName, [])]) do
            JR.rput(this, :osName, l_EMPTY_STRING)
        else
            JR.rput(this, :osName, JR.call(l_systemProperties, :jm_getName, []))
        end
        if JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.call(l_systemProperties, :jm_getArch, [])]) do
            JR.rput(this, :osArch, l_EMPTY_STRING)
        else
            JR.rput(this, :osArch, JR.call(l_systemProperties, :jm_getArch, []))
        end
        if JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.call(l_systemProperties, :jm_getVersion, [])]) do
            JR.rput(this, :osVersion, l_EMPTY_STRING)
        else
            JR.rput(this, :osVersion, JR.call(l_systemProperties, :jm_getVersion, []))
        end
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :osName)
  end


  def jm_getVersion(this) do
    _ = this
    JR.get(this, :osVersion)
  end


  def jm_getArch(this) do
    _ = this
    JR.get(this, :osArch)
  end


  def jm_getCharacterSet(this) do
    _ = this
    JR.get(this, :characterSet)
  end


  def jm_isOverScan(this) do
    _ = this
    false
  end


  def jm_getOverScanXPercent(this) do
    _ = this
    100
  end


  def jm_getOverScanYPercent(this) do
    _ = this
    100
  end


  def jm_isScalable(this) do
    _ = this
    JR.get(this, :scalable)
  end


  def jm_isAutoHide(this) do
    _ = this
    false
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_NEW_LINE = JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)
        l_osBuffer = StringMaker.jnew()
        JR.call(l_osBuffer, :jm_append, ["Operating System Info: \n"])
        JR.call(l_osBuffer, :jm_append, [JR.call(this, :jm_getName, [])])
        JR.call(l_osBuffer, :jm_append, [l_NEW_LINE])
        JR.call(l_osBuffer, :jm_append, [JR.call(this, :jm_getArch, [])])
        JR.call(l_osBuffer, :jm_append, [l_NEW_LINE])
        JR.call(l_osBuffer, :jm_append, [JR.call(this, :jm_getVersion, [])])
        JR.call(l_osBuffer, :jm_append, [l_NEW_LINE])
        JR.call(l_osBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.call(this, :jm_getCharacterSet, [])])])
        JR.call(l_osBuffer, :jm_append, [l_NEW_LINE])
        throw({:jreturn, JR.call(l_osBuffer, :jm_toString, [])})
    end)
  end
end


