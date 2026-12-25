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

defmodule CountedPickedUpLayerInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PickedUpLayerInterfaceFactory
  def jinterfaces(), do: [CountedPickedUpLayerInterfaceFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY(), do: JR.static_get(__MODULE__, :NULL_COUNTED_PICKUP_LAYER_FACTORY, fn -> nil end)
  def jstatic_set_NULL_COUNTED_PICKUP_LAYER_FACTORY(value), do: JR.static_put(__MODULE__, :NULL_COUNTED_PICKUP_LAYER_FACTORY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_COUNTED_PICKUP_LAYER_FACTORY, fn -> jstatic_set_NULL_COUNTED_PICKUP_LAYER_FACTORY(CountedPickedUpLayerInterfaceFactory.jnew(JR.get(PickedUpLayerTypeFactory.jm_getInstance(), :NONE), IconLayer.jstatic_NULL_ICON_LAYER(), JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :id, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_pickeUpLayerType, p_iconLayer, p_animationInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_pickeUpLayerType, p_iconLayer, p_animationInterface)
    this
  end

  def jinit(this, p_pickeUpLayerType, p_iconLayer, p_animationInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        PickedUpLayerInterfaceFactory.jinit(this, p_pickeUpLayerType, p_iconLayer, p_animationInterface)
        CountedPickedUpLayerInterfaceFactory.jinitfields(this)
        l_list = JR.call(CountedPickedUpLayerInterfaceFactoryPool.jm_getInstance(), :jm_getList, [])
        JR.put(this, :id, JR.call(l_list, :jm_size, []))
        JR.call(l_list, :jm_add, [this])
    end)
  end


  def jm_getNextInstance(this, p_hashtable, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(CommonStrings.jm_getInstance(), :NOT_IMPLEMENTED))})
    end)
  end

  def jm_getNextInstance(this, a1, a2, a3, a4), do: JR.scall(PickedUpLayerInterfaceFactory, :jm_getNextInstance, [this, a1, a2, a3, a4])


  def jm_getTotal(this) do
    _ = this
    -1
  end


  def jm_getId(this) do
    _ = this
    JR.get(this, :id)
  end
end


