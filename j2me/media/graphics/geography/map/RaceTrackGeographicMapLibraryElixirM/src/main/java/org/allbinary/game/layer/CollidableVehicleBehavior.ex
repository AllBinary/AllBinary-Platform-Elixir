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

defmodule CollidableVehicleBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CollidableDestroyableDamageableBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_collideFriction), do: VehiclePropertiesCompositeInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :totalImpactVelocity, 0)
    JR.put(this, :halfImpactVelocityX, 0)
    JR.put(this, :halfImpactVelocityY, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :totalImpactVelocity, 0)
        
        
    nil
  end


  def jnew(p_collidable) when is_boolean(p_collidable) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_collidable)
    this
  end

  def jinit(this, p_collidable) when is_boolean(p_collidable) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CollidableDestroyableDamageableBehavior.jinit(this, p_collidable)
        CollidableVehicleBehavior.jinitfields(this)
    end)
  end


  def jm_collide(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_collisionTypeFactory = CollisionTypeFactory.jm_getInstance()
        l_collisionType = JR.call(JR.call(p_collidableInterfaceCompositeInterface, :jm_getCollidableInferface, []), :jm_getCollisionTypeWith, [p_ownerLayer])
        if (l_collisionType == JR.get(l_collisionTypeFactory, :PICKUP)) do
            l_collidableDestroyableDamageableLayer = (p_ownerLayer)
            JR.call(JR.call(l_collidableDestroyableDamageableLayer, :jm_getPickupBehavior, []), :jm_doPickupLayer, [p_collidableInterfaceCompositeInterface])
        else
            if (l_collisionType == JR.get(l_collisionTypeFactory, :COLLISION)) do
            JR.scall(CollidableDestroyableDamageableBehavior, :jm_collide, [this, p_ownerLayer, p_collidableInterfaceCompositeInterface])
        else
            JR.call(this, :jm_collideVehicle, [p_ownerLayer, p_collidableInterfaceCompositeInterface])
        end
        end
    end)
  end


  def jm_collideInterface(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log("Don't Use Interface Version It Is Slower", this)
    end)
  end


  def jm_collideVehicle(this, p_ownerLayer, p_vehiclePropertiesCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_ownerVehicleLayerInterface = (p_ownerLayer)
        l_ownerVehicleProperties = JR.call(l_ownerVehicleLayerInterface, :jm_getVehicleProperties, [])
        l_vehicleProperties = JR.call(p_vehiclePropertiesCompositeInterface, :jm_getVehicleProperties, [])
        l_impactVelocityX = (JR.call(JR.call(JR.call(l_ownerVehicleProperties, :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_getUnscaled, []) - JR.call(JR.call(JR.call(l_vehicleProperties, :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_getUnscaled, []))
        l_impactVelocityY = (JR.call(JR.call(JR.call(l_ownerVehicleProperties, :jm_getVelocityProperties, []), :jm_getVelocityYBasicDecimalP, []), :jm_getUnscaled, []) - JR.call(JR.call(JR.call(l_vehicleProperties, :jm_getVelocityProperties, []), :jm_getVelocityYBasicDecimalP, []), :jm_getUnscaled, []))
        if (l_impactVelocityX != 0) do
            JR.put(this, :halfImpactVelocityX, (Bitwise.bsr(l_impactVelocityX, 1)))
            JR.call(JR.call(JR.call(l_ownerVehicleProperties, :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_addlong, [JR.get(this, :halfImpactVelocityX)])
            JR.call(JR.call(JR.call(l_vehicleProperties, :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_addlong, [JR.get(this, :halfImpactVelocityX)])
        else
            nil
        end
        if (l_impactVelocityY != 0) do
            JR.put(this, :halfImpactVelocityY, (Bitwise.bsr(l_impactVelocityY, 1)))
            JR.call(JR.call(JR.call(l_ownerVehicleProperties, :jm_getVelocityProperties, []), :jm_getVelocityYBasicDecimalP, []), :jm_addlong, [JR.get(this, :halfImpactVelocityY)])
            JR.call(JR.call(JR.call(l_vehicleProperties, :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_addlong, [JR.get(this, :halfImpactVelocityY)])
        else
            nil
        end
        __MODULE__.jm_collideFriction(this, l_ownerVehicleLayerInterface)
        __MODULE__.jm_collideFriction(this, p_vehiclePropertiesCompositeInterface)
        JR.put(this, :totalImpactVelocity, JR.int64(l_impactVelocityX + l_impactVelocityY))
    end)
  end


  def jm_collideFriction(this, p_vehiclePropertiesCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vehicleFrictionProperties = JR.call(JR.call(p_vehiclePropertiesCompositeInterface, :jm_getVehicleProperties, []), :jm_getVehicleFrictionProperties, [])
        JR.call(JR.call(JR.call(p_vehiclePropertiesCompositeInterface, :jm_getVehicleProperties, []), :jm_getVehicleFrictionProperties, []), :jm_friction, [JR.call(JR.call(p_vehiclePropertiesCompositeInterface, :jm_getVehicleProperties, []), :jm_getVelocityProperties, []), JR.call(l_vehicleFrictionProperties, :jm_getCrashFrictionNominator, [])])
    end)
  end
end


