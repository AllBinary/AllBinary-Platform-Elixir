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

defmodule UpDownVectorAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicAI
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :velocityInterface, nil)
    JR.put(this, :index, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.put(this, :index, 0)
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
        UpDownVectorAI.jinitfields(this)
        l_velocityInterfaceCompositeInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        JR.rput(this, :velocityInterface, JR.call(l_velocityInterfaceCompositeInterface, :jm_getVelocityProperties, []))
        JR.call(JR.call(JR.get(this, :velocityInterface), :jm_getVelocityYBasicDecimalP, []), :jm_setint, [0])
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_y = JR.int32(JR.call(JR.call(this, :jm_getOwnerLayerInterface, []), :jm_getHeight, []) * 270)
        if (JR.get(this, :index) < 5) do
            JR.lset(f, :basicDecimal, JR.call(JR.get(this, :velocityInterface), :jm_getVelocityYBasicDecimalP, []))
            JR.call(JR.lget(f, :basicDecimal), :jm_setint, [0])
            JR.call(JR.lget(f, :basicDecimal), :jm_addint, [l_y])
            JR.postinc(this, :index, 1, :int32)
        else
            if (JR.get(this, :index) < 10) do
            JR.lset(f, :basicDecimal, JR.call(JR.get(this, :velocityInterface), :jm_getVelocityYBasicDecimalP, []))
            JR.call(JR.lget(f, :basicDecimal), :jm_setint, [0])
            JR.call(JR.lget(f, :basicDecimal), :jm_subtractint, [l_y])
            JR.postinc(this, :index, 1, :int32)
        else
            JR.put(this, :index, 0)
            JR.call(this, :jm_processAI, [p_allBinaryLayerManager])
        end
        end
    end)
  end
end


