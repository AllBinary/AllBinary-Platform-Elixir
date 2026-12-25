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
# package org.allbinary.layer

defmodule Layer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_toStringAppend), do: StringMaker
  def jparam_type(_), do: nil

def jstatic_ID(), do: JR.static_get(__MODULE__, :ID, fn -> nil end)
  def jstatic_set_ID(value), do: JR.static_put(__MODULE__, :ID, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :ID, fn -> jstatic_set_ID(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :x, 0)
    JR.put(this, :y, 0)
    JR.put(this, :z, 0)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :visible, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        JR.put(this, :z, 3)
        
        
        JR.put(this, :visible, true)
    nil
  end


  def jnew(p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_width, p_height)
    this
  end

  def jinit(this, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setLayerWidth, [p_width])
        JR.call(this, :jm_setLayerHeight, [p_height])
    end)
  end


  def jm_setPosition(this, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :x, p_x)
        JR.put(this, :y, p_y)
        JR.put(this, :z, p_z)
    end)
  end


  def jm_moveDXY(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :x, JR.int32(JR.get(this, :x) + p_dx))
        JR.put(this, :y, JR.int32(JR.get(this, :y) + p_dy))
    end)
  end


  def jm_moveDXYZ(this, p_dx, p_dy, p_dz) when is_integer(p_dx) and is_integer(p_dy) and is_integer(p_dz) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :x, JR.int32(JR.get(this, :x) + p_dx))
        JR.put(this, :y, JR.int32(JR.get(this, :y) + p_dy))
        JR.put(this, :z, JR.int32(JR.get(this, :z) + p_dz))
    end)
  end


  def jm_getXP(this) do
    _ = this
    JR.get(this, :x)
  end


  def jm_getYP(this) do
    _ = this
    JR.get(this, :y)
  end


  def jm_getZP(this) do
    _ = this
    JR.get(this, :z)
  end


  def jm_getWidth(this) do
    _ = this
    JR.get(this, :width)
  end


  def jm_getHeight(this) do
    _ = this
    JR.get(this, :height)
  end


  def jm_getDepth(this) do
    _ = this
    0
  end


  def jm_setVisible(this, p_visible) when is_boolean(p_visible) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :visible, p_visible)
    end)
  end


  def jm_isVisible(this) do
    _ = this
    JR.get(this, :visible)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        l_canvasStrings = CanvasStrings.jm_getInstance()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :NOT_IMPLEMENTED), this, JR.get(l_canvasStrings, :PAINT)])
    end)
  end


  def jm_setLayerWidth(this, p_width) when is_integer(p_width) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_width < 0) do
            throw({:jexception, JR.exception("IllegalArgumentException", "")})
        end
        JR.put(this, :width, p_width)
    end)
  end


  def jm_setLayerHeight(this, p_height) when is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_height < 0) do
            throw({:jexception, JR.exception("IllegalArgumentException", "")})
        end
        JR.put(this, :height, p_height)
    end)
  end


  def jm_toStringAppend(this, p_stringBuffer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


