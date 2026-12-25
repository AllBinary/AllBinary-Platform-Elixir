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
# package org.allbinary.game.ag.ai

defmodule HorizontaRotationManeuverAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicAI
  def jinterfaces(), do: [ArtificialIntelligenceTransitionInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :circularIndexUtil, nil)
    JR.put(this, :currentSpeedDivisor, 0)
    JR.put(this, :rotationAnimationInterface, nil)
    JR.put(this, :baseVelocityInterface, nil)
    JR.put(this, :velocityInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :circularIndexUtil, CircularIndexUtil.jm_createInstanceAt(10, J.Integer.jstatic_MAX_VALUE()))
        JR.put(this, :currentSpeedDivisor, 5)
        
        
        
    nil
  end


  def jnew(p_ownerLayerInterface, p_gameInput) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_ownerLayerInterface, p_gameInput)
    this
  end

  def jinit(this, p_ownerLayerInterface, p_gameInput) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicAI.jinit(this, p_ownerLayerInterface, p_gameInput)
        HorizontaRotationManeuverAI.jinitfields(this)
        l_rotationAnimationInterfaceCompositeInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        JR.rput(this, :rotationAnimationInterface, JR.call(l_rotationAnimationInterfaceCompositeInterface, :jm_getRotationAnimationInterface, []))
        l_velocityInterfaceCompositeInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        JR.rput(this, :baseVelocityInterface, JR.call(l_velocityInterfaceCompositeInterface, :jm_getVelocityProperties, []))
        JR.rput(this, :velocityInterface, JR.get(this, :baseVelocityInterface))
        l_rotationAnimationInterface = JR.get(this, :rotationAnimationInterface)
        l_angleIncrementInfo = JR.call(JR.call(l_rotationAnimationInterface, :jm_getAngleInfoP, []), :jm_getAngleIncrementInfo, [])
        JR.call(l_rotationAnimationInterfaceCompositeInterface, :jm_setFrame, [JR.call(JR.get(l_angleIncrementInfo, :RIGHT_FRAME), :jm_intValue, [])])
    end)
  end


  def jm_transition(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rotationAnimationInterface = JR.get(this, :rotationAnimationInterface)
        l_angleIncrementInfo = JR.call(JR.call(l_rotationAnimationInterface, :jm_getAngleInfoP, []), :jm_getAngleIncrementInfo, [])
        l_rotationAnimationInterfaceCompositeInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        JR.call(l_rotationAnimationInterfaceCompositeInterface, :jm_setFrame, [JR.call(JR.get(l_angleIncrementInfo, :RIGHT_FRAME), :jm_intValue, [])])
        l_allbinaryLayer = JR.call(this, :jm_getOwnerLayerInterface, [])
        JR.call(l_allbinaryLayer, :jm_setPosition, [JR.call(l_allbinaryLayer, :jm_getXP, []), 1, JR.call(l_allbinaryLayer, :jm_getZP, [])])
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rotationAnimationInterface = (JR.get(this, :rotationAnimationInterface))
        l_angleIncrementInfo = JR.call(JR.call(l_rotationAnimationInterface, :jm_getAngleInfoP, []), :jm_getAngleIncrementInfo, [])
        l_frame = JR.call(JR.get(this, :rotationAnimationInterface), :jm_getFrame, [])
        l_ownerLayerInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        if ((JR.int32(JR.call(l_ownerLayerInterface, :jm_getXP, []) - JR.call(l_ownerLayerInterface, :jm_getWidth, [])) <= 0) && (l_frame == JR.call(JR.get(l_angleIncrementInfo, :LEFT_FRAME), :jm_intValue, []))) do
            JR.call(this, :jm_reverse, [])
            __MODULE__.jm_drop(this)
        end
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        if ((JR.int32(JR.call(l_ownerLayerInterface, :jm_getX2, []) + JR.call(l_ownerLayerInterface, :jm_getWidth, [])) > JR.call(l_displayInfo, :jm_getLastWidth, [])) && (l_frame == JR.call(JR.get(l_angleIncrementInfo, :RIGHT_FRAME), :jm_intValue, []))) do
            JR.call(this, :jm_reverse, [])
            __MODULE__.jm_accelerate(this)
            __MODULE__.jm_drop(this)
        end
        l_index = JR.call(JR.get(this, :circularIndexUtil), :jm_getIndex, [])
        if ((rem(l_index, JR.get(this, :currentSpeedDivisor)) == 0) && (rem(l_index, 2) == 0)) do
            JR.scall(BasicAI, :jm_processKeyAI, [this, MidpCanvas.jstatic_UP()])
            JR.call(JR.get(this, :velocityInterface), :jm_limitMaxXYVelocity, [JR.idiv(JR.call(JR.get(this, :velocityInterface), :jm_getMaxForwardVelocity, []), JR.get(this, :currentSpeedDivisor))])
        end
        JR.call(JR.get(this, :circularIndexUtil), :jm_next, [])
        if (l_frame == JR.call(JR.get(l_angleIncrementInfo, :LEFT_FRAME), :jm_intValue, [])) do
            JR.scall(BasicAI, :jm_processKeyAI, [this, MidpCanvas.jstatic_KEY_NUM0()])
        else
            if (l_frame == JR.call(JR.get(l_angleIncrementInfo, :RIGHT_FRAME), :jm_intValue, [])) do
            JR.scall(BasicAI, :jm_processKeyAI, [this, MidpCanvas.jstatic_KEY_POUND()])
        end
        end
    end)
  end


  def jm_reverse(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_rotationAnimationInterface = JR.get(this, :rotationAnimationInterface)
        l_angleIncrementInfo = JR.call(JR.call(l_rotationAnimationInterface, :jm_getAngleInfoP, []), :jm_getAngleIncrementInfo, [])
        l_frame = JR.call(JR.get(this, :rotationAnimationInterface), :jm_getFrame, [])
        if (l_frame == JR.call(JR.get(l_angleIncrementInfo, :LEFT_FRAME), :jm_intValue, [])) do
            JR.lset(f, :rotationAnimationInterfaceCompositeInterface, JR.call(this, :jm_getOwnerLayerInterface, []))
            JR.call(JR.lget(f, :rotationAnimationInterfaceCompositeInterface), :jm_setFrame, [JR.call(JR.get(l_angleIncrementInfo, :RIGHT_FRAME), :jm_intValue, [])])
            JR.call(JR.get(this, :baseVelocityInterface), :jm_zero, [])
        else
            if (l_frame == JR.call(JR.get(l_angleIncrementInfo, :RIGHT_FRAME), :jm_intValue, [])) do
            JR.lset(f, :rotationAnimationInterfaceCompositeInterface, JR.call(this, :jm_getOwnerLayerInterface, []))
            JR.call(JR.lget(f, :rotationAnimationInterfaceCompositeInterface), :jm_setFrame, [JR.call(JR.get(l_angleIncrementInfo, :LEFT_FRAME), :jm_intValue, [])])
            JR.call(JR.get(this, :baseVelocityInterface), :jm_zero, [])
        end
        end
    end)
  end


  def jm_accelerate(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :currentSpeedDivisor) > 1) do
            JR.postinc(this, :currentSpeedDivisor, -1, :int32)
        end
    end)
  end


  def jm_drop(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        l_ownerLayerInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        JR.lset(f, :y, JR.call(l_ownerLayerInterface, :jm_getYP, []))
        if (JR.int32(JR.call(l_ownerLayerInterface, :jm_getY2, []) + JR.call(l_ownerLayerInterface, :jm_getHeight, [])) > JR.call(l_displayInfo, :jm_getLastHeight, [])) do
            JR.lset(f, :y, 0)
        else
            JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.int32(JR.call(l_ownerLayerInterface, :jm_getHeight, []) + 1)))
        end
        JR.call(l_ownerLayerInterface, :jm_setPosition, [JR.call(l_ownerLayerInterface, :jm_getXP, []), JR.lget(f, :y), JR.call(l_ownerLayerInterface, :jm_getZP, [])])
    end)
  end


  def jm_getId(this) do
    _ = this
    ArtificialIntelligence.jstatic_AI_ID()
  end
end


