# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

defmodule NullPlayerGameInputComposite do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [PlayerGameInputCompositeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processInput), do: AllBinaryLayerManager
  def jparam_type(_), do: nil

def jstatic_NULL_PLAYER_GAME_INPUT_COMPOSITE(), do: JR.static_get(__MODULE__, :NULL_PLAYER_GAME_INPUT_COMPOSITE, fn -> nil end)
  def jstatic_set_NULL_PLAYER_GAME_INPUT_COMPOSITE(value), do: JR.static_put(__MODULE__, :NULL_PLAYER_GAME_INPUT_COMPOSITE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_PLAYER_GAME_INPUT_COMPOSITE, fn -> jstatic_set_NULL_PLAYER_GAME_INPUT_COMPOSITE(NullPlayerGameInputComposite.jnew()) end)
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


  def jm_getName(this) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end


  def jm_processInput(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_initInputProcessors(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getPlayerGameInput(this) do
    _ = this
    NoPlayerGameInput.jm_getInstance()
  end
end


