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
# package org.allbinary.game.layer.pickup

defmodule PickedUpLayerTypeFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PickedUpLayerTypeFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NONE, nil)
    JR.put(this, :BEAM, nil)
    JR.put(this, :MINE, nil)
    JR.put(this, :PROJECTILE, nil)
    JR.put(this, :ENHANCEMENT, nil)
    JR.put(this, :MORPH, nil)
    JR.put(this, :PART, nil)
    JR.put(this, :HEAL, nil)
    JR.put(this, :LIFE, nil)
    JR.put(this, :POINTS, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NONE, PickedUpLayerType.jnew(JR.get(StringUtil.jm_getInstance(), :NULL_STRING)))
        JR.rput(this, :BEAM, PickedUpLayerType.jnew("BEAM"))
        JR.rput(this, :MINE, PickedUpLayerType.jnew("MINE"))
        JR.rput(this, :PROJECTILE, PickedUpLayerType.jnew("PROJECTILE"))
        JR.rput(this, :ENHANCEMENT, PickedUpLayerType.jnew("Enhancement"))
        JR.rput(this, :MORPH, PickedUpLayerType.jnew("Morph"))
        JR.rput(this, :PART, PickedUpLayerType.jnew("Part"))
        JR.rput(this, :HEAL, PickedUpLayerType.jnew("Heal"))
        JR.rput(this, :LIFE, PickedUpLayerType.jnew("Life"))
        JR.rput(this, :POINTS, PickedUpLayerType.jnew("Points"))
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
    PickedUpLayerTypeFactory.jstatic_instance()
  end
end


