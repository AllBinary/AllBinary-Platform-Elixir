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
# package org.allbinary.game.combat.destroy.event

defmodule DestroyedEventHandler do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicEventHandler
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addListener), do: CollidableDestroyableDamageableLayer
  def jparam_type(:jm_removeListener), do: EventListenerInterface
  def jparam_type(:jm_fireEvent), do: AllBinaryEventObject
  def jparam_type(_), do: nil

def jstatic_CLASS_LOCK_OBJECT(), do: JR.static_get(__MODULE__, :CLASS_LOCK_OBJECT, fn -> nil end)
  def jstatic_set_CLASS_LOCK_OBJECT(value), do: JR.static_put(__MODULE__, :CLASS_LOCK_OBJECT, value)
def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :CLASS_LOCK_OBJECT, fn -> jstatic_set_CLASS_LOCK_OBJECT(SynchObject.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(DestroyedEventHandler.jnew()) end)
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
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        JR.synchronized(DestroyedEventHandler.jstatic_CLASS_LOCK_OBJECT(), fn ->
            throw({:jreturn, DestroyedEventHandler.jstatic_instance()})
        end)
    end)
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


  def jm_addListener(this, p_collidableDestroyableDamageableLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :list), :jm_contains, [p_collidableDestroyableDamageableLayer]) do
            JR.call(JR.get(this, :list), :jm_add, [p_collidableDestroyableDamageableLayer])
        end
    end)
  end


  def jm_removeAllListeners(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(JR.get(this, :list), :jm_clear, [])
            JR.scall(BasicEventHandler, :jm_removeAllListeners, [this])
        end)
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
                l_collidableDestroyableDamageableLayer = JR.aget(JR.get(JR.get(this, :list), :objectArray), JR.lget(f, :index))
                JR.call(l_collidableDestroyableDamageableLayer, :jm_onDestroyed, [p_eventObject])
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
        l_destroyedEventListenerInterface = p_eventListenerInterface
        JR.call(l_destroyedEventListenerInterface, :jm_onDestroyed, [p_eventObject])
    end)
  end
end


