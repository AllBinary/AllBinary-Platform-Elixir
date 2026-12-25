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
# package org.allbinary.business.init

defmodule LicenseInitInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setLicenseId), do: String
  def jparam_type(:jm_addServer), do: String
  def jparam_type(:jm_setServerList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :id, nil)
    JR.put(this, :serverVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :id, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :serverVector, BasicArrayListD.jnew())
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
        nil
    end)
  end


  def jm_getLicenseId(this) do
    _ = this
    JR.get(this, :id)
  end


  def jm_getServer(this, p_index) when is_integer(p_index) do
    _ = this
    JR.aget(JR.get(JR.get(this, :serverVector), :objectArray), p_index)
  end


  def jm_getNumberOfServers(this) do
    _ = this
    JR.call(JR.get(this, :serverVector), :jm_size, [])
  end


  def jm_setLicenseId(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :id, p_value)
    end)
  end


  def jm_clearServers(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :serverVector, BasicArrayListD.jnew())
    end)
  end


  def jm_setServer(this, p_value, p_index) when (is_binary(p_value) or is_nil(p_value)) and is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :serverVector), :jm_addAt, [p_index, p_value])
    end)
  end


  def jm_addServer(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :serverVector), :jm_add, [p_value])
    end)
  end


  def jm_getServerList(this) do
    _ = this
    JR.get(this, :serverVector)
  end


  def jm_setServerList(this, p_servers) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (DebugFactory.jm_getInstance() == NoDebug.jm_getInstance()) do
            JR.rput(this, :serverVector, p_servers)
        end
    end)
  end
end


