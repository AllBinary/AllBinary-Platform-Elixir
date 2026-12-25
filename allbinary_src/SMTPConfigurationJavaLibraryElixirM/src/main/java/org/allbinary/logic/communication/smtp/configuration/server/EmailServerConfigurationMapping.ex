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
# package org.allbinary.logic.communication.smtp.configuration.server

defmodule EmailServerConfigurationMapping do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TableMappingInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :emailServerConfigurationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_emailServerConfigurationInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_emailServerConfigurationInterface)
    this
  end

  def jinit(this, p_emailServerConfigurationInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :emailServerConfigurationInterface, p_emailServerConfigurationInterface)
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [EmailServerConfigurationData.jstatic_SERVER(), JR.call(JR.get(this, :emailServerConfigurationInterface), :jm_getSmtpServer, [])])
        JR.call(l_hashMap, :jm_put, [EmailServerConfigurationData.jstatic_ACCOUNT(), JR.call(JR.get(this, :emailServerConfigurationInterface), :jm_getAccountName, [])])
        JR.call(l_hashMap, :jm_put, [EmailServerConfigurationData.jstatic_PASSWORD(), JR.call(JR.get(this, :emailServerConfigurationInterface), :jm_getPassword, [])])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_getKey(this) do
    _ = this
    EmailServerConfigurationData.jstatic_NAME()
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vector = BasicArrayListD.jnew()
        JR.call(l_vector, :jm_add, [JR.call(JR.get(this, :emailServerConfigurationInterface), :jm_getSmtpServer, [])])
        throw({:jreturn, l_vector})
    end)
  end
end


