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
# package org.allbinary.logic.communication.log.config

defmodule LoggingInitInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_write, 0), do: true
  def jstatic_method?(:jm_read, 0), do: true
  def jstatic_method?(:jm_setHasRead, 1), do: true
  def jstatic_method?(:jm_updateIfNeeded, 0), do: true
  def jstatic_method?(:jm_set, 1), do: true
  def jstatic_method?(:jm_get, 0), do: true
  def jstatic_method?(:jm_getTypeList, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_logConfigInfoList(), do: JR.static_get(__MODULE__, :logConfigInfoList, fn -> nil end)
  def jstatic_set_logConfigInfoList(value), do: JR.static_put(__MODULE__, :logConfigInfoList, value)
def jstatic_hasRead(), do: JR.static_get(__MODULE__, :hasRead, fn -> false end)
  def jstatic_set_hasRead(value), do: JR.static_put(__MODULE__, :hasRead, value)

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


  def jm_write() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        try do
            LoggingInitInfo.jstatic_set_hasRead(false)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_read() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        try do
            nil
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setHasRead(p_value) when is_boolean(p_value) do
    JR.method(fn ->
      _ = nil
        LoggingInitInfo.jstatic_set_hasRead(p_value)
    end)
  end


  def jm_updateIfNeeded() do
    JR.method(fn ->
      _ = nil
        if !LoggingInitInfo.jstatic_hasRead() do
            LoggingInitInfo.jm_read()
            LoggingInitInfo.jstatic_set_hasRead(true)
            if (LoggingInitInfo.jstatic_logConfigInfoList() == nil) do
                throw({:jexception, JR.exception("Exception", "Read Failed")})
            end
        end
    end)
  end


  def jm_isValid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_set(p_logConfigInfoList) do
    JR.method(fn ->
      _ = nil
        LoggingInitInfo.jstatic_set_logConfigInfoList(p_logConfigInfoList)
    end)
  end


  def jm_get() do
    JR.method(fn ->
      _ = nil
        LoggingInitInfo.jm_updateIfNeeded()
        throw({:jreturn, LoggingInitInfo.jstatic_logConfigInfoList()})
    end)
  end


  def jm_getTypeList() do
    JR.method(fn ->
      _ = nil
        LoggingInitInfo.jm_updateIfNeeded()
        l_allLogTypeVector = BasicArrayListD.jnew()
        l_size = JR.call(LoggingInitInfo.jstatic_logConfigInfoList(), :jm_size, [])
        (jloop_n67851 = fn jloop_n67851, l_index ->
          if (l_index < l_size) do
            l_logConfigInfo = JR.aget(JR.get(LoggingInitInfo.jstatic_logConfigInfoList(), :objectArray), l_index)
            l_logTypeVector = JR.call(l_logConfigInfo, :jm_getTypeVector, [])
            if JR.call(l_logConfigInfo, :jm_isEnabled, []) do
                JR.call(l_allLogTypeVector, :jm_addAllList, [l_logTypeVector])
            end
            jloop_n67851.(jloop_n67851, JR.int32(l_index + 1))
          end
        end
        jloop_n67851.(jloop_n67851, 0))
        throw({:jreturn, l_allLogTypeVector})
    end)
  end


  def jm_getNumberOfLogConfigs(this) do
    _ = this
    JR.call(LoggingInitInfo.jstatic_logConfigInfoList(), :jm_size, [])
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, nil})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, "Error"})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


