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

defmodule PickupLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MultiPlayerGameLayer
  def jinterfaces(), do: [PickedUpLayerInterface, PickupableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(:jm_set), do: GL
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :pickedUpLayerInterfaceFactoryInterface, nil)
    JR.put(this, :destroyed, false)
    JR.put(this, :animationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :pickedUpLayerInterfaceFactoryInterface, CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY())
        
        JR.rput(this, :animationInterface, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
    nil
  end


  def jnew(p_name, p_remoteInfo, p_total, p_pickedUpLayerInterfaceFactoryInterface, p_animationInterface, p_rectangle, p_viewPosition) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_total) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_remoteInfo, p_total, p_pickedUpLayerInterfaceFactoryInterface, p_animationInterface, p_rectangle, p_viewPosition)
    this
  end

  def jinit(this, p_name, p_remoteInfo, p_total, p_pickedUpLayerInterfaceFactoryInterface, p_animationInterface, p_rectangle, p_viewPosition) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_total) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        MultiPlayerGameLayer.jinit(this, p_remoteInfo, JR.get(BasicGroupFactory.jm_getInstance(), :NONE_ARRAY), p_name, p_rectangle, p_viewPosition)
        PickupLayer.jinitfields(this)
        JR.call(this, :jm_setCollidableInferface, [JR.call(CollidableAlwaysPickupNeverCollideBehaviorFactory.jm_getInstance(), :jm_createBehavior, [])])
        JR.call(this, :jm_setLayerWidth, [10])
        JR.call(this, :jm_setLayerHeight, [10])
        JR.call(this, :jm_init, [p_pickedUpLayerInterfaceFactoryInterface, p_animationInterface])
    end)
  end


  def jm_init(this, p_pickedUpLayerInterfaceFactoryInterface, p_animationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :pickedUpLayerInterfaceFactoryInterface, p_pickedUpLayerInterfaceFactoryInterface)
        JR.rput(this, :animationInterface, p_animationInterface)
        JR.call(this, :jm_setDestroyed, [false])
    end)
  end


  def jm_initXYZ(this, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setPosition, [p_x, p_y, p_z])
    end)
  end

  def jm_initXYZ(this, a1, a2, a3), do: JR.scall(MultiPlayerGameLayer, :jm_initXYZ, [this, a1, a2, a3])


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_viewPosition = JR.call(this, :jm_getViewPosition, [])
        l_viewX = JR.call(l_viewPosition, :jm_getX, [])
        l_viewY = JR.call(l_viewPosition, :jm_getY, [])
        JR.call(JR.get(this, :animationInterface), :jm_paintXY, [p_graphics, l_viewX, l_viewY])
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_viewPosition = JR.call(this, :jm_getViewPosition, [])
        l_viewX = JR.call(l_viewPosition, :jm_getX, [])
        l_viewY = JR.call(l_viewPosition, :jm_getY, [])
        JR.call(JR.get(this, :animationInterface), :jm_paintThreedXYZ, [p_graphics, l_viewX, l_viewY, 3])
    end)
  end


  def jm_getPickedUpLayerInterfaceFactoryInterface(this) do
    _ = this
    JR.get(this, :pickedUpLayerInterfaceFactoryInterface)
  end


  def jm_setPickedUp(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setDestroyed, [true])
    end)
  end


  def jm_isDestroyed(this) do
    _ = this
    JR.get(this, :destroyed)
  end


  def jm_setDestroyed(this, p_destroyed) when is_boolean(p_destroyed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :destroyed, p_destroyed)
        if JR.call(this, :jm_isDestroyed, []) do
            JR.call(DestroyedLayerProcessor.jm_getInstance(), :jm_add, [this])
        end
    end)
  end

  def jm_setDestroyed(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setDestroyed, [this, a1])


  def jm_damage(this, p_damage, p_damageType) when is_integer(p_damage) and is_integer(p_damageType) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_damage(this, a1, a2), do: JR.scall(MultiPlayerGameLayer, :jm_damage, [this, a1, a2])


  def jm_getDamage(this, p_damageType) when is_integer(p_damageType) do
    _ = this
    0
  end

  def jm_getDamage(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_getDamage, [this, a1])


  def jm_set(this, p_gl) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_openGLSurfaceChangedInterface = JR.get(this, :animationInterface)
        JR.call(l_openGLSurfaceChangedInterface, :jm_set, [p_gl])
    end)
  end
end


