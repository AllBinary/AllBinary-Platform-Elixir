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
# package org.allbinary.logic.communication.log

defmodule Log do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logFormatUtil, nil)
    JR.put(this, :specialMessage, nil)
    JR.put(this, :anyType, nil)
    JR.put(this, :functionName, nil)
    JR.put(this, :exception, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logFormatUtil, LogFormatUtil.jm_getInstance())
        
        
        
        
    nil
  end


  def jnew(p_specialMessage, p_anyType, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_specialMessage, p_anyType, p_functionName, p_exception)
    this
  end

  def jinit(this, p_specialMessage, p_anyType, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :specialMessage, p_specialMessage)
        JR.rput(this, :anyType, p_anyType)
        JR.rput(this, :functionName, p_functionName)
        JR.rput(this, :exception, p_exception)
    end)
  end


  def jm_getSpecialMessage(this) do
    _ = this
    JR.get(this, :specialMessage)
  end


  def jm_getObject(this) do
    _ = this
    JR.get(this, :anyType)
  end


  def jm_getFunctionName(this) do
    _ = this
    JR.get(this, :functionName)
  end


  def jm_getThrowable(this) do
    _ = this
    JR.get(this, :exception)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :className, JR.get(CommonStrings.jm_getInstance(), :EMPTY))
        l_clazz = JR.class_name(JR.get(this, :anyType))
        if (JR.call(l_clazz, :jm_getName, []) != nil) do
            JR.lset(f, :className, JR.call(l_clazz, :jm_getName, []))
        end
        throw({:jreturn, JR.call(JR.get(this, :logFormatUtil), :jm_get, [JR.lget(f, :className), JR.get(this, :functionName), JR.get(this, :specialMessage), JR.get(this, :exception)])})
    end)
  end
end


