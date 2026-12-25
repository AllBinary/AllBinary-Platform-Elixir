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
# package org.allbinary.direction

defmodule DirectionUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getAngle), do: Direction
  def jparam_type(:jm_getFrameAngle), do: Direction
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(DirectionUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :directionArray, nil)
    JR.put(this, :directionArray2, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :directionArray, JR.anew(10, nil))
        JR.rput(this, :directionArray2, JR.anew(10, nil))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    DirectionUtil.jstatic_instance()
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
        l_angleFactory = AngleFactory.jm_getInstance()
        l_directionFactory = DirectionFactory.jm_getInstance()
        JR.aset(JR.get(this, :directionArray), JR.call(JR.get(l_directionFactory, :LEFT), :jm_getValue, []), JR.get(l_angleFactory, :LEFT))
        JR.aset(JR.get(this, :directionArray), JR.call(JR.get(l_directionFactory, :RIGHT), :jm_getValue, []), JR.get(l_angleFactory, :RIGHT))
        JR.aset(JR.get(this, :directionArray), JR.call(JR.get(l_directionFactory, :UP), :jm_getValue, []), JR.get(l_angleFactory, :UP))
        JR.aset(JR.get(this, :directionArray), JR.call(JR.get(l_directionFactory, :DOWN), :jm_getValue, []), JR.get(l_angleFactory, :DOWN))
        JR.aset(JR.get(this, :directionArray2), JR.call(JR.get(l_directionFactory, :LEFT), :jm_getValue, []), JR.get(l_angleFactory, :LEFT))
        JR.aset(JR.get(this, :directionArray2), JR.call(JR.get(l_directionFactory, :RIGHT), :jm_getValue, []), JR.get(l_angleFactory, :RIGHT))
        JR.aset(JR.get(this, :directionArray2), JR.call(JR.get(l_directionFactory, :UP), :jm_getValue, []), JR.get(l_angleFactory, :UP))
        JR.aset(JR.get(this, :directionArray2), JR.call(JR.get(l_directionFactory, :DOWN), :jm_getValue, []), JR.get(l_angleFactory, :DOWN))
    end)
  end


  def jm_getAngle(this, p_direction) do
    _ = this
    JR.aget(JR.get(this, :directionArray2), JR.call(p_direction, :jm_getValue, []))
  end


  def jm_getFrameAngle(this, p_direction) do
    _ = this
    JR.aget(JR.get(this, :directionArray), JR.call(p_direction, :jm_getValue, []))
  end
end


