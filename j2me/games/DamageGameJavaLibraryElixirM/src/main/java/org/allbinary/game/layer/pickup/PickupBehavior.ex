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

defmodule PickupBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [PickupBehaviorInterface]
  def jstatic_method?(:jm_getNullInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_doPickup), do: PickupProcessorInterface
  def jparam_type(:jm_doPickupLayer), do: PickedUpLayerInterface
  def jparam_type(:jm_add), do: CountedPickedUpLayerInterfaceFactoryInterface
  def jparam_type(_), do: nil

def jstatic_NULL_PICKUP_BEHAVIOR(), do: JR.static_get(__MODULE__, :NULL_PICKUP_BEHAVIOR, fn -> nil end)
  def jstatic_set_NULL_PICKUP_BEHAVIOR(value), do: JR.static_put(__MODULE__, :NULL_PICKUP_BEHAVIOR, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_PICKUP_BEHAVIOR, fn -> jstatic_set_NULL_PICKUP_BEHAVIOR(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :countedIndex, 0)
    JR.put(this, :ownerLayerInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
    nil
  end


  def jm_getNullInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (PickupBehavior.jstatic_NULL_PICKUP_BEHAVIOR() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            PickupBehavior.jstatic_set_NULL_PICKUP_BEHAVIOR(PickupBehavior.jnew(CollidableCompositeLayer.jm_getNullInstance(), 0))
        end
        throw({:jreturn, PickupBehavior.jstatic_NULL_PICKUP_BEHAVIOR()})
    end)
  end


  def jnew(p_ownerLayerInterface, p_countedIndex) when is_integer(p_countedIndex) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_ownerLayerInterface, p_countedIndex)
    this
  end

  def jinit(this, p_ownerLayerInterface, p_countedIndex) when is_integer(p_countedIndex) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :ownerLayerInterface, p_ownerLayerInterface)
        JR.put(this, :countedIndex, p_countedIndex)
    end)
  end


  def jm_doPickup(this, p_pickupProcessorInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_healthInterfaceCompositeInterface = JR.get(this, :ownerLayerInterface)
            if JR.call(JR.call(l_healthInterfaceCompositeInterface, :jm_getHealthInterface, []), :jm_isAlive, []) do
                JR.call(p_pickupProcessorInterface, :jm_process, [JR.get(this, :ownerLayerInterface)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "doPickup", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_doPickupLayer(this, p_pickupLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_pickedUpLayerInterfaceFactoryInterface = JR.call(p_pickupLayerInterface, :jm_getPickedUpLayerInterfaceFactoryInterface, [])
            l_pickedUpLayerType = JR.call(l_pickedUpLayerInterfaceFactoryInterface, :jm_getPickedUpLayerType, [])
            l_pickedUpLayerTypeFactory = PickedUpLayerTypeFactory.jm_getInstance()
            if ((((l_pickedUpLayerType == JR.get(l_pickedUpLayerTypeFactory, :BEAM)) || (l_pickedUpLayerType == JR.get(l_pickedUpLayerTypeFactory, :MINE))) || (l_pickedUpLayerType == JR.get(l_pickedUpLayerTypeFactory, :PROJECTILE))) || (l_pickedUpLayerType == JR.get(l_pickedUpLayerTypeFactory, :ENHANCEMENT))) do
                JR.call(this, :jm_add, [l_pickedUpLayerInterfaceFactoryInterface])
            else
                if (JR.call(l_pickedUpLayerInterfaceFactoryInterface, :jm_getPickedUpLayerType, []) == JR.get(l_pickedUpLayerTypeFactory, :PART)) do
                l_collidableDestroyableDamageableLayer = JR.get(this, :ownerLayerInterface)
                JR.call(l_collidableDestroyableDamageableLayer, :jm_addPart, [l_pickedUpLayerInterfaceFactoryInterface])
            else
                if (l_pickedUpLayerType == JR.get(l_pickedUpLayerTypeFactory, :NONE)) do
                nil
            else
                l_pickupProcessorInterface = l_pickedUpLayerInterfaceFactoryInterface
                JR.call(this, :jm_doPickup, [l_pickupProcessorInterface])
            end
            end
            end
            JR.call(p_pickupLayerInterface, :jm_setPickedUp, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            PreLogUtil.jm_putOE(JR.get(l_commonStrings, :EXCEPTION), this, "doPickup", JR.lget(f, :e))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_add(this, p_countedPickedUpLayerInterfaceFactoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_partIndex = JR.int32(JR.call(p_countedPickedUpLayerInterfaceFactoryInterface, :jm_getId, []) + JR.get(this, :countedIndex))
        JR.call(this, :jm_addAt, [p_countedPickedUpLayerInterfaceFactoryInterface, l_partIndex])
    end)
  end


  def jm_addAt(this, p_countedPickedUpLayerInterfaceFactoryInterface, p_partIndex) when is_integer(p_partIndex) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_collidableDestroyableDamageableLayer = JR.get(this, :ownerLayerInterface)
        l_countedLayerInterfaceFactory = JR.aget(JR.call(l_collidableDestroyableDamageableLayer, :jm_getPartInterfaceArray, []), p_partIndex)
        JR.call(l_countedLayerInterfaceFactory, :jm_setTotal, [JR.int32(JR.call(l_countedLayerInterfaceFactory, :jm_getTotal, []) + JR.call(p_countedPickedUpLayerInterfaceFactoryInterface, :jm_getTotal, []))])
    end)
  end


  def jm_getFirstAvailableCountedLayerInterfaceFactory(this, p_pickedUpLayerTypeArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_collidableDestroyableDamageableLayer = JR.get(this, :ownerLayerInterface)
        l_partInterfaceArray = JR.call(l_collidableDestroyableDamageableLayer, :jm_getPartInterfaceArray, [])
        l_size = JR.alength(l_partInterfaceArray)
        JR.lset(f, :nextCountedLayerInterfaceFactory, nil)
        JR.lset(f, :countedPickedUpLayerInterfaceFactory, nil)
        (jloop_n74811 = fn jloop_n74811, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :nextCountedLayerInterfaceFactory, JR.aget(JR.call(l_collidableDestroyableDamageableLayer, :jm_getPartInterfaceArray, []), l_index))
            JR.lset(f, :countedPickedUpLayerInterfaceFactory, JR.call(JR.lget(f, :nextCountedLayerInterfaceFactory), :jm_getCountedPickedUpLayerInterfaceFactory, []))
            JR.lset(f, :index2, JR.alength(p_pickedUpLayerTypeArray))
            JR.jfor(fn -> (JR.lpreinc(f, :index2, -1, :int32) >= 0) end, fn -> nil end, fn ->
                if (JR.call(JR.lget(f, :countedPickedUpLayerInterfaceFactory), :jm_getPickedUpLayerType, []) == JR.aget(p_pickedUpLayerTypeArray, JR.lget(f, :index2))) do
                    if (JR.call(JR.lget(f, :nextCountedLayerInterfaceFactory), :jm_getTotal, []) > 0) do
                        throw({:jreturn, JR.lget(f, :nextCountedLayerInterfaceFactory)})
                    end
                end
            end)
            jloop_n74811.(jloop_n74811, JR.int32(l_index + 1))
          end
        end
        jloop_n74811.(jloop_n74811, JR.get(this, :countedIndex)))
        throw({:jreturn, CountedLayerInterfaceFactoryPart.jstatic_NULL_COUNTED_LAYER_INTERFACE_FACTORY()})
    end)
  end


  def jm_getCountedLayerInterfaceFactoryForSlot(this, p_slotIndex) when is_integer(p_slotIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :currentSlot, 0)
        l_collidableDestroyableDamageableLayer = JR.get(this, :ownerLayerInterface)
        l_partInterfaceArray = JR.call(l_collidableDestroyableDamageableLayer, :jm_getPartInterfaceArray, [])
        l_size = JR.alength(l_partInterfaceArray)
        JR.lset(f, :nextCountedLayerInterfaceFactory, nil)
        (jloop_n75444 = fn jloop_n75444, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :nextCountedLayerInterfaceFactory, JR.aget(JR.call(l_collidableDestroyableDamageableLayer, :jm_getPartInterfaceArray, []), l_index))
            if (JR.call(JR.lget(f, :nextCountedLayerInterfaceFactory), :jm_getTotal, []) > 0) do
                if (JR.lget(f, :currentSlot) == p_slotIndex) do
                    throw({:jreturn, JR.lget(f, :nextCountedLayerInterfaceFactory)})
                else
                    JR.lpostinc(f, :currentSlot, 1, :int32)
                end
            end
            jloop_n75444.(jloop_n75444, JR.int32(l_index + 1))
          end
        end
        jloop_n75444.(jloop_n75444, JR.get(this, :countedIndex)))
        throw({:jreturn, CountedLayerInterfaceFactoryPart.jstatic_NULL_COUNTED_LAYER_INTERFACE_FACTORY()})
    end)
  end


  def jm_getCountedIndex(this) do
    _ = this
    JR.get(this, :countedIndex)
  end
end


