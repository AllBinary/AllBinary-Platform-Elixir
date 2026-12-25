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
# package org.allbinary.game.midlet

defmodule DemoGameMidletStateFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_STATE(), do: JR.static_get(__MODULE__, :STATE, fn -> nil end)
  def jstatic_set_STATE(value), do: JR.static_put(__MODULE__, :STATE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :STATE, fn -> jstatic_set_STATE(DemoGameMidletStateFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NONE, nil)
    JR.put(this, :START_DEMO, nil)
    JR.put(this, :START_GAME, nil)
    JR.put(this, :START_INPUT_MAPPING, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NONE, DemoGameMidletState.jnew())
        JR.rput(this, :START_DEMO, DemoGameMidletState.jnew())
        JR.rput(this, :START_GAME, DemoGameMidletState.jnew())
        JR.rput(this, :START_INPUT_MAPPING, DemoGameMidletState.jnew())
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    DemoGameMidletStateFactory.jstatic_STATE()
  end
end


