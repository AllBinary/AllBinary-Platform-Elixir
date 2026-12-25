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

defmodule ArcedMultiBeamWeaponPart do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicWeaponPart
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :weaponLayerCircularStaticPool, nil)
    JR.put(this, :total, 0)
    JR.put(this, :TOTAL_ANGLE, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.put(this, :TOTAL_ANGLE, JR.int32(JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE)))
    nil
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
        ArcedMultiBeamWeaponPart.jinitfields(this)
        JR.put(this, :total, p_total)
        JR.rput(this, :weaponLayerCircularStaticPool, p_weaponLayerCircularStaticPool)
    end)
  end


  def jm_processScore(this, p_allbinaryLayerManager, p_angle, p_otherAngle, p_weaponProperties, p_scoreableInterface) when is_integer(p_angle) and is_integer(p_otherAngle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_increment = JR.int16((JR.idiv((JR.int32(JR.get(this, :total) - 1)), JR.get(this, :TOTAL_ANGLE))))
        l_minAngle = JR.int16((JR.int32(JR.int32(p_angle) - (Bitwise.bsr((JR.int32(JR.int32(l_increment) * JR.get(this, :total))), 1)))))
        JR.lset(f, :next, 0)
        JR.lset(f, :weaponLayer, nil)
        (jloop_n73994 = fn jloop_n73994, l_index ->
          if (l_index < JR.get(this, :total)) do
            JR.lset(f, :weaponLayer, JR.call(JR.get(this, :weaponLayerCircularStaticPool), :jm_getInstanceWeaponLayer, [JR.call(this, :jm_getOwnerLayerInterface, []), JR.call(JR.get(this, :relativeRelationship), :jm_getX, []), JR.call(JR.get(this, :relativeRelationship), :jm_getY, []), 0, (JR.int32(l_minAngle + l_increment)), JR.int32(p_otherAngle), p_weaponProperties, p_scoreableInterface]))
            JR.call(p_allbinaryLayerManager, :jm_append, [JR.lget(f, :weaponLayer)])
            JR.lset(f, :next, JR.int32(JR.lget(f, :next) + JR.int32(l_increment)))
            jloop_n73994.(jloop_n73994, JR.int32(l_index + 1))
          end
        end
        jloop_n73994.(jloop_n73994, 0))
    end)
  end

  def jm_processScore(this, a1, a2, a3, a4, a5), do: JR.scall(BasicWeaponPart, :jm_processScore, [this, a1, a2, a3, a4, a5])
end


