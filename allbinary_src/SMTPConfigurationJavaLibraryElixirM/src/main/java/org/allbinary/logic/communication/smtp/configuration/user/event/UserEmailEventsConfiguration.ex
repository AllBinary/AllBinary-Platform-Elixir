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

defmodule UserEmailEventsConfiguration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [UserEmailEventsConfigurationInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addUserEmailEventConfiguration), do: UserEmailEventConfigurationInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :emailEventHashMap, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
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
        __MODULE__.jm_init(this)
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
        __MODULE__.jm_init(this)
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :emailEventHashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), this, " Constructor"])
        end
    end)
  end


  def jm_getEventConfigurationHashMap(this) do
    _ = this
    JR.get(this, :emailEventHashMap)
  end


  def jm_addUserEmailEventConfiguration(this, p_userEmailEventConfigurationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Adding: " <> JR.str(JR.call(p_userEmailEventConfigurationInterface, :jm_log, [])), this, "addUserEmailEventConfiguration"])
        end
        JR.call(JR.get(this, :emailEventHashMap), :jm_put, [JR.call(p_userEmailEventConfigurationInterface, :jm_getName, []), p_userEmailEventConfigurationInterface])
    end)
  end


  def jm_getEventListener(this, p_abeClientInformation, p_userEmailEventNameData, p_userInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_userEmailEventConfigurationInterface = JR.call(JR.get(this, :emailEventHashMap), :jm_get, [JR.call(p_userEmailEventNameData, :jm_toString, [])])
        throw({:jreturn, UserEmailEventListenerFactory.jm_getInstance(p_abeClientInformation, l_userEmailEventConfigurationInterface, p_userInterface)})
    end)
  end
end


