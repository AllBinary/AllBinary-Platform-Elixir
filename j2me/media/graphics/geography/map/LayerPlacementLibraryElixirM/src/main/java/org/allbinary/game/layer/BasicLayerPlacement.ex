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
# package org.allbinary.game.layer

defmodule BasicLayerPlacement do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setLayerType), do: LayerPlacementType
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :layerType, nil)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_layerType, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layerType, p_width, p_height)
    this
  end

  def jinit(this, p_layerType, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :layerType, p_layerType)
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
    end)
  end


  def jm_getWidth(this) do
    _ = this
    JR.get(this, :width)
  end


  def jm_getHeight(this) do
    _ = this
    JR.get(this, :height)
  end


  def jm_getLayerType(this) do
    _ = this
    JR.get(this, :layerType)
  end


  def jm_setLayerType(this, p_layerType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :layerType, p_layerType)
    end)
  end
end


