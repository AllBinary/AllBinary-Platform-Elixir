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
      JR.lset(f, :label, p_label)
      JR.lset(f, :tiledLayer, p_tiledLayer)
      JR.lset(f, :layout, p_layout)
      JR.lset(f, :altText, p_altText)
      JR.lset(f, :backgroundBasicColor, p_backgroundBasicColor)
      JR.lset(f, :foregroundBasicColor, p_foregroundBasicColor)
        ABCustomItem.jinit(this, JR.lget(f, :label), JR.lget(f, :backgroundBasicColor), JR.lget(f, :foregroundBasicColor))
        TileLayerItem.jinitfields(this)
        JR.put(this, :tiledLayer, JR.lget(f, :tiledLayer))
    end)
  end


  def jm_setOwner(this, p_owner) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :owner, p_owner)
        nil
    end)
  end


  def jm_getMinimumWidth(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :tiledLayer), :jm_getWidth, [])})
    end)
  end


  def jm_getMinimumHeight(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :tiledLayer), :jm_getHeight, [])})
    end)
  end


  def jm_getMinContentHeight(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :tiledLayer), :jm_getHeight, [])})
    end)
  end


  def jm_getMinContentWidth(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(JR.get(this, :tiledLayer), :jm_getWidth, [])})
    end)
  end


  def jm_getPrefContentHeight(this, p_width) when is_integer(p_width) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :width, p_width)
        throw({:jreturn, JR.call(JR.get(this, :tiledLayer), :jm_getHeight, [])})
    end)
  end

  def jm_getPrefContentHeight(this, a1), do: JR.scall(ABCustomItem, :jm_getPrefContentHeight, [this, a1])


  def jm_getPrefContentWidth(this, p_height) when is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :height, p_height)
        throw({:jreturn, JR.call(JR.get(this, :tiledLayer), :jm_getWidth, [])})
    end)
  end

  def jm_getPrefContentWidth(this, a1), do: JR.scall(ABCustomItem, :jm_getPrefContentWidth, [this, a1])


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        JR.call(JR.get(this, :tiledLayer), :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y), JR.call(JR.get(this, :tiledLayer), :jm_getZP, [])])
        JR.call(JR.get(this, :tiledLayer), :jm_paint, [JR.lget(f, :graphics)])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(ABCustomItem, :jm_paintXY, [this, a1, a2, a3])


  def jm_paintUnselected(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        nil
    end)
  end

  def jm_paintUnselected(this, a1, a2, a3), do: JR.scall(ABCustomItem, :jm_paintUnselected, [this, a1, a2, a3])


  def jm_getLabel(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.scall(ABCustomItem, :jm_getLabel, [this])})
    end)
  end
end


