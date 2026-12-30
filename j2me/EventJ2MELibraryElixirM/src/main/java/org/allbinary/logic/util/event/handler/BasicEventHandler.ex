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

  def jparam_type(:jm_addListeners), do: BasicArrayList
  def jparam_type(:jm_removeListeners), do: BasicArrayList
  def jparam_type(:jm_addListenerSingleThreaded), do: EventListenerInterface
  def jparam_type(:jm_addListenerInterface), do: EventListenerInterface
  def jparam_type(:jm_removeListenerSingleThreaded), do: EventListenerInterface
  def jparam_type(:jm_removeListener), do: EventListenerInterface
  def jparam_type(:jm_fireEvent), do: AllBinaryEventObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :eventStrings, nil)
    JR.put(this, :eventListenerInterfaceList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, JObject.jnew())
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :eventStrings, EventStrings.jm_getInstance())
        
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


  def jm_removeAllListeners(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :eventListenerInterfaceList, BasicArrayListD.jnew())
    end)
  end


  def jm_addListeners(this, p_vector) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :eventListenerInterface, nil)
        l_size = JR.call(p_vector, :jm_size, [])
        (jloop_n68695 = fn jloop_n68695, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :eventListenerInterface, JR.call(p_vector, :jm_get, [l_index]))
            JR.call(this, :jm_addListenerInterface, [JR.lget(f, :eventListenerInterface)])
            jloop_n68695.(jloop_n68695, JR.int32(l_index + 1))
          end
        end
        jloop_n68695.(jloop_n68695, 0))
    end)
  end


  def jm_removeListeners(this, p_vector) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :eventListenerInterface, nil)
        l_size = JR.call(p_vector, :jm_size, [])
        (jloop_n68995 = fn jloop_n68995, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :eventListenerInterface, JR.call(p_vector, :jm_get, [l_index]))
            JR.call(this, :jm_removeListener, [JR.lget(f, :eventListenerInterface)])
            jloop_n68995.(jloop_n68995, JR.int32(l_index + 1))
          end
        end
        jloop_n68995.(jloop_n68995, 0))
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
        JR.lset(f, :eventListenerInterface, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -> (JR.lget(f, :index) < JR.call(JR.get(this, :eventListenerInterfaceList), :jm_size, [])) end, fn ->
            try do
                JR.lset(f, :eventListenerInterface, JR.call(JR.get(this, :eventListenerInterfaceList), :jm_get, [JR.lget(f, :index)]))
                JR.call(this, :jm_process, [p_eventObject, JR.lget(f, :eventListenerInterface)])
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :eventStrings), :FIRE_EVENT), JR.lget(f, :e)])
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


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :eventStrings), :TOTAL_LISTENERS)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.get(this, :eventListenerInterfaceList), :jm_size, [])])
        JR.lset(f, :eventListenerInterface, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -> (JR.lget(f, :index) < JR.call(JR.get(this, :eventListenerInterfaceList), :jm_size, [])) end, fn ->
            try do
                JR.lset(f, :eventListenerInterface, JR.call(JR.get(this, :eventListenerInterfaceList), :jm_get, [JR.lget(f, :index)]))
                JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :eventStrings), :LISTENER_LABEL)])
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.lget(f, :eventListenerInterface), :jm_toString, [])])
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :TOSTRING), JR.lget(f, :e)])
                        true -> throw({:jexception, jexception})
                    end
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


