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
# package org.allbinary.logic.io

defmodule NullOutputStream do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: OutputStream
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_OUTPUT_STREAM(), do: JR.static_get(__MODULE__, :NULL_OUTPUT_STREAM, fn -> nil end)
  def jstatic_set_NULL_OUTPUT_STREAM(value), do: JR.static_put(__MODULE__, :NULL_OUTPUT_STREAM, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_OUTPUT_STREAM, fn -> jstatic_set_NULL_OUTPUT_STREAM(NullOutputStream.jnew()) end)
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
    OutputStream.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_write(this, p_b) when is_integer(p_b) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_write(this, a1), do: JR.scall(OutputStream, :jm_write, [this, a1])


  def jm_write(this, p_b, p_off, p_len) when is_integer(p_off) and is_integer(p_len) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_write(this, a1, a2, a3), do: JR.scall(OutputStream, :jm_write, [this, a1, a2, a3])


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


