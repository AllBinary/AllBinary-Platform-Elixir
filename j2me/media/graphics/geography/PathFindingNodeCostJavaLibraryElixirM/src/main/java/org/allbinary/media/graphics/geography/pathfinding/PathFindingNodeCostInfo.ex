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

defmodule PathFindingNodeCostInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [Comparable]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_compareTo), do: PathFindingNodeCostInfo
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :pathFindingNodeCostInfoData, nil)
    JR.put(this, :costFromStartP, 0)
    JR.put(this, :costToEndP, 0)
    JR.put(this, :totalCostP, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :pathFindingNodeCostInfoData, PathFindingNodeCostInfoData.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_costFromStart, p_costToGoal) when is_integer(p_costFromStart) and is_integer(p_costToGoal) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_costFromStart, p_costToGoal)
    this
  end

  def jinit(this, p_costFromStart, p_costToGoal) when is_integer(p_costFromStart) and is_integer(p_costToGoal) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :costFromStartP, p_costFromStart)
        JR.put(this, :costToEndP, p_costToGoal)
        JR.call(this, :jm_setCalculatedTotalCost, [])
    end)
  end


  def jm_setCostToEnd(this, p_costToEnd) when is_integer(p_costToEnd) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :costToEndP, p_costToEnd)
    end)
  end


  def jm_setTotalCost(this, p_totalCost) when is_integer(p_totalCost) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :totalCostP, p_totalCost)
    end)
  end


  def jm_setCalculatedTotalCost(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :totalCostP, JR.int64(JR.get(this, :costFromStartP) + JR.get(this, :costToEndP)))
        if (JR.get(this, :totalCostP) > JR.get(JR.get(this, :pathFindingNodeCostInfoData), :MAX_NODE_COST)) do
            throw({:jexception, JR.exception("Exception", "Max Cost Exceeded")})
        end
    end)
  end


  def jm_setCostFromStart(this, p_cost) when is_integer(p_cost) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :costFromStartP, p_cost)
    end)
  end


  def jm_addCostFromStart(this, p_cost) when is_integer(p_cost) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :costFromStartP, JR.int64(JR.get(this, :costFromStartP) + p_cost))
    end)
  end


  def jm_compareTo(this, p_pathFindingNodeCostInfo) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :totalCostP) < JR.get(p_pathFindingNodeCostInfo, :totalCostP)) do
            throw({:jreturn, -1})
        else
            if (JR.get(this, :totalCostP) > JR.get(p_pathFindingNodeCostInfo, :totalCostP)) do
            throw({:jreturn, 1})
        end
        end
        throw({:jreturn, 0})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.class_name(this)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonLabels.jm_getInstance(), :COLON_SEP)])
        JR.call(l_stringBuffer, :jm_append, ["CostFromStart: "])
        JR.call(l_stringBuffer, :jm_appendlong, [JR.get(this, :costFromStartP)])
        JR.call(l_stringBuffer, :jm_append, [" CostToEnd: "])
        JR.call(l_stringBuffer, :jm_appendlong, [JR.get(this, :costToEndP)])
        JR.call(l_stringBuffer, :jm_append, [" TotalCost: "])
        JR.call(l_stringBuffer, :jm_appendlong, [JR.get(this, :totalCostP)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


