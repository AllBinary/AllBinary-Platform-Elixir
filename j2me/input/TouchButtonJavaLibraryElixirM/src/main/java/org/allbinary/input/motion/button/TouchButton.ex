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

defmodule TouchButton do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Paintable
  def jstatic_method?(:jm_createButton, 6), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paintHint), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :touchButtonInput, nil)
    JR.put(this, :animationInterface, nil)
    JR.put(this, :hintAnimationInterface, nil)
    JR.put(this, :rawRectangle, nil)
    JR.put(this, :xBorder, 0)
    JR.put(this, :yBorder, 0)
    JR.put(this, :rectangleP, nil)
    JR.put(this, :cellPositionP, nil)
    JR.put(this, :animationX, 0)
    JR.put(this, :animationY, 0)
    JR.put(this, :hintAnimationY, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
        
        
        
        JR.rput(this, :rectangleP, RectangleFactory.jstatic_SINGLETON())
        
        
        
        
    nil
  end


  def jm_createButton(p_touchButtonInput, p_touchButtonResource, p_rawRectangle, p_cellPosition, p_xBorder, p_yBorder) when is_integer(p_xBorder) and is_integer(p_yBorder) do
    TouchButton.jnew(p_touchButtonInput, JR.call(JR.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance(), :jm_get, [JR.get(p_touchButtonResource, :RESOURCE)]), :jm_getInstance, [0]), JR.call(JR.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance(), :jm_get, [JR.get(p_touchButtonResource, :HINT)]), :jm_getInstance, [0]), p_rawRectangle, p_cellPosition, p_xBorder, p_yBorder)
  end

  def jm_createButton(a1, a2, a3, a4, a5, a6), do: JR.scall(Paintable, :jm_createButton, [a1, a2, a3, a4, a5, a6])


  def jnew(p_touchButtonInput, p_animationInterface, p_hintAnimationInterface, p_rawRectangle, p_cellPosition, p_xBorder, p_yBorder) when is_integer(p_xBorder) and is_integer(p_yBorder) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_touchButtonInput, p_animationInterface, p_hintAnimationInterface, p_rawRectangle, p_cellPosition, p_xBorder, p_yBorder)
    this
  end

  def jinit(this, p_touchButtonInput, p_animationInterface, p_hintAnimationInterface, p_rawRectangle, p_cellPosition, p_xBorder, p_yBorder) when is_integer(p_xBorder) and is_integer(p_yBorder) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Paintable.jinit(this)
      jinitfields(this)
        JR.rput(this, :touchButtonInput, p_touchButtonInput)
        JR.rput(this, :animationInterface, p_animationInterface)
        JR.rput(this, :hintAnimationInterface, p_hintAnimationInterface)
        JR.rput(this, :rawRectangle, p_rawRectangle)
        JR.rput(this, :cellPositionP, p_cellPosition)
        JR.put(this, :xBorder, p_xBorder)
        JR.put(this, :yBorder, p_yBorder)
        JR.call(this, :jm_updateRectangle, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Created: "]), :jm_append, [JR.call(this, :jm_toString, [])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end


  def jm_paintHint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :hintAnimationInterface), :jm_paintXY, [p_graphics, JR.get(this, :animationX), JR.get(this, :hintAnimationY)])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :animationInterface), :jm_paintXY, [p_graphics, JR.get(this, :animationX), JR.get(this, :animationY)])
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
            JR.rput(this, :rectangleP, GameRectangle.jnew(JR.call(l_pointFactory, :jm_createXY, [JR.int32(l_x + JR.get(this, :xBorder)), JR.int32(l_y + JR.get(this, :yBorder))]), JR.call(JR.get(this, :rawRectangle), :jm_getWidth, []), JR.call(JR.get(this, :rawRectangle), :jm_getHeight, [])))
            l_point = JR.call(JR.get(this, :rectangleP), :jm_getPoint, [])
            JR.put(this, :animationX, JR.call(l_point, :jm_getX, []))
            JR.put(this, :animationY, JR.call(l_point, :jm_getY, []))
            JR.put(this, :hintAnimationY, JR.int32(JR.get(this, :animationY) - 32))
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


  def jm_getCellPosition(this) do
    _ = this
    JR.get(this, :cellPositionP)
  end


  def jm_getRectangle(this) do
    _ = this
    JR.get(this, :rectangleP)
  end


  def jm_getTouchButtonInput(this) do
    _ = this
    JR.get(this, :touchButtonInput)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_stringUtil = StringUtil.jm_getInstance()
        JR.call(l_stringBuffer, :jm_append, ["TouchButton: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.call(this, :jm_getRectangle, [])])])
        JR.call(l_stringBuffer, :jm_append, [" CellPosition: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.get(this, :cellPositionP)])])
        JR.call(l_stringBuffer, :jm_append, [" xBorder: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :xBorder)])
        JR.call(l_stringBuffer, :jm_append, [" yBorder: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :yBorder)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


