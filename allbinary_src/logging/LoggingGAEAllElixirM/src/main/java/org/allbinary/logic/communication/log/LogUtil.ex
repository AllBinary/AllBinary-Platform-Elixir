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
    JR.put(this, :logger, nil)
    JR.put(this, :logFormatUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logger, JavaLogger.jm_getLogger(JR.call("LogUtil", :jm_getName, [])))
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
      _ = nil
        JR.call(this, :jm_put, [p_specialMessage, p_anyType, p_functionName, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)])
    end)
  end


  def jm_putFS(this, p_specialMessage, p_className, p_functionName) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_putS, [p_specialMessage, p_className, p_functionName, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)])
    end)
  end


  def jm_put(this, p_specialMessage, p_anyType, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :className, JR.get(CommonStrings.jm_getInstance(), :EMPTY))
            l_clazz = JR.class_name(p_anyType)
            if (JR.call(l_clazz, :jm_getName, []) != nil) do
                JR.lset(f, :className, JR.call(l_clazz, :jm_getName, []))
            end
            l_message = JR.call(JR.get(this, :logFormatUtil), :jm_getS, [JR.lget(f, :className), p_functionName, p_specialMessage])
            if (p_exception != nil) do
                JR.call(JR.get(this, :logger), :jm_log, [Level.jstatic_SEVERE(), l_message, p_exception])
            else
                JR.call(JR.get(this, :logger), :jm_log, [Level.jstatic_INFO(), l_message])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            nil
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_putS(this, p_specialMessage, p_className, p_functionName, p_exception) when (is_binary(p_specialMessage) or is_nil(p_specialMessage)) and (is_binary(p_className) or is_nil(p_className)) and (is_binary(p_functionName) or is_nil(p_functionName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_message = JR.call(JR.get(this, :logFormatUtil), :jm_getS, [p_className, p_functionName, p_specialMessage])
            if (p_exception != nil) do
                JR.call(JR.get(this, :logger), :jm_log, [Level.jstatic_SEVERE(), l_message, p_exception])
            else
                JR.call(JR.get(this, :logger), :jm_log, [Level.jstatic_INFO(), l_message])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            nil
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


