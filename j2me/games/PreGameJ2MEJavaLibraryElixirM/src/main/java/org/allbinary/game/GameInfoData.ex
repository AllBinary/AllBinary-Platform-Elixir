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
# package org.allbinary.game

defmodule GameInfoData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GameInfoData.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :GAME_TYPE, nil)
    JR.put(this, :GAME_MODE, nil)
    JR.put(this, :PLAYER_TYPE, nil)
    JR.put(this, :HIGHEST_LEVEL, nil)
    JR.put(this, :CURRENT_LEVEL, nil)
    JR.put(this, :SOFTWARE_INFORMATION, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :GAME_TYPE, "GAME_TYPE")
        JR.rput(this, :GAME_MODE, "GAME_MODE")
        JR.rput(this, :PLAYER_TYPE, "PLAYER_TYPE")
        JR.rput(this, :HIGHEST_LEVEL, "HIGHEST_LEVEL")
        JR.rput(this, :CURRENT_LEVEL, "CURRENT_LEVEL")
        JR.rput(this, :SOFTWARE_INFORMATION, "SOFTWARE_INFORMATION")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GameInfoData.jstatic_instance()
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
end


