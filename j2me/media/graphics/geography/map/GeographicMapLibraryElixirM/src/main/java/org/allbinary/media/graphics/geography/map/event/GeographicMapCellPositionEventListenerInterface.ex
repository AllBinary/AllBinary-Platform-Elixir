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

defmodule GeographicMapCellPositionEventListenerInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [EventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onGeographicMapCellPositionEvent), do: GeographicMapCellPositionEvent
  def jparam_type(:jm_onRemoveGeographicMapCellPositionEvent), do: GeographicMapCellPositionEvent
  def jparam_type(_), do: nil



  def jm_onGeographicMapCellPositionEvent(this, p_geographicMapCellPositionEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPositionEvent, p_geographicMapCellPositionEvent)
      throw({:jexception, JR.exception("AbstractMethodError", "onGeographicMapCellPositionEvent")})
    end)
  end


  def jm_onRemoveGeographicMapCellPositionEvent(this, p_geographicMapCellPositionEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPositionEvent, p_geographicMapCellPositionEvent)
      throw({:jexception, JR.exception("AbstractMethodError", "onRemoveGeographicMapCellPositionEvent")})
    end)
  end
end


