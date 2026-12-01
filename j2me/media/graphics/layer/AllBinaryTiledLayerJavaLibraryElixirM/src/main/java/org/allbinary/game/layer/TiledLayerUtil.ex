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

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> TiledLayerUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, TiledLayerUtil.jstatic_instance()})
    end)
  end


  def jm_keepOnBorderdMapX(this, p_terrainTiledLayer, p_x, p_width, p_mapBorderBufferWidth) when is_integer(p_x) and is_integer(p_width) and is_integer(p_mapBorderBufferWidth) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :terrainTiledLayer, p_terrainTiledLayer)
      JR.lset(f, :x, p_x)
      JR.lset(f, :width, p_width)
      JR.lset(f, :mapBorderBufferWidth, p_mapBorderBufferWidth)
        JR.lset(f, :newX, JR.lget(f, :x))
        JR.lset(f, :maxRight, ((JR.call(JR.lget(f, :terrainTiledLayer), :jm_getWidth, []) - JR.lget(f, :width)) - JR.lget(f, :mapBorderBufferWidth)))
        if (JR.int32(JR.lget(f, :x) + JR.lget(f, :width)) > JR.lget(f, :maxRight)) do
            JR.lset(f, :newX, JR.lget(f, :maxRight))
        end
        if (JR.lget(f, :x) < JR.lget(f, :mapBorderBufferWidth)) do
            JR.lset(f, :newX, JR.lget(f, :mapBorderBufferWidth))
        end
        throw({:jreturn, JR.lget(f, :newX)})
    end)
  end


  def jm_keepOnBorderdMapY(this, p_terrainTiledLayer, p_y, p_height, p_mapBorderBufferHeight) when is_integer(p_y) and is_integer(p_height) and is_integer(p_mapBorderBufferHeight) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :terrainTiledLayer, p_terrainTiledLayer)
      JR.lset(f, :y, p_y)
      JR.lset(f, :height, p_height)
      JR.lset(f, :mapBorderBufferHeight, p_mapBorderBufferHeight)
        JR.lset(f, :newY, JR.lget(f, :y))
        JR.lset(f, :maxBottom, ((JR.call(JR.lget(f, :terrainTiledLayer), :jm_getHeight, []) - JR.lget(f, :height)) - JR.lget(f, :mapBorderBufferHeight)))
        if (JR.int32(JR.lget(f, :y) + JR.lget(f, :height)) > JR.lget(f, :maxBottom)) do
            JR.lset(f, :newY, JR.lget(f, :maxBottom))
        end
        if (JR.lget(f, :y) < JR.lget(f, :mapBorderBufferHeight)) do
            JR.lset(f, :newY, JR.lget(f, :mapBorderBufferHeight))
        end
        throw({:jreturn, JR.lget(f, :newY)})
    end)
  end


  def jm_keepOnMapX(this, p_terrainTiledLayer, p_x, p_width) when is_integer(p_x) and is_integer(p_width) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :terrainTiledLayer, p_terrainTiledLayer)
      JR.lset(f, :x, p_x)
      JR.lset(f, :width, p_width)
        JR.lset(f, :newX, JR.lget(f, :x))
        JR.lset(f, :maxRight, (JR.call(JR.lget(f, :terrainTiledLayer), :jm_getWidth, []) - JR.lget(f, :width)))
        if (JR.lget(f, :x) >= JR.lget(f, :maxRight)) do
            JR.lset(f, :newX, JR.lget(f, :maxRight))
        end
        if (JR.lget(f, :x) < 0) do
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
      JR.lset(f, :terrainTiledLayer, p_terrainTiledLayer)
      JR.lset(f, :y, p_y)
      JR.lset(f, :height, p_height)
        JR.lset(f, :newY, JR.lget(f, :y))
        JR.lset(f, :maxBottom, (JR.call(JR.lget(f, :terrainTiledLayer), :jm_getHeight, []) - JR.lget(f, :height)))
        if (JR.lget(f, :y) >= JR.lget(f, :maxBottom)) do
            JR.lset(f, :newY, JR.lget(f, :maxBottom))
        end
        if (JR.lget(f, :y) < 0) do
            JR.lset(f, :newY, 0)
        end
        throw({:jreturn, JR.lget(f, :newY)})
    end)
  end
end


