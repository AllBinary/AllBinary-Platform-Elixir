# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layer

defmodule GeographicMapCellPositionAreaInterface do
  def jsuper(), do: JObject


  def jm_getNextSurroundingGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getNextSurroundingGeographicMapCellPosition")})
    end)
  end


  def jm_getOccupyingGeographicMapCellPositionList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getOccupyingGeographicMapCellPositionList")})
    end)
  end


  def jm_getSurroundingGeographicMapCellPositionList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getSurroundingGeographicMapCellPositionList")})
    end)
  end


  def jm_update(this, p_geographicMapInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterface, p_geographicMapInterface)
      throw({:jexception, JR.exception("AbstractMethodError", "update")})
    end)
  end
end


