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
# package org.allbinary.logic.communication.ftp.configuration

defmodule FtpConfiguration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [FtpConfigurationInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setServer), do: String
  def jparam_type(:jm_setPath), do: String
  def jparam_type(:jm_setUserName), do: String
  def jparam_type(:jm_setPassword), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :ftpServer, nil)
    JR.put(this, :ftpPath, nil)
    JR.put(this, :ftpUserName, nil)
    JR.put(this, :ftpPassword, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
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


  def jnew(p_hashMap) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashMap)
    this
  end

  def jinit(this, p_hashMap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :ftpServer, JR.call(p_hashMap, :jm_get, [FtpConfigurationData.jstatic_SERVER()]))
        JR.rput(this, :ftpPath, JR.call(p_hashMap, :jm_get, [FtpConfigurationData.jstatic_PATH()]))
        JR.rput(this, :ftpUserName, JR.call(p_hashMap, :jm_get, [FtpConfigurationData.jstatic_USERNAME()]))
        JR.rput(this, :ftpPassword, JR.call(p_hashMap, :jm_get, [FtpConfigurationData.jstatic_PASSWORD()]))
    end)
  end


  def jm_getServer(this) do
    _ = this
    JR.get(this, :ftpServer)
  end


  def jm_getPath(this) do
    _ = this
    JR.get(this, :ftpPath)
  end


  def jm_getUserName(this) do
    _ = this
    JR.get(this, :ftpUserName)
  end


  def jm_getPassword(this) do
    _ = this
    JR.get(this, :ftpPassword)
  end


  def jm_setServer(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :ftpServer, p_value)
    end)
  end


  def jm_setPath(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :ftpPath, p_value)
    end)
  end


  def jm_setUserName(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :ftpUserName, p_value)
    end)
  end


  def jm_setPassword(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :ftpPassword, p_value)
    end)
  end
end


