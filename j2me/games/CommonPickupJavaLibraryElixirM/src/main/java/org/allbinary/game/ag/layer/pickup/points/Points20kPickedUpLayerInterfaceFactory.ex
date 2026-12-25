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
# package org.allbinary.game.ag.layer.pickup.points

defmodule Points20kPickedUpLayerInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PickedUpLayerInterfaceFactory
  def jinterfaces(), do: [PickupProcessorInterface]
  def jstatic_method?(:jm_init, 0), do: true
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: AllBinaryLayer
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
    JR.put(this, :pool, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :pool, PointsLayerCircularStaticPool.jnew(PointsLayerFactory.jnew(JR.int32(JR.call(GameConfigurationUtil.jm_getInstance(), :jm_getCompetitionValue, []) * 20000)), 1))
    nil
  end


  def jm_init() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        Points20kPickedUpLayerInterfaceFactory.jstatic_set_pickedUpLayerInterfaceFactoryInterface(Points20kPickedUpLayerInterfaceFactory.jnew())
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
        PickedUpLayerInterfaceFactory.jinit(this, JR.get(PickedUpLayerTypeFactory.jm_getInstance(), :POINTS), IconLayerFactory.jm_getInstance(JR.call(JR.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance(), :jm_get, [JR.get(PointsResources.jm_getInstance(), :RESOURCE_2)]), :jm_getInstance, [0]), 10, 10), JR.call(JR.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance(), :jm_get, [JR.get(PointsResources.jm_getInstance(), :RESOURCE_2)]), :jm_getInstance, [0]))
        Points20kPickedUpLayerInterfaceFactory.jinitfields(this)
    end)
  end


  def jm_getTotal(this) do
    _ = this
    1
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    Points20kPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface()
  end


  def jm_process(this, p_sourceLayerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :pool), :jm_visit, [p_sourceLayerInterface])
    end)
  end
end


