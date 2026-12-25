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

#ActualPlatform
defmodule LogUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_putL), do: Log
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LogUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonSeps, nil)
    JR.put(this, :logFormatUtil, nil)
    JR.put(this, :LABEL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :logFormatUtil, LogFormatUtil.jm_getInstance())
        JR.rput(this, :LABEL, "org.allbinary")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    LogUtil.jstatic_instance()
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


  def jm_putL(this, p_log) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_specialMessage = JR.call(p_log, :jm_getSpecialMessage, [])
        l_anyType = JR.call(p_log, :jm_getObject, [])
        l_functionName = JR.call(p_log, :jm_getFunctionName, [])
        l_exception = JR.call(p_log, :jm_getThrowable, [])
        JR.call(this, :jm_put, [l_specialMessage, l_anyType, l_functionName, l_exception])
    end)
  end


  def jm_putF(this, p_specialMessage, p_anyType, p_functionName) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_put, [p_specialMessage, p_anyType, p_functionName, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)])
    end)
  end


  def jm_putFS(this, p_specialMessage, p_string, p_functionName) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_string) or is_nil(p_string)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_putS, [p_specialMessage, p_string, p_functionName, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)])
    end)
  end


  def jm_put(this, p_specialMessage, p_anyType, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :className, JR.get(this, :LABEL))
        JR.lset(f, :className, JR.new_string(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.class_name(p_anyType)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :COLON)]), :jm_append, [J.Integer.jm_toHexString(JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [p_anyType]))]), :jm_toString, [])))
        l_message = JR.call(JR.get(this, :logFormatUtil), :jm_get, [JR.lget(f, :className), p_functionName, p_specialMessage, p_exception])
        Log.jm_i(JR.get(this, :LABEL), l_message)
    end)
  end


  def jm_putS(this, p_specialMessage, p_string, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_string) or is_nil(p_string)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :className, JR.get(this, :LABEL))
        JR.lset(f, :className, JR.new_string(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [p_string]), :jm_append, [JR.get(JR.get(this, :commonSeps), :COLON)]), :jm_append, [J.Integer.jm_toHexString(JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [p_string]))]), :jm_toString, [])))
        l_message = JR.call(JR.get(this, :logFormatUtil), :jm_get, [JR.lget(f, :className), p_functionName, p_specialMessage, p_exception])
        Log.jm_i(JR.get(this, :LABEL), l_message)
    end)
  end
end


