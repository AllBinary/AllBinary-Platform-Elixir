#
# AllBinary Open License Version 1
# Copyright (c) 2006 AllBinary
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

defmodule PathFindingNodeCost do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: PathFindingNode
  def jinterfaces(), do: [Comparable]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setPathFindingNodeCostInfo), do: PathFindingNodeCostInfo
  def jparam_type(:jm_compareTo), do: PathFindingNodeCost
  def jparam_type(_), do: nil

def jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY(), do: JR.static_get(__MODULE__, :NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY, fn -> JR.anew_of(0, fn -> JR.anew(0, nil) end) end)
  def jstatic_set_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY(value), do: JR.static_put(__MODULE__, :NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonSeps, nil)
    JR.put(this, :pathFindingNodeCostInfoP, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :commonSeps, CommonSeps.jm_getInstance())
        
    nil
  end


  def jnew(p_parent, p_geographicMapCellPosition, p_pathFindingNodeCostInfo) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_parent, p_geographicMapCellPosition, p_pathFindingNodeCostInfo)
    this
  end

  def jinit(this, p_parent, p_geographicMapCellPosition, p_pathFindingNodeCostInfo) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :parent, p_parent)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
      JR.lset(f, :pathFindingNodeCostInfo, p_pathFindingNodeCostInfo)
        PathFindingNode.jinit(this, JR.lget(f, :parent), JR.lget(f, :geographicMapCellPosition))
        PathFindingNodeCost.jinitfields(this)
        JR.put(this, :pathFindingNodeCostInfoP, JR.lget(f, :pathFindingNodeCostInfo))
        if (JR.get(this, :geographicMapCellPosition) == nil) do
            throw({:jexception, JR.exception("Exception", "No GeographicMapCellPosition")})
        end
        if (JR.call(this, :jm_getPathFindingNodeCostInfo, []) == nil) do
            throw({:jexception, JR.exception("Exception", "No PathFindingNodeCostInfo")})
        end
    end)
  end


  def jm_getPathFindingNodeCostInfo(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :pathFindingNodeCostInfoP)})
    end)
  end


  def jm_setPathFindingNodeCostInfo(this, p_pathFindingNodeCostInfo) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingNodeCostInfo, p_pathFindingNodeCostInfo)
        JR.put(this, :pathFindingNodeCostInfoP, JR.lget(f, :pathFindingNodeCostInfo))
    end)
  end


  def jm_compareTo(this, p_pathFindingNodeCost) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingNodeCost, p_pathFindingNodeCost)
        throw({:jreturn, JR.call(JR.get(this, :pathFindingNodeCostInfoP), :jm_compareTo, [JR.get(JR.lget(f, :pathFindingNodeCost), :pathFindingNodeCostInfoP)])})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.class_name(this)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :COLON_SEP)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.call(this, :jm_getPathFindingNodeCostInfo, []), :jm_toString, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Path: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(this, :geographicMapCellPosition), :jm_toString, [])])
        JR.lset(f, :pathFindingNode, JR.get(this, :parent))
        JR.jwhile(fn -> (JR.lget(f, :pathFindingNode) != nil) end, fn ->
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(JR.lget(f, :pathFindingNode), :geographicMapCellPosition), :jm_toString, [])])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
            JR.lset(f, :pathFindingNode, JR.get(JR.lget(f, :pathFindingNode), :parent))
        end)
        throw({:jreturn, JR.call(JR.lget(f, :stringBuffer), :jm_toString, [])})
    end)
  end
end


