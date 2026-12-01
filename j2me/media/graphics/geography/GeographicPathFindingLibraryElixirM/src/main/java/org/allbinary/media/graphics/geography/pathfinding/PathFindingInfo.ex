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

  def jsuper(), do: JObject
  def jinterfaces(), do: [PathFindingInfoInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addStartPathFindingNode), do: PathFindingNode
  def jparam_type(:jm_addEndPathFindingNode), do: PathFindingNode
  def jparam_type(:jm_setPathFinder), do: GeographicPathFinderBase
  def jparam_type(_), do: nil

def jstatic_NULL_PATH_FINDING_INFO(), do: JR.static_get(__MODULE__, :NULL_PATH_FINDING_INFO, fn -> PathFindingInfo.jnew(PathFindingNodeCostInfoFactoryBase.jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE(), JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []), JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, [])) end)
  def jstatic_set_NULL_PATH_FINDING_INFO(value), do: JR.static_put(__MODULE__, :NULL_PATH_FINDING_INFO, value)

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
        JR.put(this, :pathFinder, GeographicPathFinderBase.jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE())
        
        
        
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
      JR.lset(f, :pathFindingNodeCostInfoFactoryInterface, p_pathFindingNodeCostInfoFactoryInterface)
      JR.lset(f, :startPathFindingNodeList, p_startPathFindingNodeList)
      JR.lset(f, :endPathFindingNodeList, p_endPathFindingNodeList)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :pathFindingNodeCostInfoFactoryInterface, JR.lget(f, :pathFindingNodeCostInfoFactoryInterface))
        JR.put(this, :startPathFindingNodeList, JR.lget(f, :startPathFindingNodeList))
        JR.put(this, :endPathFindingNodeList, JR.lget(f, :endPathFindingNodeList))
    end)
  end


  def jm_getStartPathFindingNodeList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :startPathFindingNodeList)})
    end)
  end


  def jm_getEndPathFindingNodeList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :endPathFindingNodeList)})
    end)
  end


  def jm_getPathFinder(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :pathFinder)})
    end)
  end


  def jm_addStartPathFindingNode(this, p_startPathFindingNode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :startPathFindingNode, p_startPathFindingNode)
        JR.call(JR.get(this, :startPathFindingNodeList), :jm_add, [JR.lget(f, :startPathFindingNode)])
    end)
  end


  def jm_addEndPathFindingNode(this, p_endPathFindingNode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :endPathFindingNode, p_endPathFindingNode)
        JR.call(JR.get(this, :endPathFindingNodeList), :jm_add, [JR.lget(f, :endPathFindingNode)])
    end)
  end


  def jm_setPathFinder(this, p_pathFinder) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFinder, p_pathFinder)
        JR.put(this, :pathFinder, JR.lget(f, :pathFinder))
    end)
  end


  def jm_getPathFindingNodeCostInfoFactoryInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :pathFindingNodeCostInfoFactoryInterface)})
    end)
  end
end


