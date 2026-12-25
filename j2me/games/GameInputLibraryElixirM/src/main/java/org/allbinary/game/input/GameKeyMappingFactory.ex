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
# package org.allbinary.game.input

defmodule GameKeyMappingFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setGameKey), do: GameKey
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :intKeyToGameKey, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :intKeyToGameKey, JR.anew(JR.get(InputFactory.jm_getInstance(), :MAX), nil))
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (GameKeyMappingFactory.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GameKeyMappingFactory.jstatic_set_instance(GameKeyMappingFactory.jnew())
        end
        throw({:jreturn, GameKeyMappingFactory.jstatic_instance()})
    end)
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
      JObject.jinit(this)
      jinitfields(this)
        l_gameKeyFactory = GameKeyFactory.jm_getInstance()
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :NONE))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :UP))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :DOWN))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :LEFT))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :RIGHT))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :KEY_POUND))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :KEY_STAR))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :KEY_NUM0))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :KEY_NUM1))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :KEY_NUM2))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :KEY_NUM3))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :KEY_NUM4))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :KEY_NUM5))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :KEY_NUM6))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :KEY_NUM7))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :KEY_NUM8))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :KEY_NUM9))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :GAME_A))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :GAME_B))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :GAME_C))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :GAME_D))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :FIRE))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :LEVEL_DOWN))
        __MODULE__.jm_setGameKey(this, JR.get(l_gameKeyFactory, :LEVEL_UP))
    end)
  end


  def jm_getGameKey(this, p_key) when is_integer(p_key) do
    _ = this
    JR.aget(JR.get(this, :intKeyToGameKey), p_key)
  end


  def jm_setGameKey(this, p_gameKey) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.aset(JR.get(this, :intKeyToGameKey), JR.call(p_gameKey, :jm_getId, []), p_gameKey)
    end)
  end
end


