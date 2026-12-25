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
# package org.allbinary.game.score.remote

defmodule RemoteHighScoresData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(RemoteHighScoresData.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :HIGH_SCORES, nil)
    JR.put(this, :CUSTOMER_USER_NAME, nil)
    JR.put(this, :DISPLAY_NAME, nil)
    JR.put(this, :SCORE, nil)
    JR.put(this, :GAME_INFO, nil)
    JR.put(this, :GAME_CONFIGURATION, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :HIGH_SCORES, "HIGH_SCORES")
        JR.rput(this, :CUSTOMER_USER_NAME, "CUSTOMER_USER_NAME")
        JR.rput(this, :DISPLAY_NAME, "DISPLAY_NAME")
        JR.rput(this, :SCORE, "SCORE")
        JR.rput(this, :GAME_INFO, "GAME_INFO")
        JR.rput(this, :GAME_CONFIGURATION, "GAME_CONFIGURATION")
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    RemoteHighScoresData.jstatic_SINGLETON()
  end
end


