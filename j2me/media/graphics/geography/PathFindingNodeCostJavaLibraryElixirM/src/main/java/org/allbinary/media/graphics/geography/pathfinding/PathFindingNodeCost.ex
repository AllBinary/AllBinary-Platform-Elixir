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

  def jrc(), do: 1
  def jsuper(), do: PathFindingNode
  def jinterfaces(), do: [Comparable]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setPathFindingNodeCostInfo), do: PathFindingNodeCostInfo
  def jparam_type(:jm_compareTo), do: PathFindingNodeCost
  def jparam_type(_), do: nil

def jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY(), do: JR.static_get(__MODULE__, :NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY, fn -> nil end)
  def jstatic_set_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY(value), do: JR.static_put(__MODULE__, :NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY, fn -> jstatic_set_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY(JR.anew_of(0, fn -> JR.anew(0, nil) end)) end)
    end)
    nil
  end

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
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        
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
        PathFindingNode.jinit(this, p_parent, p_geographicMapCellPosition)
        PathFindingNodeCost.jinitfields(this)
        JR.rput(this, :pathFindingNodeCostInfoP, p_pathFindingNodeCostInfo)
        if (JR.get(this, :geographicMapCellPosition) == nil) do
            throw({:jexception, JR.exception("Exception", "No GeographicMapCellPosition")})
        end
        if (JR.call(this, :jm_getPathFindingNodeCostInfo, []) == nil) do
            throw({:jexception, JR.exception("Exception", "No PathFindingNodeCostInfo")})
        end
    end)
  end


  def jm_getPathFindingNodeCostInfo(this) do
    _ = this
    JR.get(this, :pathFindingNodeCostInfoP)
  end


  def jm_setPathFindingNodeCostInfo(this, p_pathFindingNodeCostInfo) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :pathFindingNodeCostInfoP, p_pathFindingNodeCostInfo)
    end)
  end


  def jm_compareTo(this, p_pathFindingNodeCost) do
    _ = this
    JR.call(JR.get(this, :pathFindingNodeCostInfoP), :jm_compareTo, [JR.get(p_pathFindingNodeCost, :pathFindingNodeCostInfoP)])
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.class_name(this)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonLabels.jm_getInstance(), :COLON_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getPathFindingNodeCostInfo, []), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [" Path: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :geographicMapCellPosition), :jm_toString, [])])
        JR.lset(f, :pathFindingNode, JR.get(this, :parent))
        JR.jwhile(fn -> (JR.lget(f, :pathFindingNode) != nil) end, fn ->
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(JR.lget(f, :pathFindingNode), :geographicMapCellPosition), :jm_toString, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
            JR.lset(f, :pathFindingNode, JR.get(JR.lget(f, :pathFindingNode), :parent))
        end)
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


