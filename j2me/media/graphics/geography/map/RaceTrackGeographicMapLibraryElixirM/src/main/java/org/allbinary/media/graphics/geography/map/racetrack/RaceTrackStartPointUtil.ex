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
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :index, p_index)
        JR.lset(f, :list, JR.call(JR.lget(f, :pathFindingInfo), :jm_getStartPathFindingNodeList, []))
        JR.lset(f, :startPathFindingNode, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
        JR.lset(f, :geographicMapCellPosition, JR.get(JR.lget(f, :startPathFindingNode), :geographicMapCellPosition))
        JR.lset(f, :point, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getPoint, []))
        throw({:jreturn, JR.call(PointFactory.jm_getInstance(), :jm_createXY, [JR.call(JR.lget(f, :point), :jm_getX, []), JR.add(JR.call(JR.lget(f, :point), :jm_getY, []), JR.call(JR.call(JR.lget(f, :geographicMapInterface), :jm_getAllBinaryTiledLayer, []), :jm_getHalfCellHeight, []))])})
    end)
  end
end


