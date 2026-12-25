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

defmodule SimpleWeaponLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: WeaponLayer
  def jstatic_method?(:jm_createDestroyed, 0), do: true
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


  def jm_createDestroyed() do
    JR.call(JR.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance(), :jm_getProcedural, [JR.get(ExplosionResources.jm_getInstance(), :THIRD_EXPLOSION_RESOURCE)]), :jm_getInstanceAnimation, [JR.call(NullIndexedAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0])])
  end


  def jnew(p_name, p_remoteInfo, p_multiPlayerType, p_movement, p_animationInterface, p_destroyedAnimationInterface, p_rectangle, p_viewPosition) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_multiPlayerType) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_remoteInfo, p_multiPlayerType, p_movement, p_animationInterface, p_destroyedAnimationInterface, p_rectangle, p_viewPosition)
    this
  end

  def jinit(this, p_name, p_remoteInfo, p_multiPlayerType, p_movement, p_animationInterface, p_destroyedAnimationInterface, p_rectangle, p_viewPosition) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_multiPlayerType) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        WeaponLayer.jinit(this, p_name, p_remoteInfo, p_multiPlayerType, p_movement, p_animationInterface, p_destroyedAnimationInterface, p_rectangle, p_viewPosition)
        SimpleWeaponLayer.jinitfields(this)
        JR.call(this, :jm_setCollidableInferface, [CollidableWeaponBehavior.jnew(true)])
    end)
  end
end


