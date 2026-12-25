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
# package org.allbinary.game.multiplayer.layer

defmodule MultiPlayerGameLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CollidableDestroyableDamageableLayer
  def jinterfaces(), do: [MultiPlayerGameLayerInterface]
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


  def jnew(p_remoteInfo, p_groupInterface, p_name, p_layerInfo, p_viewPosition) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_remoteInfo, p_groupInterface, p_name, p_layerInfo, p_viewPosition)
    this
  end

  def jinit(this, p_remoteInfo, p_groupInterface, p_name, p_layerInfo, p_viewPosition) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CollidableDestroyableDamageableLayer.jinit(this, p_groupInterface, p_name, p_layerInfo, p_viewPosition)
        MultiPlayerGameLayer.jinitfields(this)
    end)
  end


  def jm_getMultiplayerBehavior(this) do
    _ = this
    MultiplayerBehavior.jstatic_NULL_MULTIPLAYER_BEHAVIOR()
  end


  def jm_setPingInfo(this, p_show) when is_boolean(p_show) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setPingInfo(this, a1), do: JR.scall(CollidableDestroyableDamageableLayer, :jm_setPingInfo, [this, a1])


  def jm_setFiring(this, p_firing) when is_integer(p_firing) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_setFiring(this, a1), do: JR.scall(CollidableDestroyableDamageableLayer, :jm_setFiring, [this, a1])


  def jm_getFiring(this) do
    _ = this
    0
  end
end


