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

defmodule MultiplayerBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_MULTIPLAYER_BEHAVIOR(), do: JR.static_get(__MODULE__, :NULL_MULTIPLAYER_BEHAVIOR, fn -> nil end)
  def jstatic_set_NULL_MULTIPLAYER_BEHAVIOR(value), do: JR.static_put(__MODULE__, :NULL_MULTIPLAYER_BEHAVIOR, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_MULTIPLAYER_BEHAVIOR, fn -> jstatic_set_NULL_MULTIPLAYER_BEHAVIOR(MultiplayerBehavior.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))) end)
    end)
    nil
  end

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


  def jnew(p_username) when (is_binary(p_username) or is_nil(p_username)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_username)
    this
  end

  def jinit(this, p_username) when (is_binary(p_username) or is_nil(p_username)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_startTick(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_endTick(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getApproximateElapsed(this) do
    _ = this
    0
  end
end


