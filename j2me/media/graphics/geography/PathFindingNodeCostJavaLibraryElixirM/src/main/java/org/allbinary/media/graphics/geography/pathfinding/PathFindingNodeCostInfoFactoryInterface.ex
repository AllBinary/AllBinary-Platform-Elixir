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

defmodule PathFindingNodeCostInfoFactoryInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [PathFindingNodeCostInfoFactoryBaseInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil



  def jm_getInstance(this, p_comingFromGeographicMapCellPosition, p_geographicMapCellPosition, p_costFromStart, p_costToEnd) when is_integer(p_costFromStart) and is_integer(p_costToEnd) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getInstance")})
    end)
  end


  def jm_getInstance(this, p_comingFromGeographicMapCellPosition, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getInstance")})
    end)
  end


  def jm_getTotalCost(this, p_comingFromGeographicMapCellPosition, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getTotalCost")})
    end)
  end
end


