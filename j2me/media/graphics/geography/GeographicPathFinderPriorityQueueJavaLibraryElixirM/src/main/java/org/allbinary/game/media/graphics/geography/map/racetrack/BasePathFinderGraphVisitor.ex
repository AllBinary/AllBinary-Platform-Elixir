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
defmodule BasePathFinderGraphVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PathFinderGraphVisitorBase
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isValid), do: JObject
  def jparam_type(:jm_getInvalidReason), do: JObject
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
      f = JR.frame()
      _ = f
        JR.lset(f, :startPathFindingNode, nil)
        (jloop_n69010 = fn jloop_n69010, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :startPathFindingNode, JR.call(p_startPathFindingNodeList, :jm_get, [l_index]))
            JR.call(p_pathList, :jm_remove, [JR.get(JR.lget(f, :startPathFindingNode), :geographicMapCellPosition)])
            JR.call(p_pathList, :jm_addAt, [0, JR.get(JR.lget(f, :startPathFindingNode), :geographicMapCellPosition)])
            jloop_n69010.(jloop_n69010, JR.int32(l_index - 1))
          end
        end
        jloop_n69010.(jloop_n69010, JR.int32(JR.call(p_startPathFindingNodeList, :jm_size, []) - 1)))
    end)
  end


  def jm_isValid(this, p_graphPath) do
    _ = this
    false
  end


  def jm_getInvalidReason(this, p_graphPath) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end
end


