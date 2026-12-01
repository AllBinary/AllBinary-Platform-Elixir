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
      JR.lset(f, :collidable, p_collidable)
        CollidableDestroyableDamageableBehavior.jinit(this, JR.lget(f, :collidable))
        CollidableVehicleBehavior.jinitfields(this)
    end)
  end


  def jm_collide(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :ownerLayer, p_ownerLayer)
      JR.lset(f, :collidableInterfaceCompositeInterface, p_collidableInterfaceCompositeInterface)
        JR.lset(f, :collisionTypeFactory, CollisionTypeFactory.jm_getInstance())
        JR.lset(f, :collisionType, JR.call(JR.call(JR.lget(f, :collidableInterfaceCompositeInterface), :jm_getCollidableInferface, []), :jm_getCollisionTypeWith, [JR.lget(f, :ownerLayer)]))
        if (JR.lget(f, :collisionType) == JR.get(JR.lget(f, :collisionTypeFactory), :PICKUP)) do
            JR.lset(f, :collidableDestroyableDamageableLayer, (JR.lget(f, :ownerLayer)))
            JR.call(JR.call(JR.lget(f, :collidableDestroyableDamageableLayer), :jm_getPickupBehavior, []), :jm_doPickupLayer, [JR.lget(f, :collidableInterfaceCompositeInterface)])
        else
            if (JR.lget(f, :collisionType) == JR.get(JR.lget(f, :collisionTypeFactory), :COLLISION)) do
            JR.scall(CollidableDestroyableDamageableBehavior, :jm_collide, [this, JR.lget(f, :ownerLayer), JR.lget(f, :collidableInterfaceCompositeInterface)])
        else
            JR.call(this, :jm_collideVehicle, [JR.lget(f, :ownerLayer), JR.lget(f, :collidableInterfaceCompositeInterface)])
        end
        end
    end)
  end


  def jm_collideInterface(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :ownerLayer, p_ownerLayer)
      JR.lset(f, :collidableInterfaceCompositeInterface, p_collidableInterfaceCompositeInterface)
        ForcedLogUtil.jm_log("Don't Use Interface Version It Is Slower", this)
    end)
  end


  def jm_collideVehicle(this, p_ownerLayer, p_vehiclePropertiesCompositeInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :ownerLayer, p_ownerLayer)
      JR.lset(f, :vehiclePropertiesCompositeInterface, p_vehiclePropertiesCompositeInterface)
        JR.lset(f, :ownerVehicleLayerInterface, (JR.lget(f, :ownerLayer)))
        JR.lset(f, :ownerVehicleProperties, JR.call(JR.lget(f, :ownerVehicleLayerInterface), :jm_getVehicleProperties, []))
        JR.lset(f, :vehicleProperties, JR.call(JR.lget(f, :vehiclePropertiesCompositeInterface), :jm_getVehicleProperties, []))
        JR.lset(f, :impactVelocityX, (JR.call(JR.call(JR.call(JR.lget(f, :ownerVehicleProperties), :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_getUnscaled, []) - JR.call(JR.call(JR.call(JR.lget(f, :vehicleProperties), :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_getUnscaled, [])))
        JR.lset(f, :impactVelocityY, (JR.call(JR.call(JR.call(JR.lget(f, :ownerVehicleProperties), :jm_getVelocityProperties, []), :jm_getVelocityYBasicDecimalP, []), :jm_getUnscaled, []) - JR.call(JR.call(JR.call(JR.lget(f, :vehicleProperties), :jm_getVelocityProperties, []), :jm_getVelocityYBasicDecimalP, []), :jm_getUnscaled, [])))
        if (JR.lget(f, :impactVelocityX) != 0) do
            JR.put(this, :halfImpactVelocityX, (Bitwise.bsr(JR.lget(f, :impactVelocityX), 1)))
            JR.call(JR.call(JR.call(JR.lget(f, :ownerVehicleProperties), :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_addlong, [JR.get(this, :halfImpactVelocityX)])
            JR.call(JR.call(JR.call(JR.lget(f, :vehicleProperties), :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_addlong, [JR.get(this, :halfImpactVelocityX)])
        else
            nil
        end
        if (JR.lget(f, :impactVelocityY) != 0) do
            JR.put(this, :halfImpactVelocityY, (Bitwise.bsr(JR.lget(f, :impactVelocityY), 1)))
            JR.call(JR.call(JR.call(JR.lget(f, :ownerVehicleProperties), :jm_getVelocityProperties, []), :jm_getVelocityYBasicDecimalP, []), :jm_addlong, [JR.get(this, :halfImpactVelocityY)])
            JR.call(JR.call(JR.call(JR.lget(f, :vehicleProperties), :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_addlong, [JR.get(this, :halfImpactVelocityY)])
        else
            nil
        end
        JR.call(this, :jm_collideFriction, [JR.lget(f, :ownerVehicleLayerInterface)])
        JR.call(this, :jm_collideFriction, [JR.lget(f, :vehiclePropertiesCompositeInterface)])
        JR.put(this, :totalImpactVelocity, JR.int64(JR.lget(f, :impactVelocityX) + JR.lget(f, :impactVelocityY)))
    end)
  end


  def jm_collideFriction(this, p_vehiclePropertiesCompositeInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :vehiclePropertiesCompositeInterface, p_vehiclePropertiesCompositeInterface)
        JR.lset(f, :vehicleFrictionProperties, JR.call(JR.call(JR.lget(f, :vehiclePropertiesCompositeInterface), :jm_getVehicleProperties, []), :jm_getVehicleFrictionProperties, []))
        JR.call(JR.call(JR.call(JR.lget(f, :vehiclePropertiesCompositeInterface), :jm_getVehicleProperties, []), :jm_getVehicleFrictionProperties, []), :jm_friction, [JR.call(JR.call(JR.lget(f, :vehiclePropertiesCompositeInterface), :jm_getVehicleProperties, []), :jm_getVelocityProperties, []), JR.call(JR.lget(f, :vehicleFrictionProperties), :jm_getCrashFrictionNominator, [])])
    end)
  end
end


