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
# package org.allbinary.game.layer

defmodule TiledLayerUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TiledLayerUtil.jnew()) end)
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    TiledLayerUtil.jstatic_instance()
  end


  def jm_keepOnBorderdMapX(this, p_terrainTiledLayer, p_x, p_width, p_mapBorderBufferWidth) when is_integer(p_x) and is_integer(p_width) and is_integer(p_mapBorderBufferWidth) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :newX, p_x)
        l_maxRight = JR.int32(JR.int32(JR.call(p_terrainTiledLayer, :jm_getWidth, []) - p_width) - p_mapBorderBufferWidth)
        if (JR.int32(p_x + p_width) > l_maxRight) do
            JR.lset(f, :newX, l_maxRight)
        end
        if (p_x < p_mapBorderBufferWidth) do
            JR.lset(f, :newX, p_mapBorderBufferWidth)
        end
        throw({:jreturn, JR.lget(f, :newX)})
    end)
  end


  def jm_keepOnBorderdMapY(this, p_terrainTiledLayer, p_y, p_height, p_mapBorderBufferHeight) when is_integer(p_y) and is_integer(p_height) and is_integer(p_mapBorderBufferHeight) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :newY, p_y)
        l_maxBottom = JR.int32(JR.int32(JR.call(p_terrainTiledLayer, :jm_getHeight, []) - p_height) - p_mapBorderBufferHeight)
        if (JR.int32(p_y + p_height) > l_maxBottom) do
            JR.lset(f, :newY, l_maxBottom)
        end
        if (p_y < p_mapBorderBufferHeight) do
            JR.lset(f, :newY, p_mapBorderBufferHeight)
        end
        throw({:jreturn, JR.lget(f, :newY)})
    end)
  end


  def jm_keepOnMapX(this, p_terrainTiledLayer, p_x, p_width) when is_integer(p_x) and is_integer(p_width) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :newX, p_x)
        l_maxRight = JR.int32(JR.call(p_terrainTiledLayer, :jm_getWidth, []) - p_width)
        if (p_x >= l_maxRight) do
            JR.lset(f, :newX, l_maxRight)
        end
        if (p_x < 0) do
            JR.lset(f, :newX, 0)
        end
        throw({:jreturn, JR.lget(f, :newX)})
    end)
  end


  def jm_keepOnMapY(this, p_terrainTiledLayer, p_y, p_height) when is_integer(p_y) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :newY, p_y)
        l_maxBottom = JR.int32(JR.call(p_terrainTiledLayer, :jm_getHeight, []) - p_height)
        if (p_y >= l_maxBottom) do
            JR.lset(f, :newY, l_maxBottom)
        end
        if (p_y < 0) do
            JR.lset(f, :newY, 0)
        end
        throw({:jreturn, JR.lget(f, :newY)})
    end)
  end
end


