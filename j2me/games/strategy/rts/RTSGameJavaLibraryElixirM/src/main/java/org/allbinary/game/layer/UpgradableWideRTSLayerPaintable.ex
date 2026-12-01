# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

defmodule UpgradableWideRTSLayerPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: RTSLayerCompositePaintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_update), do: RTSLayer
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_setCost), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :cost, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :cost, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
    nil
  end


  def jnew(p_upgradableRTSLayerHudPaintable) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_upgradableRTSLayerHudPaintable)
    this
  end

  def jinit(this, p_upgradableRTSLayerHudPaintable) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :upgradableRTSLayerHudPaintable, p_upgradableRTSLayerHudPaintable)
        RTSLayerCompositePaintable.jinit(this, JR.lget(f, :upgradableRTSLayerHudPaintable))
        UpgradableWideRTSLayerPaintable.jinitfields(this)
    end)
  end


  def jm_update(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        JR.scall(RTSLayerCompositePaintable, :jm_update, [this, JR.lget(f, :rtsLayer)])
        JR.call(this, :jm_setCost, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(this, :jm_getUpgradeCost, [])]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.call(this, :jm_getDownGradeCost, [])]), :jm_toString, [])])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.call(JR.lget(f, :graphics), :jm_drawString, [JR.call(this, :jm_getCost, []), JR.get(JR.get(this, :upgradableRTSLayerHudPaintable), :textX), JR.get(JR.get(this, :upgradableRTSLayerHudPaintable), :costY), 0])
    end)
  end


  def jm_setCost(this, p_cost) when (is_binary(p_cost) or is_nil(p_cost)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cost, p_cost)
        JR.put(this, :cost, JR.lget(f, :cost))
    end)
  end

  def jm_setCost(this, a1), do: JR.scall(RTSLayerCompositePaintable, :jm_setCost, [this, a1])


  def jm_getCost(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :cost)})
    end)
  end
end


