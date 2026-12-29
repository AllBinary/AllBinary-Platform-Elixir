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
# package org.allbinary.game.layer.geological.resources

defmodule GeologicalResourceInfoHudPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: WaypointInfoHudPaintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil

def jstatic_RESOURCES(), do: "Resources: "
  def jstatic_set_RESOURCES(value), do: JR.static_put(__MODULE__, :RESOURCES, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :keyvalueDrawString_pGeologicalResourceInfoHudPaintable, nil)
    JR.put(this, :fontHeight, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.put(this, :fontHeight, 0)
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
      WaypointInfoHudPaintable.jinit(this)
      jinitfields(this)
        JR.rput(this, :keyvalueDrawString_pGeologicalResourceInfoHudPaintable, KeyValueDrawCharArray.jnew(GeologicalResourceInfoHudPaintable.jstatic_RESOURCES(), JR.get(this, :textX)))
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(WaypointInfoHudPaintable, :jm_updateMeasurement, [this, p_graphics])
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :fontHeight, ((2 * JR.call(l_font, :jm_getHeight, []))))
    end)
  end


  def jm_updateSelectionInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(WaypointInfoHudPaintable, :jm_updateSelectionInfo, [this])
        l_rtsLayer = JR.get(this, :rtsLayerP)
        l_list = JR.call(JR.get(l_rtsLayer, :geographicMapCellPositionAreaBase), :jm_getOccupyingGeographicMapCellPositionList, [])
        JR.lset(f, :total, 0)
        JR.lset(f, :index, JR.call(l_list, :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            l_geographicMapCellPosition = JR.call(l_list, :jm_get, [JR.lget(f, :index)])
            JR.lset(f, :total, JR.int32(JR.lget(f, :total) + JR.call(JR.call(l_geographicMapCellPosition, :jm_getGeologicalResource, []), :jm_getTotal, [])))
        end)
        JR.call(JR.get(this, :keyvalueDrawString_pGeologicalResourceInfoHudPaintable), :jm_update, [JR.call(JR.call(this, :jm_getPrimitiveLongUtil, []), :jm_getCharArray, [JR.lget(f, :total)]), JR.call(JR.call(this, :jm_getPrimitiveLongUtil, []), :jm_getCurrentTotalDigits, [])])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(WaypointInfoHudPaintable, :jm_paint, [this, p_graphics])
        JR.call(JR.get(this, :keyvalueDrawString_pGeologicalResourceInfoHudPaintable), :jm_paint, [p_graphics, (JR.add(JR.get(this, :y), JR.get(this, :fontHeight)))])
    end)
  end
end


