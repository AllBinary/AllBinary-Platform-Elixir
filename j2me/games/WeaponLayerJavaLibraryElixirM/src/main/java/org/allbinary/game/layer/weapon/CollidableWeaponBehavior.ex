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
# package org.allbinary.game.layer.weapon

defmodule CollidableWeaponBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CollidableDestroyableDamageableBehavior
  def jstatic_method?(:jm_getNullInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: AllBinaryLayer
  def jparam_type(:jm_getCollisionTypeWith), do: AllBinaryLayer
  def jparam_type(_), do: nil

def jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR(), do: JR.static_get(__MODULE__, :NULL_COLLIDABLE_WEAPON_BEHAVIOR, fn -> nil end)
  def jstatic_set_NULL_COLLIDABLE_WEAPON_BEHAVIOR(value), do: JR.static_put(__MODULE__, :NULL_COLLIDABLE_WEAPON_BEHAVIOR, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_COLLIDABLE_WEAPON_BEHAVIOR, fn -> jstatic_set_NULL_COLLIDABLE_WEAPON_BEHAVIOR(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :collided, false)
    JR.put(this, :collisionHelper, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jm_getNullInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (CollidableWeaponBehavior.jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            CollidableWeaponBehavior.jstatic_set_NULL_COLLIDABLE_WEAPON_BEHAVIOR(CollidableWeaponBehavior.jnew(false))
        end
        throw({:jreturn, CollidableWeaponBehavior.jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR()})
    end)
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
        CollidableWeaponBehavior.jinitfields(this)
        __MODULE__.jm_setCollided(this, false)
        JR.call(this, :jm_setCollidable, [true])
        JR.rput(this, :collisionHelper, CollidableHelperFactory.jm_getInstance())
    end)
  end


  def jm_init(this, p_sourceLayerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_setCollided(this, false)
        JR.call(JR.get(this, :collisionHelper), :jm_setOwnerLayerInterface, [p_sourceLayerInterface])
    end)
  end


  def jm_isCollision(this, p_ownerLayer, p_collisionLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :collisionHelper), :jm_isCollidable, [p_collisionLayer]) do
            if (JR.aget(JR.call(p_ownerLayer, :jm_getGroupInterface, []), 0) != JR.aget(JR.call(p_collisionLayer, :jm_getGroupInterface, []), 0)) do
                throw({:jreturn, JR.scall(CollidableDestroyableDamageableBehavior, :jm_isCollision, [this, p_ownerLayer, p_collisionLayer])})
            end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_collide(this, p_ownerLayer, p_collisionLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(CollidableDestroyableDamageableBehavior, :jm_collide, [this, p_ownerLayer, p_collisionLayer])
        JR.put(this, :collided, true)
    end)
  end


  def jm_isCollisionInterface(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :collisionHelper), :jm_isCollidable, [p_collidableInterfaceCompositeInterface]) do
            l_layerInterface = p_collidableInterfaceCompositeInterface
            if (JR.aget(JR.call(p_ownerLayer, :jm_getGroupInterface, []), 0) != JR.aget(JR.call(l_layerInterface, :jm_getGroupInterface, []), 0)) do
                if JR.call(JR.get(this, :layerCollisionUtil), :jm_isCollision, [p_ownerLayer, l_layerInterface]) do
                    throw({:jreturn, true})
                end
            end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_collideInterface(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_ownerDamageableInterface = p_ownerLayer
        l_damageableInterface = p_collidableInterfaceCompositeInterface
        JR.call(JR.get(this, :damageUtil), :jm_process, [l_ownerDamageableInterface, l_damageableInterface])
        JR.put(this, :collided, true)
    end)
  end


  def jm_getCollisionTypeWith(this, p_layerInterface) do
    _ = this
    JR.get(CollisionTypeFactory.jm_getInstance(), :COLLISION)
  end


  def jm_isCollided(this) do
    _ = this
    JR.get(this, :collided)
  end


  def jm_setCollided(this, p_collided) when is_boolean(p_collided) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :collided, p_collided)
    end)
  end

  def jm_setCollided(this, a1), do: JR.scall(CollidableDestroyableDamageableBehavior, :jm_setCollided, [this, a1])
end


