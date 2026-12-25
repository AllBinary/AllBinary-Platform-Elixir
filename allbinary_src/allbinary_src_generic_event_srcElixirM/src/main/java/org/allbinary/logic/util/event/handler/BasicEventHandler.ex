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
# package org.allbinary.logic.util.event.handler

defmodule BasicEventHandler do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [BasicEventHandlerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addListenerSingleThreaded), do: EventListenerInterface
  def jparam_type(:jm_addListenerInterface), do: EventListenerInterface
  def jparam_type(:jm_removeListenerSingleThreaded), do: EventListenerInterface
  def jparam_type(:jm_removeListener), do: EventListenerInterface
  def jparam_type(:jm_fireEvent), do: AllBinaryEventObject
  def jparam_type(_), do: nil

def jstatic_PERFORMANCE_MESSAGE(), do: "Use Custom onEvent Methods for needed optimization"
  def jstatic_set_PERFORMANCE_MESSAGE(value), do: JR.static_put(__MODULE__, :PERFORMANCE_MESSAGE, value)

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
        JR.rput(this, :eventListenerInterfaceList, BasicArrayListD.jnew())
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        l_LISTENER = " Listener: "
        JR.call(l_stringBuffer, :jm_append, ["Total Listeners: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.get(this, :eventListenerInterfaceList), :jm_size, [])])
        JR.lset(f, :eventListenerInterface, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -> (JR.lget(f, :index) < JR.call(JR.get(this, :eventListenerInterfaceList), :jm_size, [])) end, fn ->
            try do
                JR.lset(f, :eventListenerInterface, JR.aget(JR.get(JR.get(this, :eventListenerInterfaceList), :objectArray), JR.lget(f, :index)))
                JR.call(l_stringBuffer, :jm_append, [l_LISTENER])
                JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.lget(f, :eventListenerInterface)])])
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :TOSTRING), JR.lget(f, :e)])
                        true -> throw({:jexception, jexception})
                    end
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_removeAllListeners(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :eventListenerInterfaceList, BasicArrayListD.jnew())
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


  def jm_addListenerInterface(this, p_eventListenerInterface) do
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


  def jm_fireEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, 0)
        JR.lset(f, :eventListenerInterface, nil)
        JR.jwhile(fn -> (JR.lget(f, :index) < JR.call(JR.get(this, :eventListenerInterfaceList), :jm_size, [])) end, fn ->
            try do
                JR.lset(f, :eventListenerInterface, JR.aget(JR.get(JR.get(this, :eventListenerInterfaceList), :objectArray), JR.lget(f, :index)))
                JR.call(this, :jm_process, [p_eventObject, JR.lget(f, :eventListenerInterface)])
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(EventStrings.jm_getInstance(), :FIRE_EVENT), JR.lget(f, :e)])
                        true -> throw({:jexception, jexception})
                    end
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
    end)
  end


  def jm_process(this, p_eventObject, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_eventListenerInterface, :jm_onEvent, [p_eventObject])
    end)
  end


  def jm_getEventListenerInterfaceListP(this) do
    _ = this
    JR.get(this, :eventListenerInterfaceList)
  end
end


