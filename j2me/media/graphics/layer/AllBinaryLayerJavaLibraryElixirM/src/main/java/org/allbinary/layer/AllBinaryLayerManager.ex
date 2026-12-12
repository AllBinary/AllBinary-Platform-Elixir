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

  def jsuper(), do: LayerManager
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_append), do: AllBinaryLayer
  def jparam_type(:jm_appendProcessors), do: AllBinaryLayer
  def jparam_type(:jm_remove), do: AllBinaryLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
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
        JR.put(this, :layerManagerEventHandler, LayerManagerEventHandler.jm_getInstance())
        JR.put(this, :createLayerManagerEvent, LayerManagerEvent.jnew(this, JR.get(JR.get(this, :layerManagerEventHandler), :CREATE)))
        JR.put(this, :deleteLayerManagerEvent, LayerManagerEvent.jnew(this, JR.get(JR.get(this, :layerManagerEventHandler), :DELETE)))
        JR.put(this, :basicLayerProcessorArray, JR.anew(0, nil))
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
        JR.put(this, :basicLayerProcessorArray, p_layerProcessorArray)
    end)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :basicLayerProcessorArray))
        (jloop_n66226 = fn jloop_n66226, l_index ->
          if (l_index < l_size) do
            l_layerProcessorInterface = JR.aget(JR.get(this, :basicLayerProcessorArray), l_index)
            jloop_n66226.(jloop_n66226, JR.int32(l_index + 1))
          end
        end
        jloop_n66226.(jloop_n66226, 0))
    end)
  end


  def jm_append(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(this, :jm_contains, [p_layerInterface]) do
            JR.call(this, :jm_appendProcessors, [p_layerInterface])
            JR.scall(LayerManager, :jm_append, [this, p_layerInterface])
        end
    end)
  end


  def jm_appendAt(this, p_layerInterface, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(this, :jm_contains, [p_layerInterface]) do
            JR.call(this, :jm_appendProcessors, [p_layerInterface])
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
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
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
        JR.call(JR.get(this, :deleteLayerManagerEvent), :jm_setLayerInterface, [p_layerInterface])
        JR.call(JR.get(this, :layerManagerEventHandler), :jm_fireDeleteEvent, [JR.get(this, :deleteLayerManagerEvent)])
        JR.lset(f, :layerProcessorInterface, nil)
        JR.lset(f, :index, JR.alength(JR.get(this, :basicLayerProcessorArray)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :layerProcessorInterface, JR.aget(JR.get(this, :basicLayerProcessorArray), JR.lget(f, :index)))
            JR.call(JR.call(JR.lget(f, :layerProcessorInterface), :jm_getLayerManager, []), :jm_remove, [p_layerInterface])
        end)
        JR.scall(LayerManager, :jm_remove, [this, p_layerInterface])
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :layerProcessorInterface, nil)
        l_size = JR.alength(JR.get(this, :basicLayerProcessorArray))
        (jloop_n67535 = fn jloop_n67535, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :layerProcessorInterface, JR.aget(JR.get(this, :basicLayerProcessorArray), l_index))
            JR.call(JR.lget(f, :layerProcessorInterface), :jm_process, [this])
            jloop_n67535.(jloop_n67535, JR.int32(l_index + 1))
          end
        end
        jloop_n67535.(jloop_n67535, 0))
    end)
  end


  def jm_cleanup(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :layerProcessorInterface, nil)
        l_size = JR.alength(JR.get(this, :basicLayerProcessorArray))
        (jloop_n67792 = fn jloop_n67792, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :layerProcessorInterface, JR.aget(JR.get(this, :basicLayerProcessorArray), l_index))
            JR.call(JR.call(JR.lget(f, :layerProcessorInterface), :jm_getLayerManager, []), :jm_cleanup, [])
            jloop_n67792.(jloop_n67792, JR.int32(l_index + 1))
          end
        end
        jloop_n67792.(jloop_n67792, 0))
        JR.scall(LayerManager, :jm_cleanup, [this])
    end)
  end
end


