# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.animation.caption

defmodule CaptionAnimationHelperBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Animation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_INSTANCE(), do: JR.static_get(__MODULE__, :INSTANCE, fn -> nil end)
  def jstatic_set_INSTANCE(value), do: JR.static_put(__MODULE__, :INSTANCE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :INSTANCE, fn -> jstatic_set_INSTANCE(CaptionAnimationHelperBase.jnew()) end)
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
    Animation.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_isShowing(this) do
    _ = this
    false
  end


  def jm_tick(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_update(this, p_message, p_basicColor) when (is_binary(p_message) or is_nil(p_message)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_update(this, a1, a2), do: JR.scall(Animation, :jm_update, [this, a1, a2])


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(Animation, :jm_paintXY, [this, a1, a2, a3])
end


