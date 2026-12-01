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

defmodule TopViewCharacterBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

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


  def jm_terrainEvent(this, p_layer, p_direction, p_x, p_y, p_geographicMapInterfaceArray, p_geographicMapCellPosition) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :direction, p_direction)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        nil
    end)
  end


  def jm_terrainMove(this, p_layer, p_geographicMapInterfaceArray, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layer, p_layer)
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        nil
    end)
  end


  def jm_hasSolidBlock(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
      JR.lset(f, :geographicMapCellTypeArray, p_geographicMapCellTypeArray)
        JR.lset(f, :size, JR.alength(JR.lget(f, :geographicMapInterfaceArray)))
        JR.lset(f, :basicTopViewGeographicMapCellTypeFactory, nil)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :basicTopViewGeographicMapCellTypeFactory, JR.call(JR.aget(JR.lget(f, :geographicMapInterfaceArray), JR.lget(f, :index)), :jm_getGeographicMapCellTypeFactory, []))
            if JR.call(JR.get(JR.lget(f, :basicTopViewGeographicMapCellTypeFactory), :BLOCK_CELL_TYPE), :jm_isType, [JR.aget(JR.lget(f, :geographicMapCellTypeArray), JR.lget(f, :index))]) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end
end


