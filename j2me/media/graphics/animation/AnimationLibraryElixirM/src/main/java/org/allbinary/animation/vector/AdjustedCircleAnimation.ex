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
# package org.allbinary.animation.vector

defmodule AdjustedCircleAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CircleAnimation
  def jstatic_method?(:jm_createAnimation, 5), do: true
  def jstatic_method?(:jm_createW, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :xAdjustment, 0)
    JR.put(this, :yAdjustment, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jm_createAnimation(p_width, p_height, p_xAdjustment, p_yAdjustment, p_basicColor) when is_integer(p_width) and is_integer(p_height) and is_integer(p_xAdjustment) and is_integer(p_yAdjustment) do
    JR.method(fn ->
      _ = nil
        l_adjustedCircleAnimation = AdjustedCircleAnimation.jnew(p_width, p_height, p_basicColor)
        JR.call(l_adjustedCircleAnimation, :jm_initXY, [p_xAdjustment, p_yAdjustment])
        throw({:jreturn, l_adjustedCircleAnimation})
    end)
  end

  def jm_createAnimation(a1, a2, a3, a4, a5), do: JR.scall(CircleAnimation, :jm_createAnimation, [a1, a2, a3, a4, a5])


  def jm_createW(p_width, p_height, p_innerWidth, p_basicColor) when is_integer(p_width) and is_integer(p_height) and is_integer(p_innerWidth) do
    JR.method(fn ->
      _ = nil
        l_adjustedCircleAnimation = AdjustedCircleAnimation.jnew(p_width, p_height, p_basicColor)
        JR.call(l_adjustedCircleAnimation, :jm_init, [p_innerWidth])
        throw({:jreturn, l_adjustedCircleAnimation})
    end)
  end

  def jm_createW(a1, a2, a3, a4), do: JR.scall(CircleAnimation, :jm_createW, [a1, a2, a3, a4])


  def jnew(p_width, p_height, p_basicColor) when is_integer(p_width) and is_integer(p_height) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_width, p_height, p_basicColor)
    this
  end

  def jinit(this, p_width, p_height, p_basicColor) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CircleAnimation.jinit(this, p_width, p_height, p_basicColor)
        AdjustedCircleAnimation.jinitfields(this)
    end)
  end


  def jm_initXY(this, p_xAdjustment, p_yAdjustment) when is_integer(p_xAdjustment) and is_integer(p_yAdjustment) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :xAdjustment, p_xAdjustment)
        JR.put(this, :yAdjustment, p_yAdjustment)
    end)
  end

  def jm_initXY(this, a1, a2), do: JR.scall(CircleAnimation, :jm_initXY, [this, a1, a2])


  def jm_init(this, p_innerWidth) when is_integer(p_innerWidth) do
    JR.method(fn ->
      _ = this
      _ = nil
        if AndroidUtil.jm_isAndroid() do
            l_widthPortion = (div((JR.int32((div(p_innerWidth, 3)) * 10)), 7))
            JR.put(this, :xAdjustment, -(((Bitwise.bsr(JR.get(this, :width), 1)) - l_widthPortion)))
            JR.put(this, :yAdjustment, JR.get(this, :xAdjustment))
        else
            JR.put(this, :xAdjustment, -(((Bitwise.bsr(JR.get(this, :width), 1)) - p_innerWidth)))
            JR.put(this, :yAdjustment, JR.get(this, :xAdjustment))
        end
    end)
  end

  def jm_init(this, a1), do: JR.scall(CircleAnimation, :jm_init, [this, a1])


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP3, [p_graphics, JR.call(this, :jm_getBasicColorP, []), JR.call(this, :jm_getColor, [])])
        JR.call(p_graphics, :jm_drawArc, [JR.int32(p_x + JR.get(this, :xAdjustment)), JR.int32(p_y + JR.get(this, :yAdjustment)), JR.get(this, :width), JR.get(this, :height), 0, JR.get(this, :TOTAL_ANGLE)])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(CircleAnimation, :jm_paintXY, [this, a1, a2, a3])
end


