# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

defmodule TileLayerItem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ABCustomItem
  def jinterfaces(), do: [ABCustomItemInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setOwner), do: Screen
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :tiledLayer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_label, p_tiledLayer, p_layout, p_altText, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_layout) and (is_binary(p_altText) or is_nil(p_altText)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label, p_tiledLayer, p_layout, p_altText, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_label, p_tiledLayer, p_layout, p_altText, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_layout) and (is_binary(p_altText) or is_nil(p_altText)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ABCustomItem.jinit(this, p_label, p_backgroundBasicColor, p_foregroundBasicColor)
        TileLayerItem.jinitfields(this)
        JR.rput(this, :tiledLayer, p_tiledLayer)
    end)
  end


  def jm_setOwner(this, p_owner) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getMinimumWidth(this) do
    _ = this
    JR.call(JR.get(this, :tiledLayer), :jm_getWidth, [])
  end


  def jm_getMinimumHeight(this) do
    _ = this
    JR.call(JR.get(this, :tiledLayer), :jm_getHeight, [])
  end


  def jm_getMinContentHeight(this) do
    _ = this
    JR.call(JR.get(this, :tiledLayer), :jm_getHeight, [])
  end


  def jm_getMinContentWidth(this) do
    _ = this
    JR.call(JR.get(this, :tiledLayer), :jm_getWidth, [])
  end


  def jm_getPrefContentHeight(this, p_width) when is_integer(p_width) do
    _ = this
    JR.call(JR.get(this, :tiledLayer), :jm_getHeight, [])
  end

  def jm_getPrefContentHeight(this, a1), do: JR.scall(ABCustomItem, :jm_getPrefContentHeight, [this, a1])


  def jm_getPrefContentWidth(this, p_height) when is_integer(p_height) do
    _ = this
    JR.call(JR.get(this, :tiledLayer), :jm_getWidth, [])
  end

  def jm_getPrefContentWidth(this, a1), do: JR.scall(ABCustomItem, :jm_getPrefContentWidth, [this, a1])


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :tiledLayer), :jm_setPosition, [p_x, p_y, JR.call(JR.get(this, :tiledLayer), :jm_getZP, [])])
        JR.call(JR.get(this, :tiledLayer), :jm_paint, [p_graphics])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(ABCustomItem, :jm_paintXY, [this, a1, a2, a3])


  def jm_paintUnselected(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_paintUnselected(this, a1, a2, a3), do: JR.scall(ABCustomItem, :jm_paintUnselected, [this, a1, a2, a3])


  def jm_getLabel(this) do
    _ = this
    JR.scall(ABCustomItem, :jm_getLabel, [this])
  end
end


