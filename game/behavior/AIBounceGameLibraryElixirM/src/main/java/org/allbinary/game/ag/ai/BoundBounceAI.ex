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

defmodule BoundBounceAI do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicAI
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_processAI), do: AllBinaryLayerManager
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :currentRelativeAngle, 0)
    JR.put(this, :layerBounds, nil)
    JR.put(this, :boundsVisitorInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :currentRelativeAngle, 0)
        
        
    nil
  end


  def jnew(p_ownerLayerInterface, p_gameInput, p_layerBounds, p_boundsVisitorInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_ownerLayerInterface, p_gameInput, p_layerBounds, p_boundsVisitorInterface)
    this
  end

  def jinit(this, p_ownerLayerInterface, p_gameInput, p_layerBounds, p_boundsVisitorInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicAI.jinit(this, p_ownerLayerInterface, p_gameInput)
        BoundBounceAI.jinitfields(this)
        JR.rput(this, :layerBounds, p_layerBounds)
        JR.rput(this, :boundsVisitorInterface, p_boundsVisitorInterface)
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rectange = JR.call(JR.get(this, :layerBounds), :jm_getRectangleP, [])
        JR.call(p_graphics, :jm_drawRect, [JR.call(JR.call(l_rectange, :jm_getPoint, []), :jm_getX, []), JR.call(JR.call(l_rectange, :jm_getPoint, []), :jm_getY, []), JR.call(l_rectange, :jm_getWidth, []), JR.call(l_rectange, :jm_getHeight, [])])
    end)
  end


  def jm_processAI(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :layerBounds), :jm_visit, [JR.get(this, :boundsVisitorInterface)])
    end)
  end
end


