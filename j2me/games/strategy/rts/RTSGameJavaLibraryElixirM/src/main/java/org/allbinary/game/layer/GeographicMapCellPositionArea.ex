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

defmodule GeographicMapCellPositionArea do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: GeographicMapCellPositionAreaBase
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_update), do: BasicGeographicMap
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :cellPositionsUtil, nil)
    JR.put(this, :layerCoveringCellPositionsUtil, nil)
    JR.put(this, :reusableOccupyingGeographicMapCellPositionList, nil)
    JR.put(this, :reusableSurroundingGeographicMapCellPositionList, nil)
    JR.put(this, :surroundingCircularIndexUtil, nil)
    JR.put(this, :layerInterface, nil)
    JR.put(this, :LIST, nil)
    JR.put(this, :occupyingGeographicMapCellPositionList, nil)
    JR.put(this, :surroundingGeographicMapCellPositionList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :cellPositionsUtil, CellPositionsUtil.jm_getInstance())
        JR.put(this, :layerCoveringCellPositionsUtil, LayerCoveringCellPositionsUtil.jm_getInstance())
        JR.put(this, :reusableOccupyingGeographicMapCellPositionList, BasicArrayListS.jnew(4))
        JR.put(this, :reusableSurroundingGeographicMapCellPositionList, BasicArrayListS.jnew(12))
        JR.put(this, :surroundingCircularIndexUtil, CircularIndexUtil.jm_createInstance(0))
        
        JR.put(this, :LIST, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))
        JR.put(this, :occupyingGeographicMapCellPositionList, JR.get(this, :LIST))
        JR.put(this, :surroundingGeographicMapCellPositionList, JR.get(this, :LIST))
    nil
  end


  def jnew(p_layerInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layerInterface)
    this
  end

  def jinit(this, p_layerInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :layerInterface, p_layerInterface)
      GeographicMapCellPositionAreaBase.jinit(this)
      jinitfields(this)
        JR.put(this, :layerInterface, JR.lget(f, :layerInterface))
    end)
  end


  def jm_update(this, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
        JR.put(this, :occupyingGeographicMapCellPositionList, JR.call(JR.get(this, :layerCoveringCellPositionsUtil), :jm_getAllXY, [JR.lget(f, :geographicMapInterface), JR.get(this, :layerInterface), JR.call(JR.get(this, :layerInterface), :jm_getXP, []), JR.call(JR.get(this, :layerInterface), :jm_getYP, []), JR.get(this, :reusableOccupyingGeographicMapCellPositionList)]))
        JR.put(this, :surroundingGeographicMapCellPositionList, JR.call(JR.get(this, :cellPositionsUtil), :jm_getAllSurrounding, [JR.lget(f, :geographicMapInterface), JR.get(this, :occupyingGeographicMapCellPositionList), JR.get(this, :reusableSurroundingGeographicMapCellPositionList)]))
        JR.call(JR.get(this, :surroundingCircularIndexUtil), :jm_setSize, [JR.call(JR.get(this, :surroundingGeographicMapCellPositionList), :jm_size, [])])
    end)
  end


  def jm_getOccupyingGeographicMapCellPositionList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :occupyingGeographicMapCellPositionList)})
    end)
  end


  def jm_getSurroundingGeographicMapCellPositionList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :surroundingGeographicMapCellPositionList)})
    end)
  end


  def jm_getNextSurroundingGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :geographicMapCellPosition, JR.call(JR.get(this, :surroundingGeographicMapCellPositionList), :jm_get, [JR.call(JR.get(this, :surroundingCircularIndexUtil), :jm_getIndex, [])]))
        JR.call(JR.get(this, :surroundingCircularIndexUtil), :jm_next, [])
        throw({:jreturn, JR.lget(f, :geographicMapCellPosition)})
    end)
  end
end


