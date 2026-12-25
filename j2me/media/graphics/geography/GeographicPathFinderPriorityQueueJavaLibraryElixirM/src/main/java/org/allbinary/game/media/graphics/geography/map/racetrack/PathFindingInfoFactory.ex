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

  def jrc(), do: 1
  def jsuper(), do: BasePathFindingInfoFactory
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_initMax, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)
def jstatic_MAX(), do: JR.static_get(__MODULE__, :MAX, fn -> 32768 end)
  def jstatic_set_MAX(value), do: JR.static_put(__MODULE__, :MAX, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PathFindingInfoFactory.jnew()) end)
    end)
    nil
  end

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
    JR.class_init(__MODULE__)
    PathFindingInfoFactory.jstatic_instance()
  end


  def jm_initMax(p_max) when is_integer(p_max) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        PathFindingInfoFactory.jstatic_set_MAX(p_max)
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
        JR.rput(this, :pathFindingInfo, PathFindingInfo.jnew(PathFindingNodeCostInfoFactory.jnew(PathFindingInfoFactory.jstatic_MAX()), BasicArrayListS.jnew(1), BasicArrayListS.jnew(1)))
        JR.rput(this, :pathFinder, PathFinder.jnew())
    end)
  end


  def jm_getInstancePathFindingInfo(this, p_geographicMapInterface, p_mapArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_pathFindingInfo = PathFindingInfo.jnew(JR.call(JR.get(this, :pathFindingInfo), :jm_getPathFindingNodeCostInfoFactoryInterface, []), BasicArrayListS.jnew(1), BasicArrayListS.jnew(1))
        JR.call(RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance(), :jm_init, [])
        JR.call(this, :jm_init, [p_geographicMapInterface, l_pathFindingInfo, p_mapArray])
        JR.call(JR.get(this, :pathFinder), :jm_init, [p_geographicMapInterface])
        JR.call(l_pathFindingInfo, :jm_setPathFinder, [JR.get(this, :pathFinder)])
        throw({:jreturn, l_pathFindingInfo})
    end)
  end


  def jm_init(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasePathFindingInfoFactory, :jm_init, [this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray])
        __MODULE__.jm_buildPathFindingNodes(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray)
    end)
  end


  def jm_buildPathFindingNodesForCellPosition(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray, p_cellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_buildPathFindingNodes(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCellPositionFactory = JR.call(p_geographicMapInterface, :jm_getGeographicMapCellPositionFactory, [])
        l_allBinaryTiledLayer = JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
        l_totalColumns = JR.call(l_allBinaryTiledLayer, :jm_getColumns, [])
        l_totalRows = JR.call(l_allBinaryTiledLayer, :jm_getRows, [])
        (jloop_n71982 = fn jloop_n71982, l_column ->
          if (l_column < l_totalColumns) do
            (jloop_n71990 = fn jloop_n71990, l_row ->
              if (l_row < l_totalRows) do
                __MODULE__.jm_buildPathFindingNodesForCellPosition(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray, JR.call(l_geographicMapCellPositionFactory, :jm_getAt, [l_column, l_row]))
                jloop_n71990.(jloop_n71990, JR.int32(l_row + 1))
              end
            end
            jloop_n71990.(jloop_n71990, 0))
            jloop_n71982.(jloop_n71982, JR.int32(l_column + 1))
          end
        end
        jloop_n71982.(jloop_n71982, 0))
    end)
  end
end


