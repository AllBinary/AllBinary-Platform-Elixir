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

  def jrc(), do: 1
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
        AdvancedRTSGameLayer.jinit(this, p_remoteInfo, p_parentLayer, AdvancedRTSProperties.jm_createProperties(), p_groupInterface, p_rootName, p_name, Health.jnew(1000), NullRTSFormInputFactory.jm_getInstance(), p_animationInterfaceFactoryInterface, p_animationInterfaceFactoryInterface, p_animationInterfaceFactoryInterface, p_animationInterfaceFactoryInterface, p_animationInterfaceFactoryInterface, p_proceduralAnimationInterfaceFactoryInterface, p_rectangle, p_x, p_y, TileLayerPositionIntoViewPosition.jnew())
        WaypointLayer.jinitfields(this)
        JR.call(this, :jm_setCollidableInferface, [CollidableWaypointBehavior.jnew(true)])
        JR.call(JR.call(this, :jm_getWaypointBehavior, []), :jm_setWaypoint, [Waypoint.jnew(this, AttackSound.jm_getInstance())])
        JR.call(this, :jm_setAnimationInterface, [JR.get(this, :indexedButShouldBeRotationAnimationInterface)])
    end)
  end


  def jm_construct(this, p_rtsPlayerLayerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :percentCompleteP, 100)
        JR.call(this, :jm_initVisibility, [p_rtsPlayerLayerInterface])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(this, :jm_isVisible, []) do
            JR.scall(AdvancedRTSGameLayer, :jm_paint, [this, p_graphics])
        end
    end)
  end


  def jm_processTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :indexedButShouldBeRotationAnimationInterface), :jm_nextFrame, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "processTick", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_damage(this, p_damage, p_damageType) when is_integer(p_damage) and is_integer(p_damageType) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_damage(this, a1, a2), do: JR.scall(AdvancedRTSGameLayer, :jm_damage, [this, a1, a2])


  def jm_getDamage(this, p_damageType) when is_integer(p_damageType) do
    _ = this
    0
  end

  def jm_getDamage(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_getDamage, [this, a1])


  def jm_setDestroyed(this, p_destroyed) when is_boolean(p_destroyed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AdvancedRTSGameLayer, :jm_setDestroyed, [this, p_destroyed])
        if JR.call(this, :jm_isDestroyed, []) do
            JR.call(WaypointCellPositionHistory.jm_getInstance(), :jm_removeLayer, [this])
        end
    end)
  end

  def jm_setDestroyed(this, a1), do: JR.scall(AdvancedRTSGameLayer, :jm_setDestroyed, [this, a1])


  def jm_getType(this) do
    _ = this
    WaypointLayer.jm_getStaticType()
  end


  def jm_getStaticType() do
    4
  end


  def jm_isSelfUpgradeable(this) do
    _ = this
    false
  end
end


