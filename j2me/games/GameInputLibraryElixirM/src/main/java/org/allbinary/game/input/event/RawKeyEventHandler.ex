# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.input.event

defmodule RawKeyEventHandler do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addListeners), do: BasicArrayList
  def jparam_type(:jm_addListenerSingleThreaded), do: RawKeyEventListener
  def jparam_type(:jm_addListener), do: RawKeyEventListener
  def jparam_type(:jm_removeListenerSingleThreaded), do: RawKeyEventListener
  def jparam_type(:jm_removeListener), do: RawKeyEventListener
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> RawKeyEventHandler.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)
def jstatic_TOTAL_LISTENERS(), do: JR.static_get(__MODULE__, :TOTAL_LISTENERS, fn -> "Total Listeners: " end)
  def jstatic_set_TOTAL_LISTENERS(value), do: JR.static_put(__MODULE__, :TOTAL_LISTENERS, value)
def jstatic_LISTENER_LABEL(), do: JR.static_get(__MODULE__, :LISTENER_LABEL, fn -> " Listener: " end)
  def jstatic_set_LISTENER_LABEL(value), do: JR.static_put(__MODULE__, :LISTENER_LABEL, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :eventListenerInterfaceList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jm_getInstance() do
    RawKeyEventHandler.jstatic_instance()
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
        JR.put(this, :eventListenerInterfaceList, BasicArrayListD.jnew())
    end)
  end


  def jm_removeAllListeners(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :eventListenerInterfaceList, BasicArrayListD.jnew())
    end)
  end


  def jm_addListeners(this, p_vector) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :eventListenerInterface, nil)
        l_size = JR.call(p_vector, :jm_size, [])
        (jloop_n66177 = fn jloop_n66177, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :eventListenerInterface, JR.call(p_vector, :jm_get, [l_index]))
            JR.call(this, :jm_addListener, [JR.lget(f, :eventListenerInterface)])
            jloop_n66177.(jloop_n66177, JR.int32(l_index + 1))
          end
        end
        jloop_n66177.(jloop_n66177, 0))
    end)
  end


  def jm_addListenerSingleThreaded(this, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :eventListenerInterfaceList), :jm_contains, [p_eventListenerInterface]) do
            JR.call(JR.get(this, :eventListenerInterfaceList), :jm_add, [p_eventListenerInterface])
        end
    end)
  end


  def jm_addListener(this, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :eventListenerInterfaceList), :jm_contains, [p_eventListenerInterface]) do
            JR.call(JR.get(this, :eventListenerInterfaceList), :jm_add, [p_eventListenerInterface])
        end
    end)
  end


  def jm_removeListenerSingleThreaded(this, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :eventListenerInterfaceList), :jm_remove, [p_eventListenerInterface])
    end)
  end


  def jm_removeListener(this, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :eventListenerInterfaceList), :jm_remove, [p_eventListenerInterface])
    end)
  end


  def jm_fireEvent(this, p_keyCode, p_deviceId, p_repeated) when is_integer(p_keyCode) and is_integer(p_deviceId) and is_boolean(p_repeated) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :eventListenerInterface, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -> (JR.lget(f, :index) < JR.call(JR.get(this, :eventListenerInterfaceList), :jm_size, [])) end, fn ->
            try do
                JR.lset(f, :eventListenerInterface, JR.call(JR.get(this, :eventListenerInterfaceList), :jm_get, [JR.lget(f, :index)]))
                JR.call(this, :jm_process, [p_keyCode, p_deviceId, p_repeated, JR.lget(f, :eventListenerInterface)])
            catch
                {:jexception, jexception} ->
                    JR.lset(f, :e, jexception)
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(EventStrings.jm_getInstance(), :FIRE_EVENT), JR.lget(f, :e)])
            end
            JR.lpostinc(f, :index, 1)
        end)
    end)
  end


  def jm_process(this, p_keyCode, p_deviceId, p_repeated, p_eventListenerInterface) when is_integer(p_keyCode) and is_integer(p_deviceId) and is_boolean(p_repeated) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_eventListenerInterface, :jm_onEventRaw, [p_keyCode, p_deviceId, p_repeated])
    end)
  end


  def jm_getEventListenerInterfaceListP(this) do
    _ = this
    JR.get(this, :eventListenerInterfaceList)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [RawKeyEventHandler.jstatic_TOTAL_LISTENERS()])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.get(this, :eventListenerInterfaceList), :jm_size, [])])
        JR.lset(f, :eventListenerInterface, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -> (JR.lget(f, :index) < JR.call(JR.get(this, :eventListenerInterfaceList), :jm_size, [])) end, fn ->
            try do
                JR.lset(f, :eventListenerInterface, JR.call(JR.get(this, :eventListenerInterfaceList), :jm_get, [JR.lget(f, :index)]))
                JR.call(l_stringBuffer, :jm_append, [RawKeyEventHandler.jstatic_LISTENER_LABEL()])
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.lget(f, :eventListenerInterface), :jm_toString, [])])
            catch
                {:jexception, jexception} ->
                    JR.lset(f, :e, jexception)
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :TOSTRING), JR.lget(f, :e)])
            end
            JR.lpostinc(f, :index, 1)
        end)
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


