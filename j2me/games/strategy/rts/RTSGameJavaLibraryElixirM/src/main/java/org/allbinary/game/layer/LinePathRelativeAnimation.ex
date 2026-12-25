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
# package org.allbinary.game.layer

defmodule LinePathRelativeAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: LinePathAnimation
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> nil end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instanceC, fn -> jstatic_set_instanceC(LinePathRelativeAnimation.jnew()) end)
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
    LinePathAnimation.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    LinePathRelativeAnimation.jstatic_instanceC()
  end


  def jm_paint(this, p_graphics, p_point, p_nextPoint, p_tiledLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_graphics, :jm_drawLine, [JR.int32(JR.call(p_nextPoint, :jm_getX, []) - JR.call(p_tiledLayer, :jm_getXP, [])), JR.int32(JR.call(p_nextPoint, :jm_getY, []) - JR.call(p_tiledLayer, :jm_getYP, [])), JR.int32(JR.call(p_point, :jm_getX, []) - JR.call(p_tiledLayer, :jm_getXP, [])), JR.int32(JR.call(p_point, :jm_getY, []) - JR.call(p_tiledLayer, :jm_getYP, []))])
    end)
  end
end


