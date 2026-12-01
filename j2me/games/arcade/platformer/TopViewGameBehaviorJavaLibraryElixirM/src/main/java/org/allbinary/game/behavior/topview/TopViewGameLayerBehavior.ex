# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.behavior.topview

defmodule TopViewGameLayerBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: GameLayerBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_land), do: VelocityProperties
  def jparam_type(:jm_inputFrames), do: VelocityProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :maxGravityActionIndex, 0)
    JR.put(this, :isJumpAction, false)
    JR.put(this, :isJumpOver, false)
    JR.put(this, :isFallingWithoutJumpAttempt, false)
    JR.put(this, :gravityActionIndex, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.put(this, :isJumpAction, true)
        JR.put(this, :isJumpOver, false)
        JR.put(this, :isFallingWithoutJumpAttempt, false)
        JR.put(this, :gravityActionIndex, 0)
    nil
  end


  def jnew(p_maxGravityActionIndex) when is_integer(p_maxGravityActionIndex) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_maxGravityActionIndex)
    this
  end

  def jinit(this, p_maxGravityActionIndex) when is_integer(p_maxGravityActionIndex) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :maxGravityActionIndex, p_maxGravityActionIndex)
      GameLayerBehavior.jinit(this)
      jinitfields(this)
        JR.put(this, :maxGravityActionIndex, JR.lget(f, :maxGravityActionIndex))
    end)
  end


  def jm_gravity(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.get(this, :gravityActionIndex) == 0) do
            JR.postinc(this, :gravityActionIndex, 1)
            JR.put(this, :isFallingWithoutJumpAttempt, true)
        end
    end)
  end


  def jm_land(this, p_velocityProperties) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :velocityProperties, p_velocityProperties)
        JR.call(JR.call(JR.lget(f, :velocityProperties), :jm_getVelocityYBasicDecimalP, []), :jm_setint, [0])
        JR.call(this, :jm_landReset, [])
    end)
  end


  def jm_landReset(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :gravityActionIndex, 0)
        JR.put(this, :isFallingWithoutJumpAttempt, false)
        JR.put(this, :isJumpAction, true)
        JR.put(this, :isJumpOver, false)
    end)
  end


  def jm_up(this, p_velocityProperties, p_acceleration, p_jumpBehavior, p_accelerationMultiplier) when is_integer(p_accelerationMultiplier) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :velocityProperties, p_velocityProperties)
      JR.lset(f, :acceleration, p_acceleration)
      JR.lset(f, :jumpBehavior, p_jumpBehavior)
      JR.lset(f, :accelerationMultiplier, p_accelerationMultiplier)
        if !JR.get(this, :isJumpOver) do
            if (JR.get(this, :gravityActionIndex) < JR.get(this, :maxGravityActionIndex)) do
                JR.lset(f, :acceleration2, (-JR.call(JR.lget(f, :acceleration), :jm_getForward, []) * JR.lget(f, :accelerationMultiplier)))
                JR.call(JR.call(JR.lget(f, :velocityProperties), :jm_getVelocityYBasicDecimalP, []), :jm_addint, [JR.lget(f, :acceleration2)])
                JR.call(JR.lget(f, :velocityProperties), :jm_limitXYToForwardAndReverseMaxVelocity, [])
                JR.postinc(this, :gravityActionIndex, 1)
            else
                nil
            end
        else
            nil
        end
        if JR.get(this, :isJumpAction) do
            JR.call(JR.lget(f, :jumpBehavior), :jm_process, [])
            JR.put(this, :isJumpAction, false)
        end
    end)
  end

  def jm_up(this, a1, a2, a3, a4), do: JR.scall(GameLayerBehavior, :jm_up, [this, a1, a2, a3, a4])


  def jm_inputFrames(this, p_velocityProperties) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :velocityProperties, p_velocityProperties)
        if ((JR.get(this, :gravityActionIndex) > 0) && (JR.call(JR.call(JR.lget(f, :velocityProperties), :jm_getVelocityYBasicDecimalP, []), :jm_getUnscaled, []) > 0)) do
            JR.put(this, :isJumpOver, true)
        end
    end)
  end
end


