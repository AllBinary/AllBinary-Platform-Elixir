# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

defmodule PathFindingNodeCostInfoFactoryBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [PathFindingNodeCostInfoFactoryBaseInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE(), do: JR.static_get(__MODULE__, :NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE, fn -> PathFindingNodeCostInfoFactoryBase.jnew() end)
  def jstatic_set_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE(value), do: JR.static_put(__MODULE__, :NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE, value)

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


  def jm_create(this, p_geographicMapInterface, p_comingFromGeographicMapCellPosition, p_geographicMapCellPosition, p_costFromStart, p_costToEnd) when is_integer(p_costFromStart) and is_integer(p_costToEnd) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :comingFromGeographicMapCellPosition, p_comingFromGeographicMapCellPosition)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
      JR.lset(f, :costFromStart, p_costFromStart)
      JR.lset(f, :costToEnd, p_costToEnd)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getTotalCost(this, p_geographicMapInterface, p_comingFromGeographicMapCellPosition, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      JR.lset(f, :comingFromGeographicMapCellPosition, p_comingFromGeographicMapCellPosition)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


