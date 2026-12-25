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
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :touchButtonInput, nil)
    JR.put(this, :animationInterface, nil)
    JR.put(this, :rawRectangle, nil)
    JR.put(this, :xBorder, 0)
    JR.put(this, :yBorder, 0)
    JR.put(this, :rectangle, nil)
    JR.put(this, :cellPosition, nil)
    JR.put(this, :animationX, 0)
    JR.put(this, :animationY, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
        
        
        JR.rput(this, :rectangle, RectangleFactory.jstatic_SINGLETON())
        
        
        
    nil
  end


  def jnew(p_touchButtonInput, p_animationInterface, p_rawRectangle, p_cellPosition, p_xBorder, p_yBorder) when is_integer(p_xBorder) and is_integer(p_yBorder) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_touchButtonInput, p_animationInterface, p_rawRectangle, p_cellPosition, p_xBorder, p_yBorder)
    this
  end

  def jinit(this, p_touchButtonInput, p_animationInterface, p_rawRectangle, p_cellPosition, p_xBorder, p_yBorder) when is_integer(p_xBorder) and is_integer(p_yBorder) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Paintable.jinit(this)
      jinitfields(this)
        JR.rput(this, :touchButtonInput, p_touchButtonInput)
        JR.rput(this, :animationInterface, p_animationInterface)
        JR.rput(this, :rawRectangle, p_rawRectangle)
        JR.rput(this, :cellPosition, p_cellPosition)
        JR.put(this, :xBorder, p_xBorder)
        JR.put(this, :yBorder, p_yBorder)
        JR.call(this, :jm_updateRectangle, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Created: "]), :jm_append, [JR.call(this, :jm_toString, [])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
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
            l_x = JR.int32(JR.call(JR.get(this, :rawRectangle), :jm_getWidth, []) * JR.call(JR.get(this, :cellPosition), :jm_getColumn, []))
            l_y = JR.int32(JR.call(JR.get(this, :rawRectangle), :jm_getHeight, []) * JR.call(JR.get(this, :cellPosition), :jm_getRow, []))
            l_pointFactory = PointFactory.jm_getInstance()
            JR.rput(this, :rectangle, GameRectangle.jnew(JR.call(l_pointFactory, :jm_createXY, [JR.int32(l_x + JR.get(this, :xBorder)), JR.int32(l_y + JR.get(this, :yBorder))]), JR.call(JR.get(this, :rawRectangle), :jm_getWidth, []), JR.call(JR.get(this, :rawRectangle), :jm_getHeight, [])))
            l_point = JR.call(JR.get(this, :rectangle), :jm_getPoint, [])
            JR.put(this, :animationX, JR.call(l_point, :jm_getX, []))
            JR.put(this, :animationY, JR.call(l_point, :jm_getY, []))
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


  def jm_getCellPositionP(this) do
    _ = this
    JR.get(this, :cellPosition)
  end


  def jm_getRectangleP(this) do
    _ = this
    JR.get(this, :rectangle)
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
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.get(this, :rectangle)])])
        JR.call(l_stringBuffer, :jm_append, [" CellPosition: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.get(this, :cellPosition)])])
        JR.call(l_stringBuffer, :jm_append, [" xBorder: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :xBorder)])
        JR.call(l_stringBuffer, :jm_append, [" yBorder: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :yBorder)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


