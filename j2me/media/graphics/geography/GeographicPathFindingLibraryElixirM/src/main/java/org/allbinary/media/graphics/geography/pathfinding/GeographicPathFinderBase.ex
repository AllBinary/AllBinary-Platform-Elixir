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

defmodule GeographicPathFinderBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE(), do: JR.static_get(__MODULE__, :NULL_GEOGRAPHIC_PATH_FINDER_BASE, fn -> GeographicPathFinderBase.jnew() end)
  def jstatic_set_NULL_GEOGRAPHIC_PATH_FINDER_BASE(value), do: JR.static_put(__MODULE__, :NULL_GEOGRAPHIC_PATH_FINDER_BASE, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :commonStrings, CommonStrings.jm_getInstance())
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


  def jm_searchTotalPath(this, p_startPathFindingNodeList, p_endPathFindingNodeList, p_totalPaths) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :startPathFindingNodeList, p_startPathFindingNodeList)
      JR.lset(f, :endPathFindingNodeList, p_endPathFindingNodeList)
      JR.lset(f, :totalPaths, p_totalPaths)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_searchTotalPathN(this, p_startPathFindingNodeList, p_endPathFindingNodeList, p_totalPaths, p_multipassState) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :startPathFindingNodeList, p_startPathFindingNodeList)
      JR.lset(f, :endPathFindingNodeList, p_endPathFindingNodeList)
      JR.lset(f, :totalPaths, p_totalPaths)
      JR.lset(f, :multipassState, p_multipassState)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


