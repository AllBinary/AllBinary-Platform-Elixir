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

defmodule LurchRotationAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: LurchAI
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :rotationAnimationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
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
        LurchAI.jinit(this, p_ownerLayerInterface, p_gameInput)
        LurchRotationAI.jinitfields(this)
        l_rotationAnimationInterfaceCompositeInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        JR.rput(this, :rotationAnimationInterface, JR.call(l_rotationAnimationInterfaceCompositeInterface, :jm_getRotationAnimationInterface, []))
        __MODULE__.jm_update(this)
    end)
  end


  def jm_reverse(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(LurchAI, :jm_reverse, [this])
        __MODULE__.jm_update(this)
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.get(this, :currentRelativeAngle) == 0) do
            JR.lset(f, :rotationAnimationInterface, JR.get(this, :rotationAnimationInterface))
            JR.lset(f, :angleIncrementInfo, JR.call(JR.call(JR.lget(f, :rotationAnimationInterface), :jm_getAngleInfoP, []), :jm_getAngleIncrementInfo, []))
            JR.lset(f, :rotationAnimationInterfaceCompositeInterface, JR.call(this, :jm_getOwnerLayerInterface, []))
            JR.call(JR.lget(f, :rotationAnimationInterfaceCompositeInterface), :jm_setFrame, [JR.call(JR.get(JR.lget(f, :angleIncrementInfo), :RIGHT_FRAME), :jm_intValue, [])])
        else
            if (JR.get(this, :currentRelativeAngle) == 180) do
            JR.lset(f, :rotationAnimationInterface, JR.get(this, :rotationAnimationInterface))
            JR.lset(f, :angleIncrementInfo, JR.call(JR.call(JR.lget(f, :rotationAnimationInterface), :jm_getAngleInfoP, []), :jm_getAngleIncrementInfo, []))
            JR.lset(f, :rotationAnimationInterfaceCompositeInterface, JR.call(this, :jm_getOwnerLayerInterface, []))
            JR.call(JR.lget(f, :rotationAnimationInterfaceCompositeInterface), :jm_setFrame, [JR.call(JR.get(JR.lget(f, :angleIncrementInfo), :LEFT_FRAME), :jm_intValue, [])])
        end
        end
    end)
  end
end


