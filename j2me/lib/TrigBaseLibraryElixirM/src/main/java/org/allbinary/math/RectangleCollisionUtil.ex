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
# package org.allbinary.math

defmodule RectangleCollisionUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(RectangleCollisionUtil.jnew()) end)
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    RectangleCollisionUtil.jstatic_instance()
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


  def jm_isCollision(this, p_rectX1, p_rectY1, p_rectX2, p_rectY2, p_rect2X1, p_rect2Y1, p_rect2X2, p_rect2Y2) when is_integer(p_rectX1) and is_integer(p_rectY1) and is_integer(p_rectX2) and is_integer(p_rectY2) and is_integer(p_rect2X1) and is_integer(p_rect2Y1) and is_integer(p_rect2X2) and is_integer(p_rect2Y2) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((((p_rect2X1 >= p_rectX2) || (p_rect2Y1 >= p_rectY2)) || (p_rect2X2 <= p_rectX1)) || (p_rect2Y2 <= p_rectY1)) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end


  def jm_isInside(this, p_rectX1, p_rectY1, p_rectX2, p_rectY2, p_x, p_y) when is_integer(p_rectX1) and is_integer(p_rectY1) and is_integer(p_rectX2) and is_integer(p_rectY2) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((((p_x >= p_rectX2) || (p_y >= p_rectY2)) || (p_x <= p_rectX1)) || (p_y <= p_rectY1)) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end
end


