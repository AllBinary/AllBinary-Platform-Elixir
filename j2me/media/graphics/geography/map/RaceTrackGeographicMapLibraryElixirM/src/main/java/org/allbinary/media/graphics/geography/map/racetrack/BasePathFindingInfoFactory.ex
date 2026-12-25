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

defmodule BasePathFindingInfoFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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


  def jm_init(this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(p_geographicMapInterface, :jm_getGeographicMapCellPositionFactory, []), :jm_visit, [RaceTrackGeographicMapCellPositionFactoryInitVisitor.jnew(this, this, p_geographicMapInterface, p_pathFindingInfo, p_mapArray)])
    end)
  end


  def jm_addStartPathFindingNode(this, p_pathFindingInfo, p_startGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_pathFindingInfo, :jm_addStartPathFindingNode, [PathFindingNode.jnew(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT), p_startGeographicMapCellPosition)])
    end)
  end


  def jm_addEndPathFindingNode(this, p_pathFindingInfo, p_endGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_pathFindingInfo, :jm_addEndPathFindingNode, [PathFindingNode.jnew(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT), p_endGeographicMapCellPosition)])
    end)
  end


  def jm_getInstancePathFindingInfo(this, p_geographicMapInterface, p_graphArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


