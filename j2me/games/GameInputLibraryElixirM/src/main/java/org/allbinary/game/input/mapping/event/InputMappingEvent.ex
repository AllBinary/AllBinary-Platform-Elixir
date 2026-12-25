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
# package org.allbinary.game.input.mapping.event

defmodule InputMappingEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryEventObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInputToGameKeyMapping), do: InputToGameKeyMapping
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :inputToGameKeyMapping, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :inputToGameKeyMapping, InputToGameKeyMapping.jm_getNullInstance())
    nil
  end


  def jnew(p_anyType) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_anyType)
    this
  end

  def jinit(this, p_anyType) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryEventObject.jinit(this, p_anyType)
        InputMappingEvent.jinitfields(this)
    end)
  end


  def jm_setInputToGameKeyMapping(this, p_inputToGameKeyMapping) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :inputToGameKeyMapping, p_inputToGameKeyMapping)
    end)
  end


  def jm_getInputToGameKeyMapping(this) do
    _ = this
    JR.get(this, :inputToGameKeyMapping)
  end
end


