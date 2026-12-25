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
# package org.allbinary.game.init

defmodule BasicBuildGameInitializerFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [GameInitializationInterfaceFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY(), do: JR.static_get(__MODULE__, :NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY, fn -> nil end)
  def jstatic_set_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY(value), do: JR.static_put(__MODULE__, :NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY, fn -> jstatic_set_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY(BasicBuildGameInitializerFactory.jnew()) end)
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
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance(this) do
    _ = this
    BaseGameInitialization.jstatic_NULL_BASE_GAME_INITIALIZATION()
  end
end


