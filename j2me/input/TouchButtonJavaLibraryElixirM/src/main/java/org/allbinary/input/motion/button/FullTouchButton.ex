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
# package org.allbinary.input.motion.button

defmodule FullTouchButton do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TouchButton
  def jstatic_method?(:jm_createButton, 6), do: true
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


  def jm_createButton(p_touchButtonInput, p_touchButtonResource, p_rawRectangle, p_cellPosition, p_xBorder, p_yBorder) when is_integer(p_xBorder) and is_integer(p_yBorder) do
    FullTouchButton.jnew(p_touchButtonInput, JR.call(JR.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance(), :jm_get, [JR.get(p_touchButtonResource, :RESOURCE)]), :jm_getInstance, [0]), JR.call(JR.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance(), :jm_get, [JR.get(p_touchButtonResource, :HINT)]), :jm_getInstance, [0]), p_rawRectangle, p_cellPosition, p_xBorder, p_yBorder)
  end

  def jm_createButton(a1, a2, a3, a4, a5, a6), do: JR.scall(TouchButton, :jm_createButton, [a1, a2, a3, a4, a5, a6])


  def jnew(p_touchButtonInput, p_animationInterface, p_hintAnimationInterface, p_rawRectangle, p_cellPosition, p_xBorder, p_yBorder) when is_integer(p_xBorder) and is_integer(p_yBorder) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_touchButtonInput, p_animationInterface, p_hintAnimationInterface, p_rawRectangle, p_cellPosition, p_xBorder, p_yBorder)
    this
  end

  def jinit(this, p_touchButtonInput, p_animationInterface, p_hintAnimationInterface, p_rawRectangle, p_cellPosition, p_xBorder, p_yBorder) when is_integer(p_xBorder) and is_integer(p_yBorder) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        TouchButton.jinit(this, p_touchButtonInput, p_animationInterface, p_hintAnimationInterface, p_rawRectangle, p_cellPosition, p_xBorder, p_yBorder)
        FullTouchButton.jinitfields(this)
    end)
  end


  def jm_updateRectangle(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_pointFactory = PointFactory.jm_getInstance()
            l_x = JR.int32(JR.call(JR.get(this, :rawRectangle), :jm_getWidth, []) * JR.call(JR.get(this, :cellPositionP), :jm_getColumn, []))
            l_y = JR.int32(JR.call(JR.get(this, :rawRectangle), :jm_getHeight, []) * JR.call(JR.get(this, :cellPositionP), :jm_getRow, []))
            JR.rput(this, :rectangleP, GameRectangle.jnew(JR.call(l_pointFactory, :jm_createXY, [l_x, l_y]), JR.add(JR.call(JR.get(this, :rawRectangle), :jm_getWidth, []), ((2 * JR.get(this, :xBorder)))), JR.add(JR.call(JR.get(this, :rawRectangle), :jm_getHeight, []), ((2 * JR.get(this, :yBorder))))))
            l_point = JR.call(JR.get(this, :rectangleP), :jm_getPoint, [])
            JR.rput(this, :animationX, JR.add(JR.call(l_point, :jm_getX, []), JR.get(this, :xBorder)))
            JR.rput(this, :animationY, JR.add(JR.call(l_point, :jm_getY, []), JR.get(this, :yBorder)))
            JR.rput(this, :hintAnimationY, Bitwise.bsr((JR.get(this, :animationY) - JR.call(JR.get(this, :rectangleP), :jm_getHeight, [])), 1))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "updateRectangle", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


