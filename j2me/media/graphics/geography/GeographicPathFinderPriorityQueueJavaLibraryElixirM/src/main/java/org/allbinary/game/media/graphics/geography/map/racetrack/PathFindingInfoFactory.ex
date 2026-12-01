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
# package org.allbinary.game.media.graphics.geography.map.racetrack

#1.4.2
defmodule PathFindingInfoFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: BasePathFindingInfoFactory
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_initMax, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> PathFindingInfoFactory.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)
def jstatic_MAX(), do: JR.static_get(__MODULE__, :MAX, fn -> 32768 end)
  def jstatic_set_MAX(value), do: JR.static_put(__MODULE__, :MAX, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :pathFindingInfo, nil)
    JR.put(this, :pathFinder, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, PathFindingInfoFactory.jstatic_instance()})
    end)
  end


  def jm_initMax(p_max) when is_integer(p_max) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :max, p_max)
        PathFindingInfoFactory.jstatic_set_MAX(JR.lget(f, :max))
    end)
  end

  def jm_initMax(a1), do: JR.scall(BasePathFindingInfoFactory, :jm_initMax, [a1])


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BasePathFindingInfoFactory.jinit(this)
      jinitfields(this)
        JR.put(this, :pathFindingInfo, PathFindingInfo.jnew(PathFindingNodeCostInfoFactory.jnew(PathFindingInfoFactory.jstatic_MAX()), BasicArrayListS.jnew(1), BasicArrayListS.jnew(1)))
        JR.put(this, :pathFinder, PathFinder.jnew())
    end)
  end


  def jm_getInstancePathFindingInfo(this, p_geographicMapInterface, p_mapArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :mapArray, p_mapArray)
        JR.lset(f, :pathFindingInfo, PathFindingInfo.jnew(JR.call(JR.get(this, :pathFindingInfo), :jm_getPathFindingNodeCostInfoFactoryInterface, []), BasicArrayListS.jnew(1), BasicArrayListS.jnew(1)))
        JR.call(RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance(), :jm_init, [])
        JR.call(this, :jm_init, [JR.lget(f, :geographicMapInterface), JR.lget(f, :pathFindingInfo), JR.lget(f, :mapArray)])
        JR.call(JR.get(this, :pathFinder), :jm_init, [JR.lget(f, :geographicMapInterface)])
        JR.call(JR.lget(f, :pathFindingInfo), :jm_setPathFinder, [JR.get(this, :pathFinder)])
        throw({:jreturn, JR.lget(f, :pathFindingInfo)})
    end)
  end


  def jm_init(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :mapArray, p_mapArray)
        JR.scall(BasePathFindingInfoFactory, :jm_init, [this, JR.lget(f, :geographicMapInterface), JR.lget(f, :pathFindingInfo), JR.lget(f, :mapArray)])
        JR.call(this, :jm_buildPathFindingNodes, [JR.lget(f, :geographicMapInterface), JR.lget(f, :pathFindingInfo), JR.lget(f, :mapArray)])
    end)
  end


  def jm_buildPathFindingNodesForCellPosition(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :mapArray, p_mapArray)
      JR.lset(f, :cellPosition, p_cellPosition)
        nil
    end)
  end


  def jm_buildPathFindingNodes(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :mapArray, p_mapArray)
        JR.lset(f, :geographicMapCellPositionFactory, JR.call(JR.lget(f, :geographicMapInterface), :jm_getGeographicMapCellPositionFactory, []))
        JR.lset(f, :allBinaryTiledLayer, JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []))
        JR.lset(f, :totalColumns, JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getColumns, []))
        JR.lset(f, :totalRows, JR.call(JR.lget(f, :allBinaryTiledLayer), :jm_getRows, []))
        JR.lset(f, :column, 0)
        JR.jfor(fn -> (JR.lget(f, :column) < JR.lget(f, :totalColumns)) end, fn -> JR.lpostinc(f, :column, 1) end, fn ->
            JR.lset(f, :row, 0)
            JR.jfor(fn -> (JR.lget(f, :row) < JR.lget(f, :totalRows)) end, fn -> JR.lpostinc(f, :row, 1) end, fn ->
                JR.call(this, :jm_buildPathFindingNodesForCellPosition, [JR.lget(f, :geographicMapInterface), JR.lget(f, :pathFindingInfo), JR.lget(f, :mapArray), JR.call(JR.lget(f, :geographicMapCellPositionFactory), :jm_getAt, [JR.lget(f, :column), JR.lget(f, :row)])])
            end)
        end)
    end)
  end
end


