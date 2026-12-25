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
# package org.allbinary.game.layer

defmodule LayerPlacementTypeFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LayerPlacementTypeFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :MAP, nil)
    JR.put(this, :LEFT, nil)
    JR.put(this, :DOWN, nil)
    JR.put(this, :UP, nil)
    JR.put(this, :RIGHT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :MAP, LayerPlacementType.jnew(J.Integer.jstatic_MAX_VALUE()))
        JR.rput(this, :LEFT, LayerPlacementType.jnew(JR.call(JR.get(DirectionFactory.jm_getInstance(), :LEFT), :jm_getValue, [])))
        JR.rput(this, :DOWN, LayerPlacementType.jnew(JR.call(JR.get(DirectionFactory.jm_getInstance(), :DOWN), :jm_getValue, [])))
        JR.rput(this, :UP, LayerPlacementType.jnew(JR.call(JR.get(DirectionFactory.jm_getInstance(), :UP), :jm_getValue, [])))
        JR.rput(this, :RIGHT, LayerPlacementType.jnew(JR.call(JR.get(DirectionFactory.jm_getInstance(), :RIGHT), :jm_getValue, [])))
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
    LayerPlacementTypeFactory.jstatic_instance()
  end
end


