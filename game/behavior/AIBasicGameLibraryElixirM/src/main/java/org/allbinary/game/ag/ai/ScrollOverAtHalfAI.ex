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

defmodule ScrollOverAtHalfAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicAI
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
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
        ScrollOverAtHalfAI.jinitfields(this)
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_ownerLayerInterface = JR.call(this, :jm_getOwnerLayerInterface, [])
        l_x = JR.call(l_ownerLayerInterface, :jm_getXP, [])
        l_y = JR.call(l_ownerLayerInterface, :jm_getYP, [])
        l_halfWidth = JR.call(l_ownerLayerInterface, :jm_getHalfWidth, [])
        l_halfHeight = JR.call(l_ownerLayerInterface, :jm_getHalfHeight, [])
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        if (l_x > JR.int32(JR.call(l_displayInfo, :jm_getLastWidth, []) - l_halfWidth)) do
            JR.call(l_ownerLayerInterface, :jm_setPosition, [JR.int32(l_halfWidth + 1), l_y, JR.call(l_ownerLayerInterface, :jm_getZP, [])])
        end
        if (l_y > JR.int32(JR.call(l_displayInfo, :jm_getLastHeight, []) - l_halfHeight)) do
            JR.call(l_ownerLayerInterface, :jm_setPosition, [l_x, JR.int32(l_halfHeight + 1), JR.call(l_ownerLayerInterface, :jm_getZP, [])])
        end
        if (l_x < JR.int32(-l_halfWidth)) do
            JR.call(l_ownerLayerInterface, :jm_setPosition, [JR.int32(JR.call(l_displayInfo, :jm_getLastWidth, []) - l_halfWidth), l_y, JR.call(l_ownerLayerInterface, :jm_getZP, [])])
        end
        if (l_y < JR.int32(-l_halfHeight)) do
            JR.call(l_ownerLayerInterface, :jm_setPosition, [l_x, JR.int32(JR.call(l_displayInfo, :jm_getLastHeight, []) - l_halfHeight), JR.call(l_ownerLayerInterface, :jm_getZP, [])])
        end
    end)
  end
end


