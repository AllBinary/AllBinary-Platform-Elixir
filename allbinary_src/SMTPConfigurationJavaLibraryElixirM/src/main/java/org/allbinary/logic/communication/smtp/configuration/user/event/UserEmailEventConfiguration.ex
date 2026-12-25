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

defmodule UserEmailEventConfiguration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [UserEmailEventConfigurationInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setName), do: String
  def jparam_type(:jm_setEventListenerClassPath), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :name, nil)
    JR.put(this, :eventListenerClassPath, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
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
        JR.call(this, :jm_setName, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
        JR.call(this, :jm_setEventListenerClassPath, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["New", this, " Constructor"])
        end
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
        JR.call(this, :jm_setName, [JR.call(p_hashMap, :jm_get, [UserEmailEventConfigurationData.jstatic_NAME()])])
        JR.call(this, :jm_setEventListenerClassPath, [JR.call(p_hashMap, :jm_get, [UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH()])])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :EMAILLOGGING)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Log: " <> JR.str(JR.call(this, :jm_log, [])), this, " Constructor"])
        end
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_name)
    end)
  end


  def jm_getEventListenerClassPath(this) do
    _ = this
    JR.get(this, :eventListenerClassPath)
  end


  def jm_setEventListenerClassPath(this, p_eventListenerClassPath) when (is_binary(p_eventListenerClassPath) or is_nil(p_eventListenerClassPath)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :eventListenerClassPath, p_eventListenerClassPath)
    end)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, "\nUser Email Event Log Info:" <> "\nName: " <> JR.str(JR.call(this, :jm_getName, [])) <> "\nEventListenerClassPath: " <> JR.str(JR.call(this, :jm_getEventListenerClassPath, []))})
    end)
  end
end


