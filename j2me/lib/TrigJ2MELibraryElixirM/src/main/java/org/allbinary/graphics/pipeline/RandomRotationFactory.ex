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
# package org.allbinary.graphics.pipeline

defmodule RandomRotationFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(RandomRotationFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :myRandomFactory, nil)
    JR.put(this, :angleFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :myRandomFactory, MyRandomFactory.jm_getInstance())
        JR.rput(this, :angleFactory, AngleFactory.jm_getInstance())
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    RandomRotationFactory.jstatic_instance()
  end


  def jm_getInstanceList(this, p_vector, p_howMuch) when is_integer(p_howMuch) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_graphicsPipe = BasicGraphicsPipeline.jnew(p_vector)
        JR.call(l_graphicsPipe, :jm_createMatrix, [])
        JR.call(l_graphicsPipe, :jm_rotateToAngle, [JR.call(JR.get(this, :angleFactory), :jm_getAt, [JR.call(this, :jm_getNextRandomAngle, [p_howMuch])])])
        throw({:jreturn, JR.call(l_graphicsPipe, :jm_getMatrix, [])})
    end)
  end


  def jm_getNextRandomAngle(this, p_howMuch) when is_integer(p_howMuch) do
    _ = this
    JR.call(JR.get(this, :myRandomFactory), :jm_getNextInt, [JR.int32(p_howMuch * 10)])
  end
end


