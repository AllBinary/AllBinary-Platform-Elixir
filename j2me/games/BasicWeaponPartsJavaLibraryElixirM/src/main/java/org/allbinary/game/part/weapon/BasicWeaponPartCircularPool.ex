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

defmodule BasicWeaponPartCircularPool do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: BasicWeaponPartFactoryInterface
  def jparam_type(_), do: nil

def jstatic_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL(), do: JR.static_get(__MODULE__, :NULL_BASIC_WEAPON_PART_CIRCULAR_POOL, fn -> nil end)
  def jstatic_set_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL(value), do: JR.static_put(__MODULE__, :NULL_BASIC_WEAPON_PART_CIRCULAR_POOL, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_BASIC_WEAPON_PART_CIRCULAR_POOL, fn -> jstatic_set_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL(BasicWeaponPartCircularPool.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :basicWeaponPart, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, SynchObject.jnew())
        JR.rput(this, :basicWeaponPart, BasicWeaponPart.jstatic_NULL_BASIC_WEAPON_PART())
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_init(this, p_basicWeaponPartFactoryInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :basicWeaponPart, JR.call(p_basicWeaponPartFactoryInterface, :jm_getInstance, []))
    end)
  end


  def jm_getInstance(this, p_sourceLayerInterface, p_weaponProperties, p_scoreableInterface, p_relativeRelationship) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(JR.get(this, :basicWeaponPart), :jm_init, [p_sourceLayerInterface, p_weaponProperties, p_scoreableInterface, p_relativeRelationship])
            throw({:jreturn, JR.get(this, :basicWeaponPart)})
        end)
    end)
  end
end


