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

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [PathGeneratorInterface]
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(PathGenerator.jnew()) end)
    end)
    nil
  end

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
    JR.class_init(__MODULE__)
    PathGenerator.jstatic_SINGLETON()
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
      _ = nil
        nil
    end)
  end


  def jm_getInstanceNoCache(this, p_geographicMapInterface, p_pathFindingInfo, p_totalPaths) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCellPositionBasicArrayList = __MODULE__.jm_create(this, p_geographicMapInterface, p_pathFindingInfo, p_totalPaths)
        throw({:jreturn, l_geographicMapCellPositionBasicArrayList})
    end)
  end


  def jm_createList(this, p_geographicMapInterface, p_geographicMapCellHistory, p_pathFindingInfo, p_totalPaths) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_create(this, p_geographicMapInterface, p_pathFindingInfo, p_totalPaths) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_startPathFindingNodeList = JR.call(p_pathFindingInfo, :jm_getStartPathFindingNodeList, [])
        l_endPathFindingNodeList = JR.call(p_pathFindingInfo, :jm_getEndPathFindingNodeList, [])
        l_geographicPathFinderInterface = JR.call(p_pathFindingInfo, :jm_getPathFinder, [])
        l_geographicMapCellPositionBasicArrayList = JR.call(l_geographicPathFinderInterface, :jm_searchTotalPath, [l_startPathFindingNodeList, l_endPathFindingNodeList, p_totalPaths])
        throw({:jreturn, l_geographicMapCellPositionBasicArrayList})
    end)
  end


  def jm_createN(this, p_geographicMapInterface, p_pathFindingInfo, p_totalPaths, p_multipassState) when is_integer(p_totalPaths) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_startPathFindingNodeList = JR.call(p_pathFindingInfo, :jm_getStartPathFindingNodeList, [])
        l_endPathFindingNodeList = JR.call(p_pathFindingInfo, :jm_getEndPathFindingNodeList, [])
        l_geographicPathFinderInterface = JR.call(p_pathFindingInfo, :jm_getPathFinder, [])
        l_geographicMapCellPositionBasicArrayList = JR.call(l_geographicPathFinderInterface, :jm_searchTotalPathN, [l_startPathFindingNodeList, l_endPathFindingNodeList, p_totalPaths, p_multipassState])
        throw({:jreturn, l_geographicMapCellPositionBasicArrayList})
    end)
  end


  def jm_isValid(this, p_pathList, p_geographicMapCellHistory) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


