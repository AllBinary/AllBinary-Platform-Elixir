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

#1.4.2
defmodule PathFinderGraphVisitorBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isValid), do: JObject
  def jparam_type(:jm_getInvalidReason), do: JObject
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_visit(this, p_graph, p_startPathFindingNodeList, p_endPathFindingNodeList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graph, p_graph)
      JR.lset(f, :startPathFindingNodeList, p_startPathFindingNodeList)
      JR.lset(f, :endPathFindingNodeList, p_endPathFindingNodeList)
        throw({:jexception, JR.exception("RuntimeException", "")})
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
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_isValid(this, p_graphPath) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphPath, p_graphPath)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getInvalidReason(this, p_graphPath) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphPath, p_graphPath)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


