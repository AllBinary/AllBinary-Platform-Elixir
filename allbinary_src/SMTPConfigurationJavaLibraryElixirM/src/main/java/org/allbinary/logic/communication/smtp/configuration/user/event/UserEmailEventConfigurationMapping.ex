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
# package org.allbinary.logic.communication.smtp.configuration.user.event

defmodule UserEmailEventConfigurationMapping do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TableMappingInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :userEmailEventConfigurationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_userEmailEventConfigurationInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_userEmailEventConfigurationInterface)
    this
  end

  def jinit(this, p_userEmailEventConfigurationInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :userEmailEventConfigurationInterface, p_userEmailEventConfigurationInterface)
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [UserEmailEventConfigurationData.jstatic_NAME(), JR.call(JR.get(this, :userEmailEventConfigurationInterface), :jm_getName, [])])
        JR.call(l_hashMap, :jm_put, [UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH(), JR.call(JR.get(this, :userEmailEventConfigurationInterface), :jm_getEventListenerClassPath, [])])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_getKey(this) do
    _ = this
    UserEmailEventConfigurationData.jstatic_NAME()
  end


  def jm_toVector(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vector = BasicArrayListD.jnew()
        JR.call(l_vector, :jm_add, [JR.call(JR.get(this, :userEmailEventConfigurationInterface), :jm_getName, [])])
        JR.call(l_vector, :jm_add, [JR.call(JR.get(this, :userEmailEventConfigurationInterface), :jm_getEventListenerClassPath, [])])
        throw({:jreturn, l_vector})
    end)
  end
end


