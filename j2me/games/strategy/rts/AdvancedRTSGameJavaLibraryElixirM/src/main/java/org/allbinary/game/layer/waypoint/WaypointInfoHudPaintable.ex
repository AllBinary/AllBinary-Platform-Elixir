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
# package org.allbinary.game.layer.waypoint

defmodule WaypointInfoHudPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SelectionHudPaintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_setRtsLayer), do: RTSLayer
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :keyvalueDrawString, nil)
    JR.put(this, :rtsLayerP, nil)
    JR.put(this, :textLine2Y, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :rtsLayerP, NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER())
        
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
      SelectionHudPaintable.jinit(this)
      jinitfields(this)
        JR.rput(this, :keyvalueDrawString, KeyValueDrawString.jnew("Owner: ", JR.get(this, :textX)))
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(SelectionHudPaintable, :jm_updateMeasurement, [this, p_graphics])
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :textLine2Y, (JR.add(JR.get(this, :y), JR.call(l_font, :jm_getHeight, []))))
    end)
  end


  def jm_updateSelectionInfo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rtsLayer = JR.get(this, :rtsLayerP)
        JR.call(this, :jm_setName, [JR.call(l_rtsLayer, :jm_getName, [])])
        JR.call(this, :jm_setAnimationInterface, [JR.call(l_rtsLayer, :jm_getVerticleBuildAnimationInterface, [])])
        JR.call(JR.get(this, :keyvalueDrawString), :jm_update, [JR.call(JR.call(l_rtsLayer, :jm_getParentLayer, []), :jm_getName, [])])
    end)
  end


  def jm_setRtsLayer(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :rtsLayerP, p_rtsLayer)
    end)
  end


  def jm_getRtsLayer(this) do
    _ = this
    JR.get(this, :rtsLayerP)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(SelectionHudPaintable, :jm_paint, [this, p_graphics])
        JR.call(JR.get(this, :keyvalueDrawString), :jm_paint, [p_graphics, JR.get(this, :textLine2Y)])
        JR.call(JR.call(this, :jm_getAnimationInterface, []), :jm_paintXY, [p_graphics, JR.get(this, :imageX), JR.get(this, :y)])
    end)
  end
end


