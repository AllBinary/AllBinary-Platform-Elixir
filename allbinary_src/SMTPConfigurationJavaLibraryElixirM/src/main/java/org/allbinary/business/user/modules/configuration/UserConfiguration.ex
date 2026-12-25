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
# package org.allbinary.business.user.modules.configuration

defmodule UserConfiguration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [UserConfigurationInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setUserEmailConfigurationInterface), do: UserEmailConfigurationInterface
  def jparam_type(:jm_setTimeCreated), do: TimeCreated
  def jparam_type(:jm_setTimeLastModified), do: TimeLastModified
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :userEmailConfigurationInterface, nil)
    JR.put(this, :timeCreated, nil)
    JR.put(this, :timeLastModified, nil)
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
        JR.rput(this, :userEmailConfigurationInterface, UserEmailConfiguration.jnew())
        JR.rput(this, :timeCreated, TimeCreated.jnew(0))
        JR.rput(this, :timeLastModified, TimeLastModified.jnew(0))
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
        JR.rput(this, :userEmailConfigurationInterface, UserEmailConfiguration.jnew(p_hashMap))
        JR.rput(this, :timeCreated, TimeCreated.jnew(JR.call(p_hashMap, :jm_get, [JR.get(EntryData.jm_getInstance(), :TIMECREATED)])))
        JR.rput(this, :timeLastModified, TimeLastModified.jnew(JR.call(p_hashMap, :jm_get, [JR.get(EntryData.jm_getInstance(), :LASTMODIFIED)])))
    end)
  end


  def jm_getUserEmailConfigurationInterface(this) do
    _ = this
    JR.get(this, :userEmailConfigurationInterface)
  end


  def jm_setUserEmailConfigurationInterface(this, p_userEmailConfigurationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :userEmailConfigurationInterface, p_userEmailConfigurationInterface)
    end)
  end


  def jm_getTimeCreated(this) do
    _ = this
    JR.get(this, :timeCreated)
  end


  def jm_getTimeLastModified(this) do
    _ = this
    JR.get(this, :timeLastModified)
  end


  def jm_setTimeCreated(this, p_timeCreated) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :timeCreated, p_timeCreated)
    end)
  end


  def jm_setTimeLastModified(this, p_timeLastModified) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :timeLastModified, p_timeLastModified)
    end)
  end
end


