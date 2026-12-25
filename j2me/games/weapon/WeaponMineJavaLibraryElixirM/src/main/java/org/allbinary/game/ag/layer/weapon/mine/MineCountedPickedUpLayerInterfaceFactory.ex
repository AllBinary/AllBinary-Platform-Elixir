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
# package org.allbinary.game.ag.layer.weapon.mine

defmodule MineCountedPickedUpLayerInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CountedPickedUpLayerInterfaceFactory
  def jstatic_method?(:jm_init, 0), do: true
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_pickedUpLayerInterfaceFactoryInterface(), do: JR.static_get(__MODULE__, :pickedUpLayerInterfaceFactoryInterface, fn -> nil end)
  def jstatic_set_pickedUpLayerInterfaceFactoryInterface(value), do: JR.static_put(__MODULE__, :pickedUpLayerInterfaceFactoryInterface, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :pickedUpLayerInterfaceFactoryInterface, fn -> jstatic_set_pickedUpLayerInterfaceFactoryInterface(CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :weaponLayerCircularStaticPool, nil)
    JR.put(this, :weaponProperties, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :weaponLayerCircularStaticPool, MineLayerCircularStaticPool.jm_getInstance())
        JR.rput(this, :weaponProperties, WeaponProperties.jnew(-1, -1, 0, 8000, JR.int16(10)))
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
    nil
  end


  def jm_init() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        MineCountedPickedUpLayerInterfaceFactory.jstatic_set_pickedUpLayerInterfaceFactoryInterface(MineCountedPickedUpLayerInterfaceFactory.jnew())
    end)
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
        CountedPickedUpLayerInterfaceFactory.jinit(this, JR.get(PickedUpLayerTypeFactory.jm_getInstance(), :MINE), IconLayerFactory.jm_getInstance(JR.call(JR.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance(), :jm_get, [JR.get(MineWeaponResources.jm_getInstance(), :DROP_ICON_RESOURCE)]), :jm_getInstance, [0]), 10, 10), JR.call(JR.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance(), :jm_get, [JR.get(MineWeaponResources.jm_getInstance(), :DROP_RESOURCE)]), :jm_getInstance, [0]))
        MineCountedPickedUpLayerInterfaceFactory.jinitfields(this)
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    MineCountedPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface()
  end


  def jm_getTotal(this) do
    _ = this
    3
  end


  def jm_getNextInstance(this, p_hashtable, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_sourceLayerInterface = JR.call(p_hashtable, :jm_get, [JR.call(JR.get(this, :smallIntegerSingletonFactory), :jm_getAt, [0])])
        l_angle = JR.call(p_hashtable, :jm_get, [JR.call(JR.get(this, :smallIntegerSingletonFactory), :jm_getAt, [1])])
        l_scoreableInterface = l_sourceLayerInterface
        throw({:jreturn, JR.call(JR.get(this, :weaponLayerCircularStaticPool), :jm_getInstanceWeaponLayer, [l_sourceLayerInterface, p_x, p_y, p_z, JR.call(l_angle, :jm_intValue, []), 0, JR.get(this, :weaponProperties), l_scoreableInterface])})
    end)
  end

  def jm_getNextInstance(this, a1, a2, a3, a4), do: JR.scall(CountedPickedUpLayerInterfaceFactory, :jm_getNextInstance, [this, a1, a2, a3, a4])
end


