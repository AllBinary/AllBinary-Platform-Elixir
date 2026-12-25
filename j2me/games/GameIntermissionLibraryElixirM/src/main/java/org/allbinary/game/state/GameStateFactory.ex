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
# package org.allbinary.game.state

defmodule GameStateFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_createGameState), do: String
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
    JR.put(this, :index, 0)
    JR.put(this, :NO_GAME_STATE, nil)
    JR.put(this, :PLAYING_GAME_STATE, nil)
    JR.put(this, :SHOW_END_RESULT_GAME_STATE, nil)
    JR.put(this, :SHOW_HIGH_SCORE_GAME_STATE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :index, 0)
        JR.rput(this, :NO_GAME_STATE, JR.call(this, :jm_createGameState, ["NO_GAME_STATE"]))
        JR.rput(this, :PLAYING_GAME_STATE, JR.call(this, :jm_createGameState, ["PLAYING_GAME_STATE"]))
        JR.rput(this, :SHOW_END_RESULT_GAME_STATE, JR.call(this, :jm_createGameState, ["SHOW_END_RESULT_GAME_STATE"]))
        JR.rput(this, :SHOW_HIGH_SCORE_GAME_STATE, JR.call(this, :jm_createGameState, ["SHOW_HIGH_SCORE_GAME_STATE"]))
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (GameStateFactory.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GameStateFactory.jstatic_set_instance(GameStateFactory.jnew())
        end
        throw({:jreturn, GameStateFactory.jstatic_instance()})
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
        nil
    end)
  end


  def jm_createGameState(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    GameState.jnew(p_name, JR.postinc(this, :index, 1, :int32))
  end
end


