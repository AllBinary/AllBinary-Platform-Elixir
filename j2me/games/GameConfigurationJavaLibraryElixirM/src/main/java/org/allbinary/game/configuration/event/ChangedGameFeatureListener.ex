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
# package org.allbinary.game.configuration.event

defmodule ChangedGameFeatureListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseChangedGameFeatureListener
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isChangedGameConfiguration), do: GameConfiguration
  def jparam_type(_), do: nil

def jstatic_gameFeatureListener(), do: JR.static_get(__MODULE__, :gameFeatureListener, fn -> nil end)
  def jstatic_set_gameFeatureListener(value), do: JR.static_put(__MODULE__, :gameFeatureListener, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :gameFeatureListener, fn -> jstatic_set_gameFeatureListener(ChangedGameFeatureListener.jnew()) end)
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

  def jinit(this) do
    BaseChangedGameFeatureListener.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ChangedGameFeatureListener.jstatic_gameFeatureListener()
  end


  def jm_isChangedGameConfiguration(this, p_gameConfiguration) do
    _ = this
    JR.call(JR.get(this, :list), :jm_contains, [p_gameConfiguration])
  end
end


