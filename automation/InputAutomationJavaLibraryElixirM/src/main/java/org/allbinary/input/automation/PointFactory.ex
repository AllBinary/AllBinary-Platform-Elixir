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

defmodule PointFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_pointArray(), do: JR.static_get(__MODULE__, :pointArray, fn -> nil end)
  def jstatic_set_pointArray(value), do: JR.static_put(__MODULE__, :pointArray, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :pointArray, fn -> jstatic_set_pointArray(JR.anew_of(3000, fn -> JR.anew(3000, nil) end)) end)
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


  def jm_getInstance(p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        JR.lset(f, :point, JR.aget(JR.aget(PointFactory.jstatic_pointArray(), p_x), p_y))
        if (JR.lget(f, :point) == nil) do
            JR.lset(f, :point, JR.aset(JR.aget(PointFactory.jstatic_pointArray(), p_x), p_y, J.Point.jnew(p_x, p_y)))
        end
        throw({:jreturn, JR.lget(f, :point)})
    end)
  end
end


