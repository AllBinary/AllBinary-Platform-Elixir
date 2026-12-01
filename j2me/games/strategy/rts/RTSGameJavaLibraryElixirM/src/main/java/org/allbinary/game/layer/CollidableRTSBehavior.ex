# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

defmodule CollidableRTSBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: CollidableDestroyableDamageableBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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
        CollidableRTSBehavior.jinitfields(this)
    end)
  end


  def jm_isCollision(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :ownerLayer, p_ownerLayer)
      JR.lset(f, :collidableInterfaceCompositeInterface, p_collidableInterfaceCompositeInterface)
        JR.lset(f, :collisionTypeFactory, CollisionTypeFactory.jm_getInstance())
        JR.lset(f, :collisionType, JR.call(JR.call(JR.lget(f, :collidableInterfaceCompositeInterface), :jm_getCollidableInferface, []), :jm_getCollisionTypeWith, [JR.lget(f, :ownerLayer)]))
        if (JR.lget(f, :collisionType) == JR.get(JR.lget(f, :collisionTypeFactory), :PICKUP)) do
            nil
        else
            if (JR.lget(f, :collisionType) == JR.get(JR.lget(f, :collisionTypeFactory), :COLLISION)) do
            throw({:jreturn, JR.scall(CollidableDestroyableDamageableBehavior, :jm_isCollision, [this, JR.lget(f, :ownerLayer), JR.lget(f, :collidableInterfaceCompositeInterface)])})
        else
            if ((((JR.call(JR.lget(f, :collidableInterfaceCompositeInterface), :jm_getX2, []) <= JR.call(JR.lget(f, :ownerLayer), :jm_getXP, [])) || (JR.call(JR.lget(f, :collidableInterfaceCompositeInterface), :jm_getY2, []) <= JR.call(JR.lget(f, :ownerLayer), :jm_getYP, []))) || (JR.call(JR.lget(f, :collidableInterfaceCompositeInterface), :jm_getYP, []) >= JR.call(JR.lget(f, :ownerLayer), :jm_getY2, []))) || (JR.call(JR.lget(f, :collidableInterfaceCompositeInterface), :jm_getXP, []) >= JR.call(JR.lget(f, :ownerLayer), :jm_getX2, []))) do
                throw({:jreturn, false})
            else
                throw({:jreturn, true})
            end
        end
        end
        throw({:jreturn, false})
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
            nil
        else
            if (JR.lget(f, :collisionType) == JR.get(JR.lget(f, :collisionTypeFactory), :COLLISION)) do
            JR.scall(CollidableDestroyableDamageableBehavior, :jm_collide, [this, JR.lget(f, :ownerLayer), JR.lget(f, :collidableInterfaceCompositeInterface)])
        else
            JR.call(this, :jm_collideNone, [JR.lget(f, :ownerLayer), JR.lget(f, :collidableInterfaceCompositeInterface)])
        end
        end
    end)
  end


  def jm_collideNone(this, p_ownerLayer, p_collidableInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :ownerLayer, p_ownerLayer)
      JR.lset(f, :collidableInterface, p_collidableInterface)
        nil
    end)
  end
end


