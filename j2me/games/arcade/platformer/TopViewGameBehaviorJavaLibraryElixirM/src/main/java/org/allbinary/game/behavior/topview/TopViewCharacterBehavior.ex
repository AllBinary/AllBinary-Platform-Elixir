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

  def jrc(), do: 1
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
      _ = nil
        nil
    end)
  end


  def jm_terrainMove(this, p_layer, p_geographicMapInterfaceArray, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_hasSolidBlock(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.alength(p_geographicMapInterfaceArray)
        JR.lset(f, :basicTopViewGeographicMapCellTypeFactory, nil)
        (jloop_n70439 = fn jloop_n70439, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :basicTopViewGeographicMapCellTypeFactory, JR.call(JR.aget(p_geographicMapInterfaceArray, l_index), :jm_getGeographicMapCellTypeFactory, []))
            if JR.call(JR.get(JR.lget(f, :basicTopViewGeographicMapCellTypeFactory), :BLOCK_CELL_TYPE), :jm_isType, [JR.aget(p_geographicMapCellTypeArray, l_index)]) do
                throw({:jreturn, true})
            end
            jloop_n70439.(jloop_n70439, JR.int32(l_index + 1))
          end
        end
        jloop_n70439.(jloop_n70439, 0))
        throw({:jreturn, false})
    end)
  end
end


