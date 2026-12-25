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

defmodule BasicWeaponPart do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [PartInterface, SalvoInterface]
  def jstatic_method?(:jm_createBasicWeaponPart, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setOwnerLayerInterface), do: AllBinaryLayer
  def jparam_type(:jm_setAnimationInterface), do: Animation
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(:jm_setWeaponProperties), do: WeaponProperties
  def jparam_type(_), do: nil

def jstatic_NULL_BASIC_WEAPON_PART(), do: JR.static_get(__MODULE__, :NULL_BASIC_WEAPON_PART, fn -> nil end)
  def jstatic_set_NULL_BASIC_WEAPON_PART(value), do: JR.static_put(__MODULE__, :NULL_BASIC_WEAPON_PART, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_BASIC_WEAPON_PART, fn -> jstatic_set_NULL_BASIC_WEAPON_PART(BasicWeaponPart.jm_createBasicWeaponPart(JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :animationInterface, nil)
    JR.put(this, :ownerLayerInterface, nil)
    JR.put(this, :weaponProperties, nil)
    JR.put(this, :scoreableInterface, nil)
    JR.put(this, :relativeRelationship, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :animationInterface, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
        JR.rput(this, :ownerLayerInterface, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER())
        JR.rput(this, :weaponProperties, WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES())
        JR.rput(this, :scoreableInterface, NoScoreable.jm_getInstance())
        JR.rput(this, :relativeRelationship, RelativeRelationship.jstatic_NULL_RELATIVE_RELATIONSHIP())
    nil
  end


  def jm_createBasicWeaponPart(p_animationInterface) do
    JR.class_init(__MODULE__)
    BasicWeaponPart.jnew(p_animationInterface, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER(), WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES(), NoScoreable.jm_getInstance(), RelativeRelationship.jstatic_NULL_RELATIVE_RELATIONSHIP())
  end


  def jnew(p_animationInterface, p_sourceLayerInterface, p_weaponProperties, p_scoreableInterface, p_relativeRelationship) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationInterface, p_sourceLayerInterface, p_weaponProperties, p_scoreableInterface, p_relativeRelationship)
    this
  end

  def jinit(this, p_animationInterface, p_sourceLayerInterface, p_weaponProperties, p_scoreableInterface, p_relativeRelationship) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_init, [p_sourceLayerInterface, p_weaponProperties, p_scoreableInterface, p_relativeRelationship])
        JR.call(this, :jm_setAnimationInterface, [p_animationInterface])
    end)
  end


  def jm_init(this, p_sourceLayerInterface, p_weaponProperties, p_scoreableInterface, p_relativeRelationship) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setOwnerLayerInterface, [p_sourceLayerInterface])
        JR.call(this, :jm_setWeaponProperties, [p_weaponProperties])
        JR.rput(this, :scoreableInterface, p_scoreableInterface)
        JR.rput(this, :relativeRelationship, p_relativeRelationship)
    end)
  end


  def jm_process(this, p_allbinaryLayerManager, p_angle, p_otherAngle) when is_integer(p_angle) and is_integer(p_otherAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_processScore, [p_allbinaryLayerManager, p_angle, p_otherAngle, JR.call(this, :jm_getWeaponProperties, []), JR.get(this, :scoreableInterface)])
    end)
  end


  def jm_processScore(this, p_allbinaryLayerManager, p_angle, p_otherAngle, p_weaponProperties, p_scoreableInterface) when is_integer(p_angle) and is_integer(p_otherAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("Exception", JR.get(CommonStrings.jm_getInstance(), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_getOwnerLayerInterface(this) do
    _ = this
    JR.get(this, :ownerLayerInterface)
  end


  def jm_setOwnerLayerInterface(this, p_ownerLayerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :ownerLayerInterface, p_ownerLayerInterface)
    end)
  end


  def jm_getAnimationInterface(this) do
    _ = this
    JR.get(this, :animationInterface)
  end


  def jm_setAnimationInterface(this, p_animationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :animationInterface, p_animationInterface)
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_viewPosition = JR.call(JR.call(this, :jm_getOwnerLayerInterface, []), :jm_getViewPosition, [])
        l_viewX = JR.call(l_viewPosition, :jm_getX, [])
        l_viewY = JR.call(l_viewPosition, :jm_getY, [])
        JR.call(JR.get(this, :animationInterface), :jm_paintXY, [p_graphics, l_viewX, l_viewY])
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getWeaponProperties(this) do
    _ = this
    JR.get(this, :weaponProperties)
  end


  def jm_setWeaponProperties(this, p_weaponProperties) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :weaponProperties, p_weaponProperties)
    end)
  end
end


