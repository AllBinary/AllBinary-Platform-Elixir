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
# package org.allbinary.game.layer.pickup

defmodule RaceTrackPickupLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: PickupLayer
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTiledLayer), do: AllBinaryTiledLayer
  def jparam_type(_), do: nil

def jstatic_NAME(), do: JR.static_get(__MODULE__, :NAME, fn -> "RaceTrackPickupLayer" end)
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :viewPositionEventHandler, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :viewPositionEventHandler, ViewPositionEventHandler.jm_getInstance())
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
        PickupLayer.jinit(this, RaceTrackPickupLayer.jstatic_NAME(), RemoteInfo.jstatic_REMOTE_INFO(), 0, CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY(), JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]), Rectangle.jnew(JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO), 0, 0), TileLayerPositionIntoViewPosition.jnew())
        RaceTrackPickupLayer.jinitfields(this)
    end)
  end


  def jm_setTiledLayer(this, p_tiledLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :tiledLayer, p_tiledLayer)
        JR.lset(f, :viewPosition, JR.call(this, :jm_getViewPosition, []))
        JR.call(JR.lget(f, :viewPosition), :jm_setTiledLayer, [JR.lget(f, :tiledLayer)])
        JR.call(JR.get(this, :viewPositionEventHandler), :jm_addListener, [this])
    end)
  end


  def jm_setDestroyed(this, p_destroyed) when is_boolean(p_destroyed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :destroyed, p_destroyed)
        JR.scall(PickupLayer, :jm_setDestroyed, [this, JR.lget(f, :destroyed)])
        if JR.call(this, :jm_isDestroyed, []) do
            JR.call(JR.get(this, :viewPositionEventHandler), :jm_removeListener, [this])
        end
    end)
  end

  def jm_setDestroyed(this, a1), do: JR.scall(PickupLayer, :jm_setDestroyed, [this, a1])
end


