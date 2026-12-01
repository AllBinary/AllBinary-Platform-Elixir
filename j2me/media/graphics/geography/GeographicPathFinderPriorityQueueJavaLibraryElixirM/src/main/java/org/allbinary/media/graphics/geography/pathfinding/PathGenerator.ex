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

defmodule PathGenerator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [PathGeneratorInterface]
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> PathGenerator.jnew() end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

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


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, PathGenerator.jstatic_SINGLETON()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_geographicMapInterface, p_totalPaths) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :totalPaths, p_totalPaths)
        nil
    end)
  end


  def jm_getInstanceNoCache(this, p_geographicMapInterface, p_pathFindingInfo, p_totalPaths) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :totalPaths, p_totalPaths)
        JR.lset(f, :geographicMapCellPositionBasicArrayList, JR.call(this, :jm_create, [JR.lget(f, :geographicMapInterface), JR.lget(f, :pathFindingInfo), JR.lget(f, :totalPaths)]))
        throw({:jreturn, JR.lget(f, :geographicMapCellPositionBasicArrayList)})
    end)
  end


  def jm_createList(this, p_geographicMapInterface, p_geographicMapCellHistory, p_pathFindingInfo, p_totalPaths) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :geographicMapCellHistory, p_geographicMapCellHistory)
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :totalPaths, p_totalPaths)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_create(this, p_geographicMapInterface, p_pathFindingInfo, p_totalPaths) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :totalPaths, p_totalPaths)
        JR.lset(f, :startPathFindingNodeList, JR.call(JR.lget(f, :pathFindingInfo), :jm_getStartPathFindingNodeList, []))
        JR.lset(f, :endPathFindingNodeList, JR.call(JR.lget(f, :pathFindingInfo), :jm_getEndPathFindingNodeList, []))
        JR.lset(f, :geographicPathFinderInterface, JR.call(JR.lget(f, :pathFindingInfo), :jm_getPathFinder, []))
        JR.lset(f, :geographicMapCellPositionBasicArrayList, JR.call(JR.lget(f, :geographicPathFinderInterface), :jm_searchTotalPath, [JR.lget(f, :startPathFindingNodeList), JR.lget(f, :endPathFindingNodeList), JR.lget(f, :totalPaths)]))
        throw({:jreturn, JR.lget(f, :geographicMapCellPositionBasicArrayList)})
    end)
  end


  def jm_createN(this, p_geographicMapInterface, p_pathFindingInfo, p_totalPaths, p_multipassState) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :totalPaths, p_totalPaths)
      JR.lset(f, :multipassState, p_multipassState)
        JR.lset(f, :startPathFindingNodeList, JR.call(JR.lget(f, :pathFindingInfo), :jm_getStartPathFindingNodeList, []))
        JR.lset(f, :endPathFindingNodeList, JR.call(JR.lget(f, :pathFindingInfo), :jm_getEndPathFindingNodeList, []))
        JR.lset(f, :geographicPathFinderInterface, JR.call(JR.lget(f, :pathFindingInfo), :jm_getPathFinder, []))
        JR.lset(f, :geographicMapCellPositionBasicArrayList, JR.call(JR.lget(f, :geographicPathFinderInterface), :jm_searchTotalPathN, [JR.lget(f, :startPathFindingNodeList), JR.lget(f, :endPathFindingNodeList), JR.lget(f, :totalPaths), JR.lget(f, :multipassState)]))
        throw({:jreturn, JR.lget(f, :geographicMapCellPositionBasicArrayList)})
    end)
  end


  def jm_isValid(this, p_pathList, p_geographicMapCellHistory) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathList, p_pathList)
      JR.lset(f, :geographicMapCellHistory, p_geographicMapCellHistory)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


