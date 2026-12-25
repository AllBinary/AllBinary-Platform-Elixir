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
# package org.allbinary.game.input

defmodule CompleteMotionGestureInputEventHandler do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicEventHandler
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addListener), do: CompleteMotionGestureInputEventListener
  def jparam_type(:jm_removeListener), do: EventListenerInterface
  def jparam_type(:jm_fireEvent), do: AllBinaryEventObject
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(CompleteMotionGestureInputEventHandler.jnew()) end)
    end)
    nil
  end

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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    CompleteMotionGestureInputEventHandler.jstatic_SINGLETON()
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


  def jm_addListener(this, p_completeMotionGestureInputEventListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :list), :jm_contains, [p_completeMotionGestureInputEventListener]) do
            JR.call(JR.get(this, :list), :jm_add, [p_completeMotionGestureInputEventListener])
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


  def jm_removeListener(this, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_remove, [p_eventListenerInterface])
        JR.scall(BasicEventHandler, :jm_removeListener, [this, p_eventListenerInterface])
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
                l_completeMotionGestureInputEventListener = JR.aget(JR.get(JR.get(this, :list), :objectArray), JR.lget(f, :index))
                JR.call(l_completeMotionGestureInputEventListener, :jm_onCompleteMotionGestureInputEvent, [p_eventObject])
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
        l_completeMotionGestureInputEventListenerInterface = p_eventListenerInterface
        JR.call(l_completeMotionGestureInputEventListenerInterface, :jm_onCompleteMotionGestureInputEvent, [p_eventObject])
    end)
  end
end


