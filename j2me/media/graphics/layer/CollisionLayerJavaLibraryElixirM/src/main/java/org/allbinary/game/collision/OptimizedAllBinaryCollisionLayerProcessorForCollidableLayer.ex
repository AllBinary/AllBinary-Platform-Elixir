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
# package org.allbinary.game.collision

defmodule OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: LayerProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isProcessorLayer), do: AllBinaryLayer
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        LayerProcessor.jinit(this, OptimizedAllBinaryCollisionLayerManager.jnew())
        OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jinitfields(this)
    end)
  end


  def jm_processAt(this, p_allBinaryLayerManager, p_layerInterface, p_startIndex) when is_integer(p_startIndex) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_collidableInterfaceCompositeInterface = p_layerInterface
        l_collidableBase = JR.call(l_collidableInterfaceCompositeInterface, :jm_getCollidableInferface, [])
        if JR.call(l_collidableBase, :jm_isCollidable, [l_collidableInterfaceCompositeInterface]) do
            l_layerManager = JR.call(this, :jm_getLayerManager, [])
            l_size = JR.call(l_layerManager, :jm_getSize, [])
            JR.lset(f, :collidableInterfaceCompositeInterface2, nil)
            JR.lset(f, :collidableBase2, nil)
            (jloop_n70673 = fn jloop_n70673, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :collidableInterfaceCompositeInterface2, JR.call(l_layerManager, :jm_getLayerAt, [l_index]))
                JR.lset(f, :collidableBase2, JR.call(JR.lget(f, :collidableInterfaceCompositeInterface2), :jm_getCollidableInferface, []))
                if (JR.call(JR.lget(f, :collidableBase2), :jm_isCollidable, [l_collidableInterfaceCompositeInterface]) && JR.call(l_collidableBase, :jm_isCollision, [l_collidableInterfaceCompositeInterface, JR.lget(f, :collidableInterfaceCompositeInterface2)])) do
                    JR.call(l_collidableBase, :jm_collide, [l_collidableInterfaceCompositeInterface, JR.lget(f, :collidableInterfaceCompositeInterface2)])
                    JR.call(JR.lget(f, :collidableBase2), :jm_collide, [JR.lget(f, :collidableInterfaceCompositeInterface2), l_collidableInterfaceCompositeInterface])
                end
                jloop_n70673.(jloop_n70673, JR.int32(l_index + 1))
              end
            end
            jloop_n70673.(jloop_n70673, JR.int32(p_startIndex + 1)))
        end
    end)
  end

  def jm_processAt(this, a1, a2, a3), do: JR.scall(LayerProcessor, :jm_processAt, [this, a1, a2, a3])


  def jm_isProcessorLayer(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_layerInterface, :jm_implmentsCollidableInterface, []) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end
end


