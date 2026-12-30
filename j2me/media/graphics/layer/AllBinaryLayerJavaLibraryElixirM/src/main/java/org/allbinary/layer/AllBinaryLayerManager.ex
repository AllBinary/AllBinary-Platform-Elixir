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
# package org.allbinary.layer

defmodule AllBinaryLayerManager do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: LayerManager
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_append), do: AllBinaryLayer
  def jparam_type(:jm_appendProcessors), do: AllBinaryLayer
  def jparam_type(:jm_remove), do: AllBinaryLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :layerManagerEventHandler, nil)
    JR.put(this, :createLayerManagerEvent, nil)
    JR.put(this, :deleteLayerManagerEvent, nil)
    JR.put(this, :basicLayerProcessorArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, SynchObject.jnew())
        JR.rput(this, :layerManagerEventHandler, LayerManagerEventHandler.jm_getInstance())
        JR.rput(this, :createLayerManagerEvent, LayerManagerEvent.jnew(this, JR.get(JR.get(this, :layerManagerEventHandler), :CREATE)))
        JR.rput(this, :deleteLayerManagerEvent, LayerManagerEvent.jnew(this, JR.get(JR.get(this, :layerManagerEventHandler), :DELETE)))
        JR.rput(this, :basicLayerProcessorArray, JR.anew(0, nil))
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
        LayerManager.jinit(this, LayerManagerNoDebug.jm_getInstance())
        AllBinaryLayerManager.jinitfields(this)
    end)
  end


  def jm_getLayerProcessorArray(this) do
    _ = this
    JR.get(this, :basicLayerProcessorArray)
  end


  def jm_setLayerProcessorArray(this, p_layerProcessorArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :basicLayerProcessorArray, p_layerProcessorArray)
    end)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :basicLayerProcessorArray))
        (jloop_n70233 = fn jloop_n70233, l_index ->
          if (l_index < l_size) do
            l_layerProcessorInterface = JR.aget(JR.get(this, :basicLayerProcessorArray), l_index)
            jloop_n70233.(jloop_n70233, JR.int32(l_index + 1))
          end
        end
        jloop_n70233.(jloop_n70233, 0))
    end)
  end


  def jm_append(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(this, :jm_contains, [p_layerInterface]) do
            __MODULE__.jm_appendProcessors(this, p_layerInterface)
            JR.scall(LayerManager, :jm_append, [this, p_layerInterface])
        end
    end)
  end


  def jm_appendAt(this, p_layerInterface, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(this, :jm_contains, [p_layerInterface]) do
            __MODULE__.jm_appendProcessors(this, p_layerInterface)
            JR.scall(LayerManager, :jm_appendAt, [this, p_layerInterface, p_index])
        end
    end)
  end

  def jm_appendAt(this, a1, a2), do: JR.scall(LayerManager, :jm_appendAt, [this, a1, a2])


  def jm_appendProcessors(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :createLayerManagerEvent), :jm_setLayerInterface, [p_layerInterface])
        JR.call(JR.get(this, :layerManagerEventHandler), :jm_fireEvent, [JR.get(this, :createLayerManagerEvent)])
        JR.lset(f, :layerProcessorInterface, nil)
        JR.lset(f, :index, JR.alength(JR.get(this, :basicLayerProcessorArray)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :layerProcessorInterface, JR.aget(JR.get(this, :basicLayerProcessorArray), JR.lget(f, :index)))
            if JR.call(JR.lget(f, :layerProcessorInterface), :jm_isProcessorLayer, [p_layerInterface]) do
                JR.call(JR.call(JR.lget(f, :layerProcessorInterface), :jm_getLayerManager, []), :jm_append, [p_layerInterface])
            end
        end)
    end)
  end


  def jm_remove(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(JR.get(this, :deleteLayerManagerEvent), :jm_setLayerInterface, [p_layerInterface])
            JR.call(JR.get(this, :layerManagerEventHandler), :jm_fireDeleteEvent, [JR.get(this, :deleteLayerManagerEvent)])
            JR.lset(f, :layerProcessorInterface, nil)
            JR.lset(f, :index, JR.alength(JR.get(this, :basicLayerProcessorArray)))
            JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
                JR.lset(f, :layerProcessorInterface, JR.aget(JR.get(this, :basicLayerProcessorArray), JR.lget(f, :index)))
                JR.call(JR.call(JR.lget(f, :layerProcessorInterface), :jm_getLayerManager, []), :jm_remove, [p_layerInterface])
            end)
            JR.scall(LayerManager, :jm_remove, [this, p_layerInterface])
        end)
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :layerProcessorInterface, nil)
        l_size = JR.alength(JR.get(this, :basicLayerProcessorArray))
        (jloop_n71560 = fn jloop_n71560, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :layerProcessorInterface, JR.aget(JR.get(this, :basicLayerProcessorArray), l_index))
            JR.call(JR.lget(f, :layerProcessorInterface), :jm_process, [this])
            jloop_n71560.(jloop_n71560, JR.int32(l_index + 1))
          end
        end
        jloop_n71560.(jloop_n71560, 0))
    end)
  end


  def jm_cleanup(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :layerProcessorInterface, nil)
        l_size = JR.alength(JR.get(this, :basicLayerProcessorArray))
        (jloop_n71817 = fn jloop_n71817, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :layerProcessorInterface, JR.aget(JR.get(this, :basicLayerProcessorArray), l_index))
            JR.call(JR.call(JR.lget(f, :layerProcessorInterface), :jm_getLayerManager, []), :jm_cleanup, [])
            jloop_n71817.(jloop_n71817, JR.int32(l_index + 1))
          end
        end
        jloop_n71817.(jloop_n71817, 0))
        JR.scall(LayerManager, :jm_cleanup, [this])
    end)
  end
end


