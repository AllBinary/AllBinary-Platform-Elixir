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
# package org.allbinary.game.ag.ai.tactical

defmodule LurchAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicAI
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :currentRelativeAngle, 0)
    JR.put(this, :currentSpeed, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :currentRelativeAngle, 0)
        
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
        LurchAI.jinitfields(this)
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.get(this, :currentSpeed) == -1) do
            JR.put(this, :currentSpeed, 5)
        else
            JR.put(this, :currentSpeed, -1)
        end
        l_ownerLayerInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        JR.lset(f, :x, JR.call(l_ownerLayerInterface, :jm_getXP, []))
        if (JR.int32(JR.call(l_ownerLayerInterface, :jm_getXP, []) - JR.get(this, :currentSpeed)) <= 0) do
            JR.call(this, :jm_reverse, [])
            __MODULE__.jm_drop(this)
        end
        if (JR.int32(JR.call(l_ownerLayerInterface, :jm_getX2, []) + JR.get(this, :currentSpeed)) > JR.call(DisplayInfoSingleton.jm_getInstance(), :jm_getLastWidth, [])) do
            JR.call(this, :jm_reverse, [])
            __MODULE__.jm_accelerate(this)
            __MODULE__.jm_drop(this)
        end
        if (JR.get(this, :currentRelativeAngle) == 0) do
            JR.lset(f, :x, JR.int32(JR.lget(f, :x) + JR.get(this, :currentSpeed)))
        else
            if (JR.get(this, :currentRelativeAngle) == 180) do
            JR.lset(f, :x, JR.int32(JR.lget(f, :x) - JR.get(this, :currentSpeed)))
        end
        end
        JR.call(l_ownerLayerInterface, :jm_setPosition, [JR.lget(f, :x), JR.call(l_ownerLayerInterface, :jm_getYP, []), JR.call(l_ownerLayerInterface, :jm_getZP, [])])
        if (JR.get(this, :currentRelativeAngle) == 0) do
            JR.scall(BasicAI, :jm_processKeyAI, [this, MidpCanvas.jstatic_KEY_NUM0()])
        else
            if (JR.get(this, :currentRelativeAngle) == 180) do
            JR.scall(BasicAI, :jm_processKeyAI, [this, MidpCanvas.jstatic_KEY_POUND()])
        end
        end
    end)
  end


  def jm_reverse(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :currentRelativeAngle) == 180) do
            JR.put(this, :currentRelativeAngle, 0)
        else
            if (JR.get(this, :currentRelativeAngle) == 0) do
            JR.put(this, :currentRelativeAngle, 180)
        end
        end
    end)
  end


  def jm_accelerate(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :currentSpeed) < 20) do
            JR.postinc(this, :currentSpeed, 1, :int32)
        end
    end)
  end


  def jm_drop(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_ownerLayerInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        JR.lset(f, :y, JR.call(l_ownerLayerInterface, :jm_getYP, []))
        if (JR.int32(JR.call(l_ownerLayerInterface, :jm_getY2, []) + JR.call(l_ownerLayerInterface, :jm_getHeight, [])) > JR.call(DisplayInfoSingleton.jm_getInstance(), :jm_getLastHeight, [])) do
            JR.lset(f, :y, 0)
        else
            JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.int32(JR.call(l_ownerLayerInterface, :jm_getHeight, []) + 1)))
        end
        JR.call(l_ownerLayerInterface, :jm_setPosition, [JR.call(l_ownerLayerInterface, :jm_getXP, []), JR.lget(f, :y), JR.call(l_ownerLayerInterface, :jm_getZP, [])])
    end)
  end
end


