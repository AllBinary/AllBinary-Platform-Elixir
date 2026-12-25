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
# package org.allbinary.collision

defmodule RectangleCollisionUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_isCollision, 2), do: true
  def jstatic_method?(:jm_isCollision, 8), do: true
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_isCollision(p_rectangle, p_point) do
    cond do
      JR.instance_of(p_point, GPoint) -> jm_isCollision__LRectangle_2LGPoint_2(p_rectangle, p_point)
      true -> jm_isCollision__LRectangle_2LRectangle_2(p_rectangle, p_point)
    end
  end

  # Java overload isCollision(Rectangle rectangle1, Rectangle rectangle2) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_isCollision__LRectangle_2LGPoint_2(p_rectangle, p_point) do
    JR.method(fn ->
      _ = nil
        if ((((JR.call(p_point, :jm_getX, []) > (JR.int32(JR.get(p_rectangle, :x) + JR.call(p_rectangle, :jm_getWidth, [])))) || (JR.call(p_point, :jm_getY, []) > (JR.int32(JR.get(p_rectangle, :y) + JR.call(p_rectangle, :jm_getHeight, []))))) || (JR.call(p_point, :jm_getX, []) < JR.get(p_rectangle, :x))) || (JR.call(p_point, :jm_getY, []) < JR.get(p_rectangle, :y))) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end

  def jm_isCollision__LRectangle_2LRectangle_2(p_rectangle1, p_rectangle2) do
    RectangleCollisionUtil.jm_isCollision(JR.get(p_rectangle1, :x), JR.get(p_rectangle1, :y), JR.int32(JR.get(p_rectangle1, :x) + JR.get(p_rectangle1, :width)), JR.int32(JR.get(p_rectangle1, :y) + JR.get(p_rectangle1, :height)), JR.get(p_rectangle2, :x), JR.get(p_rectangle2, :y), JR.int32(JR.get(p_rectangle2, :x) + JR.get(p_rectangle2, :width)), JR.int32(JR.get(p_rectangle2, :y) + JR.get(p_rectangle2, :height)))
  end



  def jm_isCollision(p_rectX1, p_rectY1, p_rectX2, p_rectY2, p_rect2X1, p_rect2Y1, p_rect2X2, p_rect2Y2) when is_integer(p_rectX1) and is_integer(p_rectY1) and is_integer(p_rectX2) and is_integer(p_rectY2) and is_integer(p_rect2X1) and is_integer(p_rect2Y1) and is_integer(p_rect2X2) and is_integer(p_rect2Y2) do
    JR.method(fn ->
      _ = nil
        if ((((p_rect2X1 >= p_rectX2) || (p_rect2Y1 >= p_rectY2)) || (p_rect2X2 <= p_rectX1)) || (p_rect2Y2 <= p_rectY1)) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end
end


