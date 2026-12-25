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
# package org.allbinary.animation

defmodule ColorLessVectorAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: VectorAnimation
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


  def jnew(p_currentPoints, p_animationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_currentPoints, p_animationBehavior)
    this
  end

  def jinit(this, p_currentPoints, p_animationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        VectorAnimation.jinit(this, p_currentPoints, JR.get(BasicColorFactory.jm_getInstance(), :WHITE), p_animationBehavior)
        ColorLessVectorAnimation.jinitfields(this)
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_paintVectors, [p_graphics, p_x, p_y])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(VectorAnimation, :jm_paintXY, [this, a1, a2, a3])
end


