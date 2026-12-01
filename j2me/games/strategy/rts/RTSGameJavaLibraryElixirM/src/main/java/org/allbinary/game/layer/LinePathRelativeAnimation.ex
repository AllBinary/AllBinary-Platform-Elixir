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

  def jsuper(), do: LinePathAnimation
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> LinePathRelativeAnimation.jnew() end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, LinePathRelativeAnimation.jstatic_instanceC()})
    end)
  end


  def jm_paint(this, p_graphics, p_point, p_nextPoint, p_tiledLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
      JR.lset(f, :point, p_point)
      JR.lset(f, :nextPoint, p_nextPoint)
      JR.lset(f, :tiledLayer, p_tiledLayer)
        JR.call(JR.lget(f, :graphics), :jm_drawLine, [(JR.call(JR.lget(f, :nextPoint), :jm_getX, []) - JR.call(JR.lget(f, :tiledLayer), :jm_getXP, [])), (JR.call(JR.lget(f, :nextPoint), :jm_getY, []) - JR.call(JR.lget(f, :tiledLayer), :jm_getYP, [])), (JR.call(JR.lget(f, :point), :jm_getX, []) - JR.call(JR.lget(f, :tiledLayer), :jm_getXP, [])), (JR.call(JR.lget(f, :point), :jm_getY, []) - JR.call(JR.lget(f, :tiledLayer), :jm_getYP, []))])
    end)
  end
end


