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
# package org.allbinary.game.layer.special

defmodule CollidableCharacterBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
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
        CollidableDestroyableDamageableBehavior.jinit(this, p_collidable)
        CollidableCharacterBehavior.jinitfields(this)
    end)
  end


  def jm_collide(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_collisionTypeFactory = CollisionTypeFactory.jm_getInstance()
        l_collisionType = JR.call(JR.call(p_collidableInterfaceCompositeInterface, :jm_getCollidableInferface, []), :jm_getCollisionTypeWith, [p_ownerLayer])
        if (l_collisionType == JR.get(l_collisionTypeFactory, :PICKUP)) do
            l_collidableDestroyableDamageableLayer = p_ownerLayer
            JR.call(JR.call(l_collidableDestroyableDamageableLayer, :jm_getPickupBehavior, []), :jm_doPickupLayer, [p_collidableInterfaceCompositeInterface])
        else
            JR.scall(CollidableDestroyableDamageableBehavior, :jm_collide, [this, p_ownerLayer, p_collidableInterfaceCompositeInterface])
        end
    end)
  end


  def jm_collideInterface(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED), this)
    end)
  end
end


