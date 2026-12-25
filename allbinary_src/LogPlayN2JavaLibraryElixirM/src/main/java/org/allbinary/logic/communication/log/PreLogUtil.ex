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
defmodule PreLogUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_put, 3), do: true
  def jstatic_method?(:jm_putOE, 4), do: true
  def jstatic_method?(:jm_putS, 3), do: true
  def jstatic_method?(:jm_putSE, 4), do: true
  def jstatic_method?(:jm_getClassName, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_LOG_SUCCESS(), do: "org.allbinary: "
  def jstatic_set_LOG_SUCCESS(value), do: JR.static_put(__MODULE__, :LOG_SUCCESS, value)

  def jdefaults(this) do
    _ = this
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


  def jm_put(p_specialMessage, p_anyType, p_functionName) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :className, PreLogUtil.jm_getClassName(p_anyType))
        if (JR.lget(f, :className) == nil) do
            JR.lset(f, :className, JR.get(CommonStrings.jm_getInstance(), :EMPTY))
        end
        JR.lset(f, :className, JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.lget(f, :className)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :FORWARD_SLASH)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_anyType])]), :jm_toString, []))
        l_message = JR.call(LogFormatUtil.jm_getInstance(), :jm_getS, [JR.lget(f, :className), p_functionName, p_specialMessage])
        JR.call(JR.call(PlayN.jm_getInstance(), :jm_log, []), :jm_debug, [JR.str(PreLogUtil.jstatic_LOG_SUCCESS()) <> JR.str(l_message)])
    end)
  end


  def jm_putOE(p_specialMessage, p_anyType, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :className, PreLogUtil.jm_getClassName(p_anyType))
        if (JR.lget(f, :className) == nil) do
            JR.lset(f, :className, JR.get(CommonStrings.jm_getInstance(), :EMPTY))
        end
        JR.lset(f, :className, JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.lget(f, :className)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :FORWARD_SLASH)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_anyType])]), :jm_toString, []))
        l_message = JR.call(LogFormatUtil.jm_getInstance(), :jm_get, [JR.lget(f, :className), p_functionName, p_specialMessage, p_exception])
        JR.call(JR.call(PlayN.jm_getInstance(), :jm_log, []), :jm_error, [JR.str(PreLogUtil.jstatic_LOG_SUCCESS()) <> JR.str(l_message), p_exception])
    end)
  end


  def jm_putS(p_specialMessage, p_className, p_functionName) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = nil
        l_message = JR.call(LogFormatUtil.jm_getInstance(), :jm_getS, [p_className, p_functionName, p_specialMessage])
        JR.call(JR.call(PlayN.jm_getInstance(), :jm_log, []), :jm_debug, [JR.str(PreLogUtil.jstatic_LOG_SUCCESS()) <> JR.str(l_message)])
    end)
  end


  def jm_putSE(p_specialMessage, p_className, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = nil
        l_message = JR.call(LogFormatUtil.jm_getInstance(), :jm_get, [p_className, p_functionName, p_specialMessage, p_exception])
        JR.call(JR.call(PlayN.jm_getInstance(), :jm_log, []), :jm_error, [JR.str(PreLogUtil.jstatic_LOG_SUCCESS()) <> JR.str(l_message), p_exception])
    end)
  end


  def jm_getClassName(p_anyType) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      throw({:jreturn, throw({:jexception, JR.exception("UnsupportedOperationException", "native method PreLogUtil.getClassName")})})
    end)
  end
end


