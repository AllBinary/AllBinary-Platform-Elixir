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

  def jrc(), do: 1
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
      PathFinderGraphVisitorBase.jinit(this)
      jinitfields(this)
        JR.rput(this, :geographicMapInterface, p_geographicMapInterface)
        JR.put(this, :edgeMinimum, p_edgeMinimum)
        JR.put(this, :minPathWeight, p_minPathWeight)
        JR.put(this, :maxPathWeight, p_maxPathWeight)
    end)
  end


  def jm_visit(this, p_graph, p_startPathFindingNodeList, p_endPathFindingNodeList) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_fixPath(this, p_startPathFindingNodeList, p_endPathFindingNodeList, p_pathList) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n70343 = fn jloop_n70343, l_index ->
          if (l_index >= 0) do
            l_startPathFindingNode = JR.call(p_startPathFindingNodeList, :jm_get, [l_index])
            JR.call(p_pathList, :jm_remove, [JR.get(l_startPathFindingNode, :geographicMapCellPosition)])
            JR.call(p_pathList, :jm_addAt, [0, JR.get(l_startPathFindingNode, :geographicMapCellPosition)])
            jloop_n70343.(jloop_n70343, JR.int32(l_index - 1))
          end
        end
        jloop_n70343.(jloop_n70343, JR.int32(JR.call(p_startPathFindingNodeList, :jm_size, []) - 1)))
    end)
  end


  def jm_isValid(this, p_graphPath) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (((JR.call(JR.call(p_graphPath, :jm_getEdgeList, []), :jm_size, []) > JR.get(this, :edgeMinimum)) && (JR.call(p_graphPath, :jm_getWeight, []) < JR.get(this, :maxPathWeight))) && (JR.call(p_graphPath, :jm_getWeight, []) > JR.get(this, :minPathWeight))) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_getInvalidReason(this, p_graphPath) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        if (JR.call(JR.call(p_graphPath, :jm_getEdgeList, []), :jm_size, []) < JR.get(this, :edgeMinimum)) do
            JR.call(l_stringBuffer, :jm_append, ["Ignoring Small: " <> JR.str(JR.call(JR.call(p_graphPath, :jm_getEdgeList, []), :jm_size, []))])
        end
        if (JR.call(p_graphPath, :jm_getWeight, []) <= JR.get(this, :minPathWeight)) do
            JR.call(l_stringBuffer, :jm_append, [" Low Weighted Path: " <> JR.str(JR.call(p_graphPath, :jm_getWeight, []))])
        end
        if (JR.call(p_graphPath, :jm_getWeight, []) >= JR.get(this, :maxPathWeight)) do
            JR.call(l_stringBuffer, :jm_append, [" To High Weighted Path: " <> JR.str(JR.call(p_graphPath, :jm_getWeight, []))])
        end
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


