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
# package org.allbinary.game.combat

defmodule CombatBaseBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_COMBAT_BEHAVIOR(), do: JR.static_get(__MODULE__, :NULL_COMBAT_BEHAVIOR, fn -> nil end)
  def jstatic_set_NULL_COMBAT_BEHAVIOR(value), do: JR.static_put(__MODULE__, :NULL_COMBAT_BEHAVIOR, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_COMBAT_BEHAVIOR, fn -> jstatic_set_NULL_COMBAT_BEHAVIOR(CombatBaseBehavior.jnew(DamageableBaseBehavior.jm_getInstance(), DestroyableBaseBehavior.jm_getInstance())) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :damageableBaseBehavior, nil)
    JR.put(this, :destroyableBaseBehavior, nil)
    JR.put(this, :readyForExplosion, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_damageableBaseBehavior, p_destroyableBaseBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_damageableBaseBehavior, p_destroyableBaseBehavior)
    this
  end

  def jinit(this, p_damageableBaseBehavior, p_destroyableBaseBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :damageableBaseBehavior, p_damageableBaseBehavior)
        JR.rput(this, :destroyableBaseBehavior, p_destroyableBaseBehavior)
    end)
  end


  def jm_getDamageableBaseBehavior(this) do
    _ = this
    JR.get(this, :damageableBaseBehavior)
  end


  def jm_getDestroyableBaseBehavior(this) do
    _ = this
    JR.get(this, :destroyableBaseBehavior)
  end


  def jm_isReadyForExplosion(this) do
    _ = this
    JR.get(this, :readyForExplosion)
  end


  def jm_setReadyForExplosion(this, p_readyForExplosion) when is_boolean(p_readyForExplosion) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :readyForExplosion, p_readyForExplosion)
    end)
  end
end


