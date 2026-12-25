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
# package org.allbinary.media.graphics.geography.pathfinding

defmodule PathFindingInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [PathFindingInfoInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addStartPathFindingNode), do: PathFindingNode
  def jparam_type(:jm_addEndPathFindingNode), do: PathFindingNode
  def jparam_type(:jm_setPathFinder), do: GeographicPathFinderBase
  def jparam_type(_), do: nil

def jstatic_NULL_PATH_FINDING_INFO(), do: JR.static_get(__MODULE__, :NULL_PATH_FINDING_INFO, fn -> nil end)
  def jstatic_set_NULL_PATH_FINDING_INFO(value), do: JR.static_put(__MODULE__, :NULL_PATH_FINDING_INFO, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_PATH_FINDING_INFO, fn -> jstatic_set_NULL_PATH_FINDING_INFO(PathFindingInfo.jnew(PathFindingNodeCostInfoFactoryBase.jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE(), JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []), JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :pathFinder, nil)
    JR.put(this, :startPathFindingNodeList, nil)
    JR.put(this, :endPathFindingNodeList, nil)
    JR.put(this, :pathFindingNodeCostInfoFactoryInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :pathFinder, GeographicPathFinderBase.jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE())
        
        
        
    nil
  end


  def jnew(p_pathFindingNodeCostInfoFactoryInterface, p_startPathFindingNodeList, p_endPathFindingNodeList) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_pathFindingNodeCostInfoFactoryInterface, p_startPathFindingNodeList, p_endPathFindingNodeList)
    this
  end

  def jinit(this, p_pathFindingNodeCostInfoFactoryInterface, p_startPathFindingNodeList, p_endPathFindingNodeList) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :pathFindingNodeCostInfoFactoryInterface, p_pathFindingNodeCostInfoFactoryInterface)
        JR.rput(this, :startPathFindingNodeList, p_startPathFindingNodeList)
        JR.rput(this, :endPathFindingNodeList, p_endPathFindingNodeList)
    end)
  end


  def jm_getStartPathFindingNodeList(this) do
    _ = this
    JR.get(this, :startPathFindingNodeList)
  end


  def jm_getEndPathFindingNodeList(this) do
    _ = this
    JR.get(this, :endPathFindingNodeList)
  end


  def jm_getPathFinder(this) do
    _ = this
    JR.get(this, :pathFinder)
  end


  def jm_addStartPathFindingNode(this, p_startPathFindingNode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :startPathFindingNodeList), :jm_add, [p_startPathFindingNode])
    end)
  end


  def jm_addEndPathFindingNode(this, p_endPathFindingNode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :endPathFindingNodeList), :jm_add, [p_endPathFindingNode])
    end)
  end


  def jm_setPathFinder(this, p_pathFinder) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :pathFinder, p_pathFinder)
    end)
  end


  def jm_getPathFindingNodeCostInfoFactoryInterface(this) do
    _ = this
    JR.get(this, :pathFindingNodeCostInfoFactoryInterface)
  end
end


