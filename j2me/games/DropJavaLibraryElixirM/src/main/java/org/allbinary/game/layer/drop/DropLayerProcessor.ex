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
# package org.allbinary.game.layer.drop

defmodule DropLayerProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicLayerProcessor
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: AllBinaryLayerManager
  def jparam_type(_), do: nil

def jstatic_LAYER_PROCESSOR(), do: JR.static_get(__MODULE__, :LAYER_PROCESSOR, fn -> nil end)
  def jstatic_set_LAYER_PROCESSOR(value), do: JR.static_put(__MODULE__, :LAYER_PROCESSOR, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :LAYER_PROCESSOR, fn -> jstatic_set_LAYER_PROCESSOR(DropLayerProcessor.jnew()) end)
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    DropLayerProcessor.jstatic_LAYER_PROCESSOR()
  end


  def jm_process(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_list = JR.call(this, :jm_getList, [])
        l_size = JR.call(l_list, :jm_size, [])
        JR.lset(f, :layerInterface, nil)
        JR.lset(f, :dropLayerInterface, nil)
        (jloop_n70228 = fn jloop_n70228, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :layerInterface, JR.aget(JR.get(l_list, :objectArray), l_index))
            JR.lset(f, :dropLayerInterface, JR.lget(f, :layerInterface))
            JR.lset(f, :layerInterface, JR.call(JR.lget(f, :dropLayerInterface), :jm_getDroppedLayer, []))
            JR.call(p_allBinaryLayerManager, :jm_append, [JR.lget(f, :layerInterface)])
            jloop_n70228.(jloop_n70228, JR.int32(l_index + 1))
          end
        end
        jloop_n70228.(jloop_n70228, 0))
        JR.call(l_list, :jm_clear, [])
    end)
  end
end


