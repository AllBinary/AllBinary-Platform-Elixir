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

defmodule RTSLayerCompositePaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: Paintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_update), do: RTSLayer
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_setUpgradeCost), do: String
  def jparam_type(:jm_setDownGradeCost), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :upgradeCost, nil)
    JR.put(this, :downGradeCost, nil)
    JR.put(this, :UPGRADE, nil)
    JR.put(this, :DOWNGRADE, nil)
    JR.put(this, :upgradableRTSLayerHudPaintable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :upgradeCost, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.put(this, :downGradeCost, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.put(this, :UPGRADE, "Up: $")
        JR.put(this, :DOWNGRADE, "Down: $-")
        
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
      Paintable.jinit(this)
      jinitfields(this)
        JR.put(this, :upgradableRTSLayerHudPaintable, JR.lget(f, :upgradableRTSLayerHudPaintable))
    end)
  end


  def jm_update(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        if JR.call(JR.lget(f, :rtsLayer), :jm_isUpgradeable, []) do
            JR.call(this, :jm_setUpgradeCost, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :UPGRADE)]), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :rtsLayer), :jm_getUpgradeCost, []))]), :jm_toString, [])])
        else
            JR.call(this, :jm_setUpgradeCost, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
        end
        if JR.call(JR.lget(f, :rtsLayer), :jm_isDowngradeable, []) do
            JR.call(this, :jm_setDownGradeCost, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :DOWNGRADE)]), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :rtsLayer), :jm_getDowngradeCost, []))]), :jm_toString, [])])
        else
            JR.call(this, :jm_setDownGradeCost, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
        end
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.call(JR.lget(f, :graphics), :jm_drawString, [JR.call(this, :jm_getDownGradeCost, []), JR.get(JR.get(this, :upgradableRTSLayerHudPaintable), :textX), JR.get(JR.get(this, :upgradableRTSLayerHudPaintable), :costY1), 0])
        JR.call(JR.lget(f, :graphics), :jm_drawString, [JR.call(this, :jm_getUpgradeCost, []), JR.get(JR.get(this, :upgradableRTSLayerHudPaintable), :textX), JR.get(JR.get(this, :upgradableRTSLayerHudPaintable), :costY), 0])
    end)
  end


  def jm_setUpgradeCost(this, p_upgradeCost) when (is_binary(p_upgradeCost) or is_nil(p_upgradeCost)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :upgradeCost, p_upgradeCost)
        JR.put(this, :upgradeCost, JR.lget(f, :upgradeCost))
    end)
  end

  def jm_setUpgradeCost(this, a1), do: JR.scall(Paintable, :jm_setUpgradeCost, [this, a1])


  def jm_getUpgradeCost(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :upgradeCost)})
    end)
  end


  def jm_setDownGradeCost(this, p_downGradeCost) when (is_binary(p_downGradeCost) or is_nil(p_downGradeCost)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :downGradeCost, p_downGradeCost)
        JR.put(this, :downGradeCost, JR.lget(f, :downGradeCost))
    end)
  end

  def jm_setDownGradeCost(this, a1), do: JR.scall(Paintable, :jm_setDownGradeCost, [this, a1])


  def jm_getDownGradeCost(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :downGradeCost)})
    end)
  end
end


