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
# package org.allbinary.game.input.mapping

defmodule GameInputMapping do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setGameKey), do: GameKey
  def jparam_type(:jm_setName), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :gameKey, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :gameKey, GameKey.jstatic_NULL_GAME_KEY())
    nil
  end


  def jnew(p_name, p_gameKey) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_gameKey)
    this
  end

  def jinit(this, p_name, p_gameKey) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        __MODULE__.jm_setName(this, p_name)
        __MODULE__.jm_setGameKey(this, p_gameKey)
    end)
  end


  def jm_setGameKey(this, p_gameKey) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :gameKey, p_gameKey)
    end)
  end


  def jm_getGameKey(this) do
    _ = this
    JR.get(this, :gameKey)
  end


  def jm_setName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :name, p_name)
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end
end


