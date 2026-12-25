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
# package org.allbinary.game.combat.destroy

defmodule DestroyedLayerProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicLayerProcessor
  def jstatic_method?(:jm_init, 0), do: true
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: AllBinaryLayerManager
  def jparam_type(_), do: nil

def jstatic_DESTROYED_LAYER_PROCESSOR(), do: JR.static_get(__MODULE__, :DESTROYED_LAYER_PROCESSOR, fn -> nil end)
  def jstatic_set_DESTROYED_LAYER_PROCESSOR(value), do: JR.static_put(__MODULE__, :DESTROYED_LAYER_PROCESSOR, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :DESTROYED_LAYER_PROCESSOR, fn -> jstatic_set_DESTROYED_LAYER_PROCESSOR(BasicLayerProcessor.jstatic_NULL_LAYER_PROCESSOR()) end)
    end)
    nil
  end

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
      BasicLayerProcessor.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        DestroyedLayerProcessor.jstatic_set_DESTROYED_LAYER_PROCESSOR(DestroyedLayerProcessor.jnew())
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    DestroyedLayerProcessor.jstatic_DESTROYED_LAYER_PROCESSOR()
  end


  def jm_process(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_list = JR.call(this, :jm_getList, [])
        l_size = JR.call(l_list, :jm_size, [])
        l_destroyedEventHandler = DestroyedEventHandler.jm_getInstance()
        l_destroyEventCircularStaticPool = DestroyEventCircularStaticPool.jm_getInstance()
        JR.lset(f, :destroyedEvent, nil)
        JR.lset(f, :layerInterface, nil)
        (jloop_n74143 = fn jloop_n74143, l_index ->
          if (l_index < l_size) do
            l_layerInterfaceCanBeNull = JR.aget(JR.get(l_list, :objectArray), l_index)
            if (l_layerInterfaceCanBeNull != nil) do
                JR.lset(f, :layerInterface, l_layerInterfaceCanBeNull)
                JR.call(p_allBinaryLayerManager, :jm_remove, [JR.lget(f, :layerInterface)])
                JR.lset(f, :destroyedEvent, JR.call(l_destroyEventCircularStaticPool, :jm_getInstanceForLayer, [JR.lget(f, :layerInterface)]))
                JR.call(l_destroyedEventHandler, :jm_fireEvent, [JR.lget(f, :destroyedEvent)])
                JR.call(JR.lget(f, :layerInterface), :jm_release, [])
            else
                l_commonStrings = CommonStrings.jm_getInstance()
            end
            jloop_n74143.(jloop_n74143, JR.int32(l_index + 1))
          end
        end
        jloop_n74143.(jloop_n74143, 0))
        JR.call(l_list, :jm_clear, [])
    end)
  end
end


