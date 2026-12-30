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
# package org.allbinary.layer.event

defmodule LayerManagerEventHandler do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicEventHandler
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addListener), do: LayerManagerEventListener
  def jparam_type(:jm_removeListener), do: EventListenerInterface
  def jparam_type(:jm_fireEvent), do: AllBinaryEventObject
  def jparam_type(:jm_fireDeleteEvent), do: AllBinaryEventObject
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LayerManagerEventHandler.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :list, nil)
    JR.put(this, :CREATE, nil)
    JR.put(this, :DELETE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :list, BasicArrayListD.jnew())
        JR.rput(this, :CREATE, "Create")
        JR.rput(this, :DELETE, "Delete")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    LayerManagerEventHandler.jstatic_instance()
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


  def jm_addListener(this, p_layerManagerEventListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :list), :jm_contains, [p_layerManagerEventListener]) do
            JR.call(JR.get(this, :list), :jm_add, [p_layerManagerEventListener])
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
                l_layerManagerEventListener = JR.aget(JR.get(JR.get(this, :list), :objectArray), JR.lget(f, :index))
                JR.call(l_layerManagerEventListener, :jm_onCreateLayerManagerEvent, [p_eventObject])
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


  def jm_fireDeleteEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.lset(f, :index, JR.call(JR.get(this, :list), :jm_size, []))
            JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
                try do
                    l_layerManagerEventListener = JR.aget(JR.get(JR.get(this, :list), :objectArray), JR.lget(f, :index))
                    JR.call(l_layerManagerEventListener, :jm_onDeleteLayerManagerEvent, [p_eventObject])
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
            l_eventListenerInterfaceList = JR.get(this, :eventListenerInterfaceList)
            JR.lset(f, :eventListenerInterface, nil)
            JR.lset(f, :layerManagerEventListenerInterface, nil)
            JR.lset(f, :listenerIndex, 0)
            JR.jwhile(fn -> (JR.lget(f, :listenerIndex) < JR.call(l_eventListenerInterfaceList, :jm_size, [])) end, fn ->
                try do
                    JR.lset(f, :eventListenerInterface, JR.aget(JR.get(l_eventListenerInterfaceList, :objectArray), JR.lget(f, :listenerIndex)))
                    JR.lset(f, :layerManagerEventListenerInterface, (JR.lget(f, :eventListenerInterface)))
                    JR.call(JR.lget(f, :layerManagerEventListenerInterface), :jm_onDeleteLayerManagerEvent, [p_eventObject])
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
                JR.lpostinc(f, :listenerIndex, 1, :int32)
            end)
        end)
    end)
  end


  def jm_process(this, p_eventObject, p_eventListenerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_layerManagerEventListenerInterface = (p_eventListenerInterface)
        JR.call(l_layerManagerEventListenerInterface, :jm_onCreateLayerManagerEvent, [p_eventObject])
    end)
  end
end


