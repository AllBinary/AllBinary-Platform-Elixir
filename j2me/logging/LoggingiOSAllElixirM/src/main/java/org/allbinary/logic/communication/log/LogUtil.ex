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
def jstatic_LOG_SUCCESS(), do: "org.allbinary: "
  def jstatic_set_LOG_SUCCESS(value), do: JR.static_put(__MODULE__, :LOG_SUCCESS, value)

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
    JR.put(this, :logFormatUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logFormatUtil, LogFormatUtil.jm_getInstance())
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
      f = JR.frame()
      _ = f
        JR.lset(f, :className, JR.get(CommonStrings.jm_getInstance(), :EMPTY))
        if (JR.class_name(p_anyType) != nil) do
            JR.lset(f, :className, JR.new_string(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.class_name(p_anyType)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COLON)]), :jm_append, [J.Integer.jm_toHexString(JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [p_anyType]))]), :jm_toString, [])))
        end
        l_message = JR.call(JR.get(this, :logFormatUtil), :jm_getS, [JR.lget(f, :className), p_functionName, p_specialMessage])
        IO.write(JR.str(LogUtil.jstatic_LOG_SUCCESS()))
        IO.puts(JR.str(l_message))
    end)
  end


  def jm_putFS(this, p_specialMessage, p_className, p_functionName) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :className, p_className)
        JR.lset(f, :className, JR.new_string(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.lget(f, :className)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COLON)]), :jm_append, [J.Integer.jm_toHexString(JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [JR.get(this, :anyType)]))]), :jm_toString, [])))
        l_message = JR.call(JR.get(this, :logFormatUtil), :jm_getS, [JR.lget(f, :className), p_functionName, p_specialMessage])
        IO.write(JR.str(LogUtil.jstatic_LOG_SUCCESS()))
        IO.puts(JR.str(l_message))
    end)
  end


  def jm_put(this, p_specialMessage, p_anyType, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :className, JR.get(CommonStrings.jm_getInstance(), :EMPTY))
        if (JR.class_name(p_anyType) != nil) do
            JR.lset(f, :className, JR.new_string(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.class_name(p_anyType)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COLON)]), :jm_append, [J.Integer.jm_toHexString(JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [p_anyType]))]), :jm_toString, [])))
        end
        l_message = JR.call(JR.get(this, :logFormatUtil), :jm_get, [JR.lget(f, :className), p_functionName, p_specialMessage, p_exception])
        IO.write(JR.str(LogUtil.jstatic_LOG_SUCCESS()))
        IO.puts(JR.str(l_message))
    end)
  end
end


