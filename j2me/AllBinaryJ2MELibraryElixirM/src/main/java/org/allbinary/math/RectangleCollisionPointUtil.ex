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

defmodule RectangleCollisionPointUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_allPointsInside, 5), do: true
  def jstatic_method?(:jm_allPointsInsideCell, 7), do: true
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


  def jm_allPointsInside(p_rectX1, p_rectY1, p_rectX2, p_rectY2, p_list) when is_integer(p_rectX1) and is_integer(p_rectY1) and is_integer(p_rectX2) and is_integer(p_rectY2) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_rectangleCollisionUtil = RectangleCollisionUtil.jm_getInstance()
        JR.lset(f, :point, nil)
        JR.lset(f, :index, JR.call(p_list, :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :point, JR.aget(JR.get(p_list, :objectArray), JR.lget(f, :index)))
            if !JR.call(l_rectangleCollisionUtil, :jm_isInside, [p_rectX1, p_rectY1, p_rectX2, p_rectY2, JR.call(JR.lget(f, :point), :jm_getX, []), JR.call(JR.lget(f, :point), :jm_getY, [])]) do
                throw({:jreturn, false})
            end
        end)
        throw({:jreturn, true})
    end)
  end


  def jm_allPointsInsideCell(p_rectX1, p_rectY1, p_rectX2, p_rectY2, p_list, p_xCellSize, p_yCellSize) when is_integer(p_rectX1) and is_integer(p_rectY1) and is_integer(p_rectX2) and is_integer(p_rectY2) and is_integer(p_xCellSize) and is_integer(p_yCellSize) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_rectangleCollisionUtil = RectangleCollisionUtil.jm_getInstance()
        JR.lset(f, :point, nil)
        JR.lset(f, :index, JR.call(p_list, :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :point, JR.aget(JR.get(p_list, :objectArray), JR.lget(f, :index)))
            if !JR.call(l_rectangleCollisionUtil, :jm_isInside, [p_rectX1, p_rectY1, p_rectX2, p_rectY2, JR.int32(JR.call(JR.lget(f, :point), :jm_getX, []) * p_xCellSize), JR.int32(JR.call(JR.lget(f, :point), :jm_getY, []) * p_yCellSize)]) do
                throw({:jreturn, false})
            end
        end)
        throw({:jreturn, true})
    end)
  end
end


