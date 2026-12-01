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
defmodule PathFinderGraphHackVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: BasePathFinderGraphVisitor
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_fixOverPassEdges), do: JObject
  def jparam_type(:jm_removeOverPassEdges), do: BasicArrayList
  def jparam_type(:jm_isValid), do: JObject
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


  def jnew(p_geographicMapInterface, p_edgeMinimum, p_minPathWeight, p_maxPathWeight) when is_integer(p_edgeMinimum) and is_integer(p_minPathWeight) and is_integer(p_maxPathWeight) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_geographicMapInterface, p_edgeMinimum, p_minPathWeight, p_maxPathWeight)
    this
  end

  def jinit(this, p_geographicMapInterface, p_edgeMinimum, p_minPathWeight, p_maxPathWeight) when is_integer(p_edgeMinimum) and is_integer(p_minPathWeight) and is_integer(p_maxPathWeight) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :edgeMinimum, p_edgeMinimum)
      JR.lset(f, :minPathWeight, p_minPathWeight)
      JR.lset(f, :maxPathWeight, p_maxPathWeight)
        BasePathFinderGraphVisitor.jinit(this, JR.lget(f, :geographicMapInterface), JR.lget(f, :edgeMinimum), JR.lget(f, :minPathWeight), JR.lget(f, :maxPathWeight))
        PathFinderGraphHackVisitor.jinitfields(this)
    end)
  end


  def jm_visit(this, p_graph, p_startPathFindingNodeList, p_endPathFindingNodeList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graph, p_graph)
      JR.lset(f, :startPathFindingNodeList, p_startPathFindingNodeList)
      JR.lset(f, :endPathFindingNodeList, p_endPathFindingNodeList)
        JR.call(this, :jm_fixStart, [JR.lget(f, :graph), JR.lget(f, :startPathFindingNodeList)])
        JR.call(this, :jm_fixEnd, [JR.lget(f, :graph), JR.lget(f, :endPathFindingNodeList)])
        JR.call(this, :jm_fixOverPassEdges, [JR.lget(f, :graph)])
    end)
  end


  def jm_fixStart(this, p_graph, p_startPathFindingNodeList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graph, p_graph)
      JR.lset(f, :startPathFindingNodeList, p_startPathFindingNodeList)
        nil
    end)
  end


  def jm_fixEnd(this, p_graph, p_endPathFindingNodeList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graph, p_graph)
      JR.lset(f, :endPathFindingNodeList, p_endPathFindingNodeList)
        nil
    end)
  end


  def jm_fixOverPassEdges(this, p_graph) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graph, p_graph)
        nil
    end)
  end


  def jm_fixPath(this, p_startPathFindingNodeList, p_endPathFindingNodeList, p_pathList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :startPathFindingNodeList, p_startPathFindingNodeList)
      JR.lset(f, :endPathFindingNodeList, p_endPathFindingNodeList)
      JR.lset(f, :pathList, p_pathList)
        nil
    end)
  end


  def jm_removeOverPassEdges(this, p_pathList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathList, p_pathList)
        nil
    end)
  end


  def jm_isValid(this, p_graphPath) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphPath, p_graphPath)
        throw({:jreturn, false})
    end)
  end
end


