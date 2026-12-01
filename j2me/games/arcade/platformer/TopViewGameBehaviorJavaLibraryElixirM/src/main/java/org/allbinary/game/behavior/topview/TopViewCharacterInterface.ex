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
# package org.allbinary.game.behavior.topview

defmodule TopViewCharacterInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil



  def jm_terrainMove(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      throw({:jexception, JR.exception("AbstractMethodError", "terrainMove")})
    end)
  end


  def jm_terrainEvent(this, p_x, p_y, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPosition) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
      throw({:jexception, JR.exception("AbstractMethodError", "terrainEvent")})
    end)
  end


  def jm_move(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "move")})
    end)
  end


  def jm_upp(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "upp")})
    end)
  end


  def jm_leftp(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "leftp")})
    end)
  end


  def jm_rightp(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "rightp")})
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "reset")})
    end)
  end
end


