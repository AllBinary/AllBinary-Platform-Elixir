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

defmodule LayerProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [LayerProcessorInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isProcessorLayer), do: AllBinaryLayer
  def jparam_type(:jm_process), do: AllBinaryLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    JR.put(this, :layerManager, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
    nil
  end


  def jnew(p_layerManager) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layerManager)
    this
  end

  def jinit(this, p_layerManager) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :layerManager, p_layerManager)
    end)
  end


  def jm_processAt(this, p_allBinaryLayerManager, p_layerInterface, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_isProcessorLayer(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_getLayerManager(this) do
    _ = this
    JR.get(this, :layerManager)
  end


  def jm_process(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_layerManager = JR.call(this, :jm_getLayerManager, [])
        l_size = JR.call(l_layerManager, :jm_getSize, [])
        (jloop_n70067 = fn jloop_n70067, l_index ->
          if (l_index < l_size) do
            JR.call(this, :jm_processAt, [p_allBinaryLayerManager, JR.call(l_layerManager, :jm_getLayerAt, [l_index]), l_index])
            jloop_n70067.(jloop_n70067, JR.int32(l_index + 1))
          end
        end
        jloop_n70067.(jloop_n70067, 0))
    end)
  end
end


