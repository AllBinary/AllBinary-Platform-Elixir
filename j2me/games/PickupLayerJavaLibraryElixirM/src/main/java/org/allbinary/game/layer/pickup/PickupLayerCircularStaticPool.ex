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

defmodule PickupLayerCircularStaticPool do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryLayerCircularPool
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(PickupLayerCircularStaticPool.jnew()) end)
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
      AllBinaryLayerCircularPool.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    PickupLayerCircularStaticPool.jstatic_SINGLETON()
  end


  def jm_getInstanceXYZ(this, p_pickedUpLayerInterfaceFactoryInterface, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_pickupLayer = JR.call(this, :jm_getNextInstance, [])
        JR.call(l_pickupLayer, :jm_initXYZ, [p_x, p_y, p_z])
        JR.call(l_pickupLayer, :jm_init, [p_pickedUpLayerInterfaceFactoryInterface, JR.call(p_pickedUpLayerInterfaceFactoryInterface, :jm_getAnimationInterface, [])])
        throw({:jreturn, l_pickupLayer})
    end)
  end

  def jm_getInstanceXYZ(this, a1, a2, a3, a4), do: JR.scall(AllBinaryLayerCircularPool, :jm_getInstanceXYZ, [this, a1, a2, a3, a4])
end


