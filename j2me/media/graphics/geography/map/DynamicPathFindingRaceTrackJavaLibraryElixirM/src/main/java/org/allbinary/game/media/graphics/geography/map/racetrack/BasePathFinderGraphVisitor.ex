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

defmodule BasePathFinderGraphVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: PathFinderGraphVisitorBase
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isValid), do: GraphPath
  def jparam_type(:jm_getInvalidReason), do: GraphPath
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :geographicMapInterface, nil)
    JR.put(this, :edgeMinimum, 0)
    JR.put(this, :minPathWeight, 0)
    JR.put(this, :maxPathWeight, 0)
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
      PathFinderGraphVisitorBase.jinit(this)
      jinitfields(this)
        JR.put(this, :geographicMapInterface, JR.lget(f, :geographicMapInterface))
        JR.put(this, :edgeMinimum, JR.lget(f, :edgeMinimum))
        JR.put(this, :minPathWeight, JR.lget(f, :minPathWeight))
        JR.put(this, :maxPathWeight, JR.lget(f, :maxPathWeight))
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
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :startPathFindingNodeList), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :startPathFindingNode, JR.call(JR.lget(f, :startPathFindingNodeList), :jm_get, [JR.lget(f, :index)]))
            JR.call(JR.lget(f, :pathList), :jm_remove, [JR.get(JR.lget(f, :startPathFindingNode), :geographicMapCellPosition)])
            JR.call(JR.lget(f, :pathList), :jm_addAt, [0, JR.get(JR.lget(f, :startPathFindingNode), :geographicMapCellPosition)])
        end)
    end)
  end


  def jm_isValid(this, p_graphPath) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphPath, p_graphPath)
        if (((JR.call(JR.call(JR.lget(f, :graphPath), :jm_getEdgeList, []), :jm_size, []) > JR.get(this, :edgeMinimum)) && (JR.call(JR.lget(f, :graphPath), :jm_getWeight, []) < JR.get(this, :maxPathWeight))) && (JR.call(JR.lget(f, :graphPath), :jm_getWeight, []) > JR.get(this, :minPathWeight))) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_getInvalidReason(this, p_graphPath) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphPath, p_graphPath)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        if (JR.call(JR.call(JR.lget(f, :graphPath), :jm_getEdgeList, []), :jm_size, []) < JR.get(this, :edgeMinimum)) do
            JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Ignoring Small: " <> JR.str(JR.call(JR.call(JR.lget(f, :graphPath), :jm_getEdgeList, []), :jm_size, []))])
        end
        if (JR.call(JR.lget(f, :graphPath), :jm_getWeight, []) <= JR.get(this, :minPathWeight)) do
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Low Weighted Path: " <> JR.str(JR.call(JR.lget(f, :graphPath), :jm_getWeight, []))])
        end
        if (JR.call(JR.lget(f, :graphPath), :jm_getWeight, []) >= JR.get(this, :maxPathWeight)) do
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [" To High Weighted Path: " <> JR.str(JR.call(JR.lget(f, :graphPath), :jm_getWeight, []))])
        end
        throw({:jreturn, JR.call(JR.lget(f, :stringBuffer), :jm_toString, [])})
    end)
  end
end


