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
# package org.allbinary.input.automation

defmodule PointHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getCenterPoint, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_two(), do: 2.0
  def jstatic_set_two(value), do: JR.static_put(__MODULE__, :two, value)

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


  def jm_getCenterPoint(p_rectangle) do
    JR.method(fn ->
      _ = nil
        l_x = ((JR.call(p_rectangle, :jm_getX, []) * 1.0) + JR.fdiv((JR.call(p_rectangle, :jm_getWidth, []) * 1.0), PointHelper.jstatic_two()))
        l_y = ((JR.call(p_rectangle, :jm_getY, []) * 1.0) + JR.fdiv((JR.call(p_rectangle, :jm_getHeight, []) * 1.0), PointHelper.jstatic_two()))
        throw({:jreturn, PointFactory.jm_getInstance(JR.int32(JR.d2i(l_x)), JR.int32(JR.d2i(l_y)))})
    end)
  end
end


