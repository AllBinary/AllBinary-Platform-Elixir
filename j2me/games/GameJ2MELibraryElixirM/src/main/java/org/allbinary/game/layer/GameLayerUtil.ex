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

defmodule GameLayerUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_isOnScreen, 1), do: true
  def jstatic_method?(:jm_isInside, 8), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_isOnScreen(p_layer) do
    JR.method(fn ->
      _ = nil
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        l_viewPosition = JR.call(p_layer, :jm_getViewPosition, [])
        throw({:jreturn, GameLayerUtil.jm_isInside(JR.call(l_viewPosition, :jm_getX, []), JR.call(l_viewPosition, :jm_getY, []), JR.call(l_viewPosition, :jm_getX2, []), JR.call(l_viewPosition, :jm_getY2, []), 0, 0, JR.call(l_displayInfo, :jm_getLastWidth, []), JR.call(l_displayInfo, :jm_getLastHeight, []))})
    end)
  end


  def jm_isInside(p_rectX1, p_rectY1, p_rectX2, p_rectY2, p_rect2X1, p_rect2Y1, p_rect2X2, p_rect2Y2) when is_integer(p_rectX1) and is_integer(p_rectY1) and is_integer(p_rectX2) and is_integer(p_rectY2) and is_integer(p_rect2X1) and is_integer(p_rect2Y1) and is_integer(p_rect2X2) and is_integer(p_rect2Y2) do
    JR.method(fn ->
      _ = nil
        if ((((p_rectX1 > p_rect2X1) && (p_rectX2 < p_rect2X2)) && (p_rectY1 > p_rect2Y1)) && (p_rectY2 < p_rect2Y2)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end
end


