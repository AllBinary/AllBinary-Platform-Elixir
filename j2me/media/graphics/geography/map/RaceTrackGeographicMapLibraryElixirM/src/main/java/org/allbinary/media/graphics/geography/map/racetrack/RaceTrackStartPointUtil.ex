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
# package org.allbinary.media.graphics.geography.map.racetrack

defmodule RaceTrackStartPointUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_get, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_get(p_geographicMapInterface, p_pathFindingInfo, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = nil
        l_list = JR.call(p_pathFindingInfo, :jm_getStartPathFindingNodeList, [])
        l_startPathFindingNode = JR.call(l_list, :jm_get, [p_index])
        l_geographicMapCellPosition = JR.get(l_startPathFindingNode, :geographicMapCellPosition)
        l_point = JR.call(l_geographicMapCellPosition, :jm_getPoint, [])
        throw({:jreturn, JR.call(PointFactory.jm_getInstance(), :jm_createXY, [JR.call(l_point, :jm_getX, []), JR.int32(JR.call(l_point, :jm_getY, []) + JR.call(JR.call(p_geographicMapInterface, :jm_getAllBinaryTiledLayer, []), :jm_getHalfCellHeight, []))])})
    end)
  end
end


