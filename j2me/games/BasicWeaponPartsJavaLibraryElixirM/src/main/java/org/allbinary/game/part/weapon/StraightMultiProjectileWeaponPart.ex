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

defmodule StraightMultiProjectileWeaponPart do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicWeaponPart
  def jstatic_method?(:jm_createStraightMultiProjectileWeaponPart, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :weaponLayerCircularStaticPool, nil)
    JR.put(this, :total, 0)
    JR.put(this, :noDecimalTrigTable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.rput(this, :noDecimalTrigTable, NoDecimalTrigTable.jm_getInstance())
    nil
  end


  def jm_createStraightMultiProjectileWeaponPart(p_animationInterface, p_weaponLayerCircularStaticPool) do
    StraightMultiProjectileWeaponPart.jnew(p_animationInterface, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER(), p_weaponLayerCircularStaticPool, 2, WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES(), NoScoreable.jm_getInstance(), RelativeRelationship.jstatic_NULL_RELATIVE_RELATIONSHIP())
  end


  def jnew(p_animationInterface, p_sourceLayerInterface, p_weaponLayerCircularStaticPool, p_total, p_weaponProperties, p_scoreableInterface, p_relativeRelationship) when is_integer(p_total) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationInterface, p_sourceLayerInterface, p_weaponLayerCircularStaticPool, p_total, p_weaponProperties, p_scoreableInterface, p_relativeRelationship)
    this
  end

  def jinit(this, p_animationInterface, p_sourceLayerInterface, p_weaponLayerCircularStaticPool, p_total, p_weaponProperties, p_scoreableInterface, p_relativeRelationship) when is_integer(p_total) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicWeaponPart.jinit(this, p_animationInterface, p_sourceLayerInterface, p_weaponProperties, p_scoreableInterface, p_relativeRelationship)
        StraightMultiProjectileWeaponPart.jinitfields(this)
        JR.put(this, :total, p_total)
        JR.rput(this, :weaponLayerCircularStaticPool, p_weaponLayerCircularStaticPool)
    end)
  end


  def jm_processScore(this, p_allbinaryLayerManager, p_angle, p_otherAngle, p_weaponProperties, p_scoreableInterface) when is_integer(p_angle) and is_integer(p_otherAngle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_sourceLayerInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        l_reducedWidth = (div(JR.int32(JR.call(l_sourceLayerInterface, :jm_getWidth, []) * 8), 10))
        l_halfWidth = (Bitwise.bsr(l_reducedWidth, 1))
        l_x = JR.call(JR.get(this, :relativeRelationship), :jm_getX, [])
        l_y = JR.call(JR.get(this, :relativeRelationship), :jm_getY, [])
        JR.lset(f, :sine, 0)
        JR.lset(f, :beamX, 0)
        JR.lset(f, :cosine, 0)
        JR.lset(f, :beamY, 0)
        JR.lset(f, :weaponLayer, nil)
        l_increment = JR.idiv(l_reducedWidth, (JR.int32(JR.get(this, :total) - 1)))
        JR.lset(f, :next, JR.int32(-l_halfWidth))
        (jloop_n74501 = fn jloop_n74501, l_index ->
          if (l_index < JR.get(this, :total)) do
            JR.lset(f, :sine, (JR.int64(JR.lget(f, :next) * JR.call(JR.get(this, :noDecimalTrigTable), :jm_sin, [JR.int32(p_angle)]))))
            JR.lset(f, :beamX, JR.int32((JR.ldiv(JR.lget(f, :sine), JR.get(JR.get(this, :noDecimalTrigTable), :SCALE)))))
            JR.lset(f, :cosine, (JR.int64(JR.lget(f, :next) * JR.call(JR.get(this, :noDecimalTrigTable), :jm_cos, [JR.int32(p_angle)]))))
            JR.lset(f, :beamY, JR.int32(-JR.int32((JR.ldiv(JR.lget(f, :cosine), JR.get(JR.get(this, :noDecimalTrigTable), :SCALE))))))
            JR.lset(f, :weaponLayer, JR.call(JR.get(this, :weaponLayerCircularStaticPool), :jm_getInstanceWeaponLayer, [l_sourceLayerInterface, JR.int32(l_x + JR.lget(f, :beamX)), JR.int32(l_y + JR.lget(f, :beamY)), 0, JR.int32(p_angle), JR.int32(p_otherAngle), p_weaponProperties, p_scoreableInterface]))
            JR.call(p_allbinaryLayerManager, :jm_append, [JR.lget(f, :weaponLayer)])
            JR.lset(f, :next, JR.int32(JR.lget(f, :next) + l_increment))
            jloop_n74501.(jloop_n74501, JR.int32(l_index + 1))
          end
        end
        jloop_n74501.(jloop_n74501, 0))
    end)
  end

  def jm_processScore(this, a1, a2, a3, a4, a5), do: JR.scall(BasicWeaponPart, :jm_processScore, [this, a1, a2, a3, a4, a5])
end


