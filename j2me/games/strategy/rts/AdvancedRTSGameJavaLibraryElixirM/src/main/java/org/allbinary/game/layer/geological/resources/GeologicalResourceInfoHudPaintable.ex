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

  def jsuper(), do: WaypointInfoHudPaintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil

def jstatic_RESOURCES(), do: JR.static_get(__MODULE__, :RESOURCES, fn -> "Resources: " end)
  def jstatic_set_RESOURCES(value), do: JR.static_put(__MODULE__, :RESOURCES, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :keyvalueDrawString, nil)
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
        JR.put(this, :keyvalueDrawString, KeyValueDrawCharArray.jnew(GeologicalResourceInfoHudPaintable.jstatic_RESOURCES(), JR.get(this, :textX)))
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.scall(WaypointInfoHudPaintable, :jm_updateMeasurement, [this, JR.lget(f, :graphics)])
        JR.lset(f, :font, JR.call(JR.lget(f, :graphics), :jm_getFont, []))
        JR.put(this, :fontHeight, ((2 * JR.call(JR.lget(f, :font), :jm_getHeight, []))))
    end)
  end


  def jm_updateSelectionInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(WaypointInfoHudPaintable, :jm_updateSelectionInfo, [this])
        JR.lset(f, :rtsLayer, JR.get(this, :rtsLayerP))
        JR.lset(f, :list, JR.call(JR.get(JR.lget(f, :rtsLayer), :geographicMapCellPositionAreaBase), :jm_getOccupyingGeographicMapCellPositionList, []))
        JR.lset(f, :total, 0)
        JR.lset(f, :index, JR.call(JR.lget(f, :list), :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :geographicMapCellPosition, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :total, JR.int32(JR.lget(f, :total) + JR.call(JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getGeologicalResource, []), :jm_getTotal, [])))
        end)
        JR.call(JR.get(this, :keyvalueDrawString), :jm_update, [JR.call(JR.call(this, :jm_getPrimitiveLongUtil, []), :jm_getCharArray, [JR.lget(f, :total)]), JR.call(JR.call(this, :jm_getPrimitiveLongUtil, []), :jm_getCurrentTotalDigits, [])])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.scall(WaypointInfoHudPaintable, :jm_paint, [this, JR.lget(f, :graphics)])
        JR.call(JR.get(this, :keyvalueDrawString), :jm_paint, [JR.lget(f, :graphics), (JR.add(JR.get(this, :y), JR.get(this, :fontHeight)))])
    end)
  end
end


