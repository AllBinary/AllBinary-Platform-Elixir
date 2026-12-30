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
# package org.allbinary.game.input.event

defmodule UpGameKeyEventHandlerBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicEventHandler
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addListener), do: PlayerGameInput
  def jparam_type(:jm_removeListenerSingleThreaded), do: EventListenerInterface
  def jparam_type(:jm_removeListener), do: EventListenerInterface
  def jparam_type(:jm_fireEvent), do: AllBinaryEventObject
  def jparam_type(_), do: nil

def jstatic_TOTAL_LISTENERS(), do: " Total PlayerGameInput Listeners: "
  def jstatic_set_TOTAL_LISTENERS(value), do: JR.static_put(__MODULE__, :TOTAL_LISTENERS, value)
def jstatic_LISTENER_LABEL(), do: " PlayerGameInput Listener: "
  def jstatic_set_LISTENER_LABEL(value), do: JR.static_put(__MODULE__, :LISTENER_LABEL, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :list, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :list, BasicArrayListD.jnew())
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
      BasicEventHandler.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_addListener(this, p_playerGameInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :list), :jm_contains, [p_playerGameInput]) do
            JR.call(JR.get(this, :list), :jm_add, [p_playerGameInput])
        end
    end)
  end


  def jm_removeAllListeners(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_clear, [])
        JR.scall(BasicEventHandler, :jm_removeAllListeners, [this])
    end)
  end


  def jm_removeListenerSingleThreaded(this, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_remove, [p_eventListenerInterface])
        JR.scall(BasicEventHandler, :jm_removeListenerSingleThreaded, [this, p_eventListenerInterface])
    end)
  end


  def jm_removeListener(this, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(JR.get(this, :list), :jm_remove, [p_eventListenerInterface])
            JR.scall(BasicEventHandler, :jm_removeListener, [this, p_eventListenerInterface])
        end)
    end)
  end


  def jm_fireEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.call(JR.get(this, :list), :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            try do
                l_playerGameInput = JR.aget(JR.get(JR.get(this, :list), :objectArray), JR.lget(f, :index))
                JR.call(l_playerGameInput, :jm_onUpGameKeyEvent, [p_eventObject])
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(EventStrings.jm_getInstance(), :FIRE_EVENT), JR.lget(f, :e)])
                        true -> throw({:jexception, jexception})
                    end
            end
        end)
        JR.scall(BasicEventHandler, :jm_fireEvent, [this, p_eventObject])
    end)
  end


  def jm_process(this, p_eventObject, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_upGameKeyEventListenerInterface = p_eventListenerInterface
        JR.call(l_upGameKeyEventListenerInterface, :jm_onUpGameKeyEvent, [p_eventObject])
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        l_size = JR.call(JR.get(this, :list), :jm_size, [])
        JR.call(l_stringBuffer, :jm_append, [JR.scall(BasicEventHandler, :jm_toString, [this])])
        JR.call(l_stringBuffer, :jm_append, [UpGameKeyEventHandlerBase.jstatic_TOTAL_LISTENERS()])
        JR.call(l_stringBuffer, :jm_appendint, [l_size])
        (jloop_n69278 = fn jloop_n69278, l_index ->
          if (l_index < l_size) do
            try do
                l_eventListenerInterface = JR.call(JR.get(this, :list), :jm_get, [l_index])
                JR.call(l_stringBuffer, :jm_append, [UpGameKeyEventHandlerBase.jstatic_LISTENER_LABEL()])
                JR.call(l_stringBuffer, :jm_append, [JR.call(l_eventListenerInterface, :jm_toString, [])])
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
            jloop_n69278.(jloop_n69278, JR.int32(l_index + 1))
          end
        end
        jloop_n69278.(jloop_n69278, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


