# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

defmodule WaypointLayerInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getMoveOutOfBuildAreaPath), do: GeographicMapCellPosition
  def jparam_type(:jm_setClosestGeographicMapCellHistory), do: BasicArrayList
  def jparam_type(:jm_teleportTo), do: GeographicMapCellPosition
  def jparam_type(:jm_trackTo), do: String
  def jparam_type(_), do: nil



  def jm_init(this, p_geographicMapCellHistory, p_geographicMapCellPositionBasicArrayList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellHistory, p_geographicMapCellHistory)
      JR.lset(f, :geographicMapCellPositionBasicArrayList, p_geographicMapCellPositionBasicArrayList)
      throw({:jexception, JR.exception("AbstractMethodError", "init")})
    end)
  end


  def jm_getMoveOutOfBuildAreaPath(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
      throw({:jexception, JR.exception("AbstractMethodError", "getMoveOutOfBuildAreaPath")})
    end)
  end


  def jm_setClosestGeographicMapCellHistory(this, p_pathsList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathsList, p_pathsList)
      throw({:jexception, JR.exception("AbstractMethodError", "setClosestGeographicMapCellHistory")})
    end)
  end


  def jm_teleportTo(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
      throw({:jexception, JR.exception("AbstractMethodError", "teleportTo")})
    end)
  end


  def jm_setLoad(this, p_resource) when is_integer(p_resource) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :resource, p_resource)
      throw({:jexception, JR.exception("AbstractMethodError", "setLoad")})
    end)
  end


  def jm_getSurroundingGeographicMapCellPositionList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getSurroundingGeographicMapCellPositionList")})
    end)
  end


  def jm_isSelected(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isSelected")})
    end)
  end


  def jm_shouldAddWaypointFromBuilding(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "shouldAddWaypointFromBuilding")})
    end)
  end


  def jm_isShowMoreCaptionStates(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isShowMoreCaptionStates")})
    end)
  end


  def jm_trackTo(this, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :reason, p_reason)
      throw({:jexception, JR.exception("AbstractMethodError", "trackTo")})
    end)
  end


  def jm_trackToDXY(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
      throw({:jexception, JR.exception("AbstractMethodError", "trackToDXY")})
    end)
  end


  def jm_buildingChase(this, p_allbinaryLayer, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allbinaryLayer, p_allbinaryLayer)
      JR.lset(f, :cellPosition, p_cellPosition)
      throw({:jexception, JR.exception("AbstractMethodError", "buildingChase")})
    end)
  end


  def jm_getTrackingEvent(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTrackingEvent")})
    end)
  end


  def jm_allStop(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "allStop")})
    end)
  end


  def jm_isWaypointListEmptyOrOnlyTargets(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isWaypointListEmptyOrOnlyTargets")})
    end)
  end


  def jm_getCurrentGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getCurrentGeographicMapCellPosition")})
    end)
  end


  def jm_getTopLeftGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTopLeftGeographicMapCellPosition")})
    end)
  end


  def jm_getCaptionAnimationHelper(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getCaptionAnimationHelper")})
    end)
  end


  def jm_getWaypointBehavior(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getWaypointBehavior")})
    end)
  end


  def jm_getWaypointLogHelper(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getWaypointLogHelper")})
    end)
  end


  def jm_getWaypoint2LogHelper(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getWaypoint2LogHelper")})
    end)
  end


  def jm_getWaypointRunnableLogHelper(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getWaypointRunnableLogHelper")})
    end)
  end
end


