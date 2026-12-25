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
# package org.allbinary.game.part.weapon

defmodule BasicProjectileWeaponPart do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicWeaponPart
  def jstatic_method?(:jm_createBasicProjectileWeaponPart, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :weaponLayerCircularStaticPool, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_createBasicProjectileWeaponPart(p_animationInterface, p_weaponLayerCircularStaticPool) do
    BasicProjectileWeaponPart.jnew(p_animationInterface, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER(), p_weaponLayerCircularStaticPool, WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES(), NoScoreable.jm_getInstance(), RelativeRelationship.jstatic_NULL_RELATIVE_RELATIONSHIP())
  end


  def jnew(p_animationInterface, p_sourceLayerInterface, p_weaponLayerCircularStaticPool, p_weaponProperties, p_scoreableInterface, p_relativeRelationship) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationInterface, p_sourceLayerInterface, p_weaponLayerCircularStaticPool, p_weaponProperties, p_scoreableInterface, p_relativeRelationship)
    this
  end

  def jinit(this, p_animationInterface, p_sourceLayerInterface, p_weaponLayerCircularStaticPool, p_weaponProperties, p_scoreableInterface, p_relativeRelationship) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicWeaponPart.jinit(this, p_animationInterface, p_sourceLayerInterface, p_weaponProperties, p_scoreableInterface, p_relativeRelationship)
        BasicProjectileWeaponPart.jinitfields(this)
        JR.rput(this, :weaponLayerCircularStaticPool, p_weaponLayerCircularStaticPool)
    end)
  end


  def jm_processScore(this, p_allbinaryLayerManager, p_angle, p_otherAngle, p_weaponProperties, p_scoreableInterface) when is_integer(p_angle) and is_integer(p_otherAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_weaponLayer = JR.call(JR.get(this, :weaponLayerCircularStaticPool), :jm_getInstanceWeaponLayer, [JR.call(this, :jm_getOwnerLayerInterface, []), JR.call(JR.get(this, :relativeRelationship), :jm_getX, []), JR.call(JR.get(this, :relativeRelationship), :jm_getY, []), JR.call(JR.get(this, :relativeRelationship), :jm_getZ, []), JR.int32(p_angle), JR.int32(p_otherAngle), p_weaponProperties, p_scoreableInterface])
        JR.call(p_allbinaryLayerManager, :jm_append, [l_weaponLayer])
    end)
  end

  def jm_processScore(this, a1, a2, a3, a4, a5), do: JR.scall(BasicWeaponPart, :jm_processScore, [this, a1, a2, a3, a4, a5])
end


