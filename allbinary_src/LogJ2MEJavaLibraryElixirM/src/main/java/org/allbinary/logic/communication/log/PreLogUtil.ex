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

  def jsuper(), do: JObject
  def jstatic_method?(:jm_put, 3), do: true
  def jstatic_method?(:jm_putOE, 4), do: true
  def jstatic_method?(:jm_putS, 3), do: true
  def jstatic_method?(:jm_putSE, 4), do: true
  def jstatic_method?(:jm_getClassName, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_LOG_SUCCESS(), do: JR.static_get(__MODULE__, :LOG_SUCCESS, fn -> "org.allbinary: " end)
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
      _ = nil
        PreLogUtil.jm_putOE(p_specialMessage, p_anyType, p_functionName, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
    end)
  end


  def jm_putOE(p_specialMessage, p_anyType, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :className, JR.get(CommonStrings.jm_getInstance(), :EMPTY))
        if (JR.class_name(p_anyType) != nil) do
            JR.lset(f, :className, JR.new_string(JR.class_name(p_anyType)))
        end
        l_message = JR.call(LogFormatUtil.jm_getInstance(), :jm_get, [JR.lget(f, :className), p_functionName, p_specialMessage, p_exception])
        IO.puts(JR.str(PreLogUtil.jstatic_LOG_SUCCESS()))
        IO.puts(JR.str(l_message))
    end)
  end


  def jm_putS(p_specialMessage, p_className, p_functionName) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = nil
        PreLogUtil.jm_putSE(p_specialMessage, p_className, p_functionName, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
    end)
  end


  def jm_putSE(p_specialMessage, p_className, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = nil
        l_message = JR.call(LogFormatUtil.jm_getInstance(), :jm_get, [p_className, p_functionName, p_specialMessage, p_exception])
        IO.puts(JR.str(PreLogUtil.jstatic_LOG_SUCCESS()))
        IO.puts(JR.str(l_message))
    end)
  end


  def jm_getClassName(p_anyType) do
    JR.class_name(p_anyType)
  end
end


