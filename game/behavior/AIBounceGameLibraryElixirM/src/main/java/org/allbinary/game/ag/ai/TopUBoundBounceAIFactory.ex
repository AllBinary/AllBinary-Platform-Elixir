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

defmodule TopUBoundBounceAIFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ArtificialIntelligenceInterfaceFactoryInterface]
  def jstatic_method?(_, _), do: false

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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance(this, p_hashtable, p_ownerLayerInterface, p_gameInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_velocityInterfaceCompositeInterface = p_ownerLayerInterface
        l_velocityInterface = JR.call(l_velocityInterfaceCompositeInterface, :jm_getVelocityProperties, [])
        l_maxDistancePerTick = (Bitwise.bsr(JR.call(l_velocityInterface, :jm_getMaxForwardVelocity, []), Bitwise.band(JR.call(JR.call(l_velocityInterface, :jm_getVelocityXBasicDecimalP, []), :jm_getScaledFactor, []), 31)))
        l_halfWidth = JR.int32(JR.int32(JR.int32(JR.call(p_ownerLayerInterface, :jm_getWidth, []) * 2) + l_maxDistancePerTick) + 1)
        l_halfHeight = JR.int32(JR.int32(JR.int32(JR.call(p_ownerLayerInterface, :jm_getHeight, []) * 2) + l_maxDistancePerTick) + 1)
        l_point = JR.call(PointFactory.jm_getInstance(), :jm_createXY, [l_halfWidth, JR.int32(l_halfHeight + 60)])
        l_displayInfo = DisplayInfoSingleton.jm_getInstance()
        l_rectangle = GameRectangle.jnew(l_point, (JR.int32(JR.int32(JR.call(l_displayInfo, :jm_getLastWidth, []) - l_halfWidth) - JR.call(l_point, :jm_getX, []))), (JR.int32(JR.int32(JR.call(l_displayInfo, :jm_getLastHeight, []) - l_halfHeight) - JR.call(l_point, :jm_getY, []))))
        throw({:jreturn, BoundBounceAI.jnew(p_ownerLayerInterface, p_gameInput, TopULayerBounds.jnew(l_rectangle), ReverseVelocityBoundsVisitor.jnew(p_ownerLayerInterface))})
    end)
  end
end


