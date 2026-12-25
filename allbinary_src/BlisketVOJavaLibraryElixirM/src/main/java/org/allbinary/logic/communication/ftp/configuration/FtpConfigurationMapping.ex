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

defmodule FtpConfigurationMapping do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TableMappingInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :ftpConfigurationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_ftpConfigurationInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_ftpConfigurationInterface)
    this
  end

  def jinit(this, p_ftpConfigurationInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :ftpConfigurationInterface, p_ftpConfigurationInterface)
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [FtpConfigurationData.jstatic_SERVER(), JR.call(JR.get(this, :ftpConfigurationInterface), :jm_getServer, [])])
        JR.call(l_hashMap, :jm_put, [FtpConfigurationData.jstatic_USERNAME(), JR.call(JR.get(this, :ftpConfigurationInterface), :jm_getUserName, [])])
        JR.call(l_hashMap, :jm_put, [FtpConfigurationData.jstatic_PASSWORD(), JR.call(JR.get(this, :ftpConfigurationInterface), :jm_getPassword, [])])
        JR.call(l_hashMap, :jm_put, [FtpConfigurationData.jstatic_PATH(), JR.call(JR.get(this, :ftpConfigurationInterface), :jm_getPath, [])])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_getKey(this) do
    _ = this
    FtpConfigurationData.jstatic_NAME()
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vector = BasicArrayListD.jnew()
        JR.call(l_vector, :jm_add, [JR.call(JR.get(this, :ftpConfigurationInterface), :jm_getServer, [])])
        JR.call(l_vector, :jm_add, [JR.call(JR.get(this, :ftpConfigurationInterface), :jm_getUserName, [])])
        JR.call(l_vector, :jm_add, [JR.call(JR.get(this, :ftpConfigurationInterface), :jm_getPassword, [])])
        JR.call(l_vector, :jm_add, [JR.call(JR.get(this, :ftpConfigurationInterface), :jm_getPath, [])])
        throw({:jreturn, l_vector})
    end)
  end
end


