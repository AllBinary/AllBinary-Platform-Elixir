# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.waypoint

defmodule WaypointLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: AdvancedRTSGameLayer
  def jstatic_method?(:jm_getStaticType, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_construct), do: RTSPlayerLayerInterface
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_processTick), do: AllBinaryLayerManager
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


  def jnew(p_remoteInfo, p_parentLayer, p_groupInterface, p_rootName, p_name, p_animationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y) when (is_binary(p_rootName) or is_nil(p_rootName)) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_x) and is_integer(p_y) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_remoteInfo, p_parentLayer, p_groupInterface, p_rootName, p_name, p_animationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y)
    this
  end

  def jinit(this, p_remoteInfo, p_parentLayer, p_groupInterface, p_rootName, p_name, p_animationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y) when (is_binary(p_rootName) or is_nil(p_rootName)) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :remoteInfo, p_remoteInfo)
      JR.lset(f, :parentLayer, p_parentLayer)
      JR.lset(f, :groupInterface, p_groupInterface)
      JR.lset(f, :rootName, p_rootName)
      JR.lset(f, :name, p_name)
      JR.lset(f, :animationInterfaceFactoryInterface, p_animationInterfaceFactoryInterface)
      JR.lset(f, :proceduralAnimationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface)
      JR.lset(f, :rectangle, p_rectangle)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        AdvancedRTSGameLayer.jinit(this, JR.lget(f, :remoteInfo), JR.lget(f, :parentLayer), AdvancedRTSProperties.jm_createProperties(), JR.lget(f, :groupInterface), JR.lget(f, :rootName), JR.lget(f, :name), Health.jnew(1000), NullRTSFormInputFactory.jm_getInstance(), JR.lget(f, :animationInterfaceFactoryInterface), JR.lget(f, :animationInterfaceFactoryInterface), JR.lget(f, :animationInterfaceFactoryInterface), JR.lget(f, :animationInterfaceFactoryInterface), JR.lget(f, :animationInterfaceFactoryInterface), JR.lget(f, :proceduralAnimationInterfaceFactoryInterface), JR.lget(f, :rectangle), JR.lget(f, :x), JR.lget(f, :y), TileLayerPositionIntoViewPosition.jnew())
        WaypointLayer.jinitfields(this)
        JR.call(this, :jm_setCollidableInferface, [CollidableWaypointBehavior.jnew(true)])
        JR.call(JR.call(this, :jm_getWaypointBehavior, []), :jm_setWaypoint, [Waypoint.jnew(this, AttackSound.jm_getInstance())])
        JR.call(this, :jm_setAnimationInterface, [JR.get(this, :indexedButShouldBeRotationAnimationInterface)])
    end)
  end


  def jm_construct(this, p_rtsPlayerLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerLayerInterface, p_rtsPlayerLayerInterface)
        JR.put(this, :percentCompleteP, 100)
        JR.call(this, :jm_initVisibility, [JR.lget(f, :rtsPlayerLayerInterface)])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        if JR.call(this, :jm_isVisible, []) do
            JR.scall(AdvancedRTSGameLayer, :jm_paint, [this, JR.lget(f, :graphics)])
        end
    end)
  end


  def jm_processTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryLayerManager, p_allBinaryLayerManager)
        try do
            JR.call(JR.get(this, :indexedButShouldBeRotationAnimationInterface), :jm_nextFrame, [])
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "processTick", JR.lget(f, :e)])
        end
    end)
  end


  def jm_damage(this, p_damage, p_damageType) when is_integer(p_damage) and is_integer(p_damageType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :damage, p_damage)
      JR.lset(f, :damageType, p_damageType)
        nil
    end)
  end

  def jm_damage(this, a1, a2), do: JR.scall(AdvancedRTSGameLayer, :jm_damage, [this, a1, a2])


  def jm_getDamage(this, p_damageType) when is_integer(p_damageType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :damageType, p_damageType)
        throw({:jreturn, 0})
    end)
  end

  def jm_getDamage(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_getDamage, [this, a1])


  def jm_setDestroyed(this, p_destroyed) when is_boolean(p_destroyed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :destroyed, p_destroyed)
        JR.scall(AdvancedRTSGameLayer, :jm_setDestroyed, [this, JR.lget(f, :destroyed)])
        if JR.call(this, :jm_isDestroyed, []) do
            JR.call(WaypointCellPositionHistory.jm_getInstance(), :jm_removeLayer, [this])
        end
    end)
  end

  def jm_setDestroyed(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_setDestroyed, [this, a1])


  def jm_getType(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, WaypointLayer.jm_getStaticType()})
    end)
  end


  def jm_getStaticType() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, 4})
    end)
  end


  def jm_isSelfUpgradeable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, false})
    end)
  end
end


