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
# package org.allbinary.media.graphics.geography.map.event

defmodule GeographicMapCellPositionEventUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_update), do: GeographicMapCellPositionTracking
  def jparam_type(:jm_remove), do: GeographicMapCellPositionTracking
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :geographicMapCellPositionEvent, nil)
    JR.put(this, :geographicMapCellPositionEventHandler, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.put(this, :geographicMapCellPositionEventHandler, GeographicMapCellPositionEventHandler.jm_getInstance())
    nil
  end


  def jnew(p_anyType) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_anyType)
    this
  end

  def jinit(this, p_anyType) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :anyType, p_anyType)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :geographicMapCellPositionEvent, GeographicMapCellPositionEvent.jnew(JR.lget(f, :anyType), JR.get(CellPositionFactory.jm_getInstance(), :NONE)))
    end)
  end


  def jm_update(this, p_geographicMapCellPositionTracking) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPositionTracking, p_geographicMapCellPositionTracking)
        JR.call(JR.get(this, :geographicMapCellPositionEvent), :jm_setGeographicMapCellPosition, [JR.call(JR.lget(f, :geographicMapCellPositionTracking), :jm_getCurrentGeographicMapCellPosition, [])])
        JR.call(JR.get(this, :geographicMapCellPositionEventHandler), :jm_fireEvent, [JR.get(this, :geographicMapCellPositionEvent)])
    end)
  end


  def jm_remove(this, p_geographicMapCellPositionTracking) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPositionTracking, p_geographicMapCellPositionTracking)
        JR.call(JR.get(this, :geographicMapCellPositionEvent), :jm_setGeographicMapCellPosition, [JR.call(JR.lget(f, :geographicMapCellPositionTracking), :jm_getCurrentGeographicMapCellPosition, [])])
        JR.call(JR.get(this, :geographicMapCellPositionEventHandler), :jm_fireRemoveEvent, [JR.get(this, :geographicMapCellPositionEvent)])
    end)
  end
end


