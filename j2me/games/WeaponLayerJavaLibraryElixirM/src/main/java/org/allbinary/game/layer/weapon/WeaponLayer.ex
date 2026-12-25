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

defmodule WeaponLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MultiPlayerGameLayer
  def jinterfaces(), do: [TickableInterface]
  def jstatic_method?(:jm_getStaticType, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setCollidableInferface), do: CollidableBaseBehavior
  def jparam_type(:jm_processTick), do: AllBinaryLayerManager
  def jparam_type(:jm_setAnimationInterface), do: Animation
  def jparam_type(:jm_setInitAnimationInterfaceP), do: Animation
  def jparam_type(:jm_setOwnerLayerInterface), do: AllBinaryLayer
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(:jm_setMovement), do: Movement
  def jparam_type(:jm_setWeaponPropertiesP), do: WeaponProperties
  def jparam_type(:jm_set), do: GL
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :animationInterface, nil)
    JR.put(this, :initAnimationInterface, nil)
    JR.put(this, :destroyedAnimationInterface, nil)
    JR.put(this, :sourceLayerInterface, nil)
    JR.put(this, :totalDamage, 0)
    JR.put(this, :initDamage, 0)
    JR.put(this, :destroyed, false)
    JR.put(this, :scoreableInterface, nil)
    JR.put(this, :movement, nil)
    JR.put(this, :weaponProperties, nil)
    JR.put(this, :multiPlayerType, 0)
    JR.put(this, :collidableWeaponBehavior, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :animationInterface, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
        
        
        JR.rput(this, :sourceLayerInterface, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER())
        
        
        JR.put(this, :destroyed, true)
        JR.rput(this, :scoreableInterface, NoScoreable.jm_getInstance())
        
        JR.rput(this, :weaponProperties, WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES())
        
        JR.rput(this, :collidableWeaponBehavior, CollidableWeaponBehavior.jm_getNullInstance())
    nil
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
        MultiPlayerGameLayer.jinit(this, p_remoteInfo, JR.get(BasicGroupFactory.jm_getInstance(), :NONE_ARRAY), p_name, p_rectangle, p_viewPosition)
        WeaponLayer.jinitfields(this)
        JR.rput(this, :initAnimationInterface, p_animationInterface)
        JR.call(this, :jm_setAnimationInterface, [p_animationInterface])
        JR.rput(this, :destroyedAnimationInterface, p_destroyedAnimationInterface)
        JR.rput(this, :movement, p_movement)
        JR.put(this, :multiPlayerType, p_multiPlayerType)
    end)
  end


  def jm_setCollidableInferface(this, p_collidableInferface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(MultiPlayerGameLayer, :jm_setCollidableInferface, [this, p_collidableInferface])
        JR.rput(this, :collidableWeaponBehavior, JR.call(this, :jm_getCollidableInferface, []))
    end)
  end


  def jm_initXYZ(this, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :x, p_x)
        JR.rput(this, :y, p_y)
        JR.rput(this, :z, p_z)
    end)
  end

  def jm_initXYZ(this, a1, a2, a3), do: JR.scall(MultiPlayerGameLayer, :jm_initXYZ, [this, a1, a2, a3])


  def jm_init(this, p_sourceLayerInterface, p_angle, p_otherAngle, p_weaponProperties, p_scoreable) when is_integer(p_angle) and is_integer(p_otherAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setWeaponPropertiesP, [p_weaponProperties])
        JR.call(this, :jm_setReadyForExplosion, [false])
        JR.call(this, :jm_setAnimationInterface, [JR.call(this, :jm_getInitAnimationInterfaceP, [])])
        JR.call(this, :jm_setOwnerLayerInterface, [p_sourceLayerInterface])
        JR.call(JR.get(this, :collidableWeaponBehavior), :jm_init, [p_sourceLayerInterface])
        JR.call(this, :jm_setGroupInterfaces, [])
        if (p_scoreable != nil) do
            JR.rput(this, :scoreableInterface, p_scoreable)
        end
        JR.put(this, :totalDamage, 0)
        JR.put(this, :initDamage, JR.call(p_weaponProperties, :jm_getDamage, []))
        JR.call(this, :jm_setDestroyed, [false])
        JR.call(JR.get(this, :movement), :jm_init, [JR.call(p_weaponProperties, :jm_getSpeed, []), p_angle, p_otherAngle])
    end)
  end

  def jm_init(this, a1, a2, a3, a4, a5), do: JR.scall(MultiPlayerGameLayer, :jm_init, [this, a1, a2, a3, a4, a5])


  def jm_setGroupInterfaces(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_basicGroupFactory = BasicGroupFactory.jm_getInstance()
        if (JR.aget(JR.call(JR.get(this, :sourceLayerInterface), :jm_getGroupInterface, []), 0) == JR.get(l_basicGroupFactory, :ENEMY)) do
            JR.call(this, :jm_setGroupInterface, [JR.get(l_basicGroupFactory, :ENEMY_ARRAY)])
        else
            JR.call(this, :jm_setGroupInterface, [JR.call(JR.get(this, :sourceLayerInterface), :jm_getGroupInterface, [])])
        end
    end)
  end


  def jm_processTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_isExhausted, []) && !JR.call(this, :jm_isDestroyed, [])) do
            if JR.call(this, :jm_isReadyForExplosion, []) do
                l_indexedAnimationInterface = JR.call(this, :jm_getAnimationInterface, [])
                l_currentFrame = JR.call(l_indexedAnimationInterface, :jm_getFrame, [])
                if (l_currentFrame < JR.int32(JR.call(l_indexedAnimationInterface, :jm_getAnimationSize, []) - 1)) do
                    JR.call(l_indexedAnimationInterface, :jm_nextFrame, [])
                else
                    JR.call(this, :jm_setDestroyed, [true])
                end
            else
                l_collidableWeaponBehavior = JR.call(this, :jm_getCollidableInferface, [])
                if JR.call(l_collidableWeaponBehavior, :jm_isCollided, []) do
                    JR.call(this, :jm_setAnimationInterface, [JR.get(this, :destroyedAnimationInterface)])
                    JR.call(JR.call(this, :jm_getMovement, []), :jm_stop, [])
                    JR.call(this, :jm_setReadyForExplosion, [true])
                else
                    JR.call(this, :jm_setDestroyed, [true])
                end
            end
        end
        JR.call(JR.get(this, :movement), :jm_process, [this])
        JR.put(this, :totalDamage, JR.int32(JR.get(this, :totalDamage) + JR.int32(JR.call(JR.get(this, :weaponProperties), :jm_getDissipation, []))))
    end)
  end


  def jm_isDestroyed(this) do
    _ = this
    JR.get(this, :destroyed)
  end


  def jm_damage(this, p_damage, p_damageType) when is_integer(p_damage) and is_integer(p_damageType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :totalDamage, JR.int32(JR.get(this, :totalDamage) + JR.int32(p_damage * p_damage)))
    end)
  end

  def jm_damage(this, a1, a2), do: JR.scall(MultiPlayerGameLayer, :jm_damage, [this, a1, a2])


  def jm_givePoints(this, p_total) when is_integer(p_total) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :scoreableInterface), :jm_addPoints, [JR.int32(JR.call(GameConfigurationUtil.jm_getInstance(), :jm_getCompetitionValue, []) * p_total)])
    end)
  end

  def jm_givePoints(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_givePoints, [this, a1])


  def jm_isExhausted(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(this, :totalDamage) > JR.call(this, :jm_getInitDamage, [])) || (JR.get(this, :totalDamage) < 0)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_getDamage(this, p_damageType) when is_integer(p_damageType) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(this, :jm_isExhausted, []) do
            l_total = JR.int32(JR.call(this, :jm_getInitDamage, []) - JR.get(this, :totalDamage))
            JR.call(this, :jm_givePoints, [l_total])
            throw({:jreturn, l_total})
        end
        throw({:jreturn, 0})
    end)
  end

  def jm_getDamage(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_getDamage, [this, a1])


  def jm_setDestroyed(this, p_destroyed) when is_boolean(p_destroyed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :destroyed, p_destroyed)
        if JR.call(this, :jm_isDestroyed, []) do
            JR.rput(this, :scoreableInterface, NoScoreable.jm_getInstance())
            JR.call(DestroyedLayerProcessor.jm_getInstance(), :jm_add, [this])
        end
    end)
  end

  def jm_setDestroyed(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setDestroyed, [this, a1])


  def jm_getInitDamage(this) do
    _ = this
    JR.get(this, :initDamage)
  end


  def jm_setAnimationInterface(this, p_animationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :animationInterface, p_animationInterface)
    end)
  end


  def jm_getAnimationInterface(this) do
    _ = this
    JR.get(this, :animationInterface)
  end


  def jm_getInitAnimationInterfaceP(this) do
    _ = this
    JR.get(this, :initAnimationInterface)
  end


  def jm_setInitAnimationInterfaceP(this, p_initAnimationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :initAnimationInterface, p_initAnimationInterface)
    end)
  end


  def jm_getDestroyedAnimationInterface(this) do
    _ = this
    JR.get(this, :destroyedAnimationInterface)
  end


  def jm_getOwnerLayerInterface(this) do
    _ = this
    JR.get(this, :sourceLayerInterface)
  end


  def jm_setOwnerLayerInterface(this, p_sourceLayerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :sourceLayerInterface, p_sourceLayerInterface)
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_viewPosition = JR.call(this, :jm_getViewPosition, [])
        JR.call(JR.get(this, :animationInterface), :jm_paintXY, [p_graphics, JR.int32(JR.call(l_viewPosition, :jm_getX, []) - JR.call(this, :jm_getHalfWidth, [])), JR.int32(JR.call(l_viewPosition, :jm_getY, []) - JR.call(this, :jm_getHalfHeight, []))])
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_viewPosition = JR.call(this, :jm_getViewPosition, [])
        JR.call(JR.get(this, :animationInterface), :jm_paintThreedXYZ, [p_graphics, JR.int32(JR.call(l_viewPosition, :jm_getX, []) - JR.call(this, :jm_getHalfWidth, [])), JR.int32(JR.call(l_viewPosition, :jm_getY, []) - JR.call(this, :jm_getHalfHeight, [])), JR.int32(JR.call(l_viewPosition, :jm_getZ, []) - JR.call(this, :jm_getHalfDepth, []))])
    end)
  end


  def jm_getMovement(this) do
    _ = this
    JR.get(this, :movement)
  end


  def jm_setMovement(this, p_movement) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :movement, p_movement)
    end)
  end


  def jm_getType(this) do
    _ = this
    WeaponLayer.jm_getStaticType()
  end


  def jm_getStaticType() do
    0
  end


  def jm_getMultiPlayerType(this) do
    _ = this
    JR.get(this, :multiPlayerType)
  end


  def jm_setWeaponPropertiesP(this, p_weaponProperties) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :weaponProperties, p_weaponProperties)
    end)
  end


  def jm_getWeaponPropertiesP(this) do
    _ = this
    JR.get(this, :weaponProperties)
  end


  def jm_implmentsTickableInterface(this) do
    _ = this
    true
  end


  def jm_set(this, p_gl) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :initAnimationInterface), :jm_set, [p_gl])
    end)
  end
end


