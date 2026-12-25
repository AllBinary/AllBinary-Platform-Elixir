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
# package org.allbinary.view

defmodule NullEmulatorView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [EmulatorViewInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setMidlet), do: MIDlet
  def jparam_type(:jm_onEmulatorInitComplete), do: JObject
  def jparam_type(:jm_onSetDisplayable), do: Displayable
  def jparam_type(_), do: nil

def jstatic_NULL_EMULATOR_VIEW(), do: JR.static_get(__MODULE__, :NULL_EMULATOR_VIEW, fn -> nil end)
  def jstatic_set_NULL_EMULATOR_VIEW(value), do: JR.static_put(__MODULE__, :NULL_EMULATOR_VIEW, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_EMULATOR_VIEW, fn -> jstatic_set_NULL_EMULATOR_VIEW(NullEmulatorView.jnew()) end)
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


  def jm_setMidlet(this, p_midlet) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onEmulatorInitComplete(this, p_midletActivity) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onSetDisplayable(this, p_displayable) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


