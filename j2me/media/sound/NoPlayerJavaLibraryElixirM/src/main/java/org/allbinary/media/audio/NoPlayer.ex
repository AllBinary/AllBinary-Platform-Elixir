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
# package org.allbinary.media.audio

defmodule NoPlayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicPlayer
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getControl), do: String
  def jparam_type(_), do: nil

def jstatic_NO_PLAYER(), do: JR.static_get(__MODULE__, :NO_PLAYER, fn -> nil end)
  def jstatic_set_NO_PLAYER(value), do: JR.static_put(__MODULE__, :NO_PLAYER, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_PLAYER, fn -> jstatic_set_NO_PLAYER(NoPlayer.jnew()) end)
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BasicPlayer.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getContentType(this) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :NULL_STRING)
  end


  def jm_getControl(this, p_controlType) when (is_binary(p_controlType) or is_nil(p_controlType)) do
    _ = this
    NullControl.jnew()
  end

  def jm_getControl(this, a1), do: JR.scall(BasicPlayer, :jm_getControl, [this, a1])


  def jm_getControls(this) do
    _ = this
    JR.anew(0, nil)
  end
end


