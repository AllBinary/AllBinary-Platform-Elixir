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
# package org.allbinary.logic.io

defmodule AbFileInputStream do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: J.InputStream
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :fileInputStream, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_fileInputStream) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_fileInputStream)
    this
  end

  def jinit(this, p_fileInputStream) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      J.InputStream.jinit(this)
      jinitfields(this)
        JR.rput(this, :fileInputStream, p_fileInputStream)
    end)
  end


  def jm_mark(this, p_readlimit) when is_integer(p_readlimit) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :fileInputStream), :jm_mark, [p_readlimit])
    end)
  end

  def jm_mark(this, a1), do: JR.scall(J.InputStream, :jm_mark, [this, a1])


  def jm_markSupported(this) do
    _ = this
    JR.call(JR.get(this, :fileInputStream), :jm_markSupported, [])
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :fileInputStream), :jm_reset, [])
    end)
  end


  def jm_available(this) do
    _ = this
    JR.call(JR.get(this, :fileInputStream), :jm_available, [])
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :fileInputStream), :jm_close, [])
    end)
  end


  def jm_getChannel(this) do
    _ = this
    JR.call(JR.get(this, :fileInputStream), :jm_getChannel, [])
  end


  def jm_read(this) do
    _ = this
    JR.call(JR.get(this, :fileInputStream), :jm_read, [])
  end


  def jm_read(this, p_b) do
    _ = this
    JR.call(JR.get(this, :fileInputStream), :jm_read, [p_b])
  end


  def jm_read(this, p_buffer, p_offset, p_count) when is_integer(p_offset) and is_integer(p_count) do
    _ = this
    JR.call(JR.get(this, :fileInputStream), :jm_read, [p_buffer, p_offset, p_count])
  end

  def jm_read(this, a1, a2, a3), do: JR.scall(J.InputStream, :jm_read, [this, a1, a2, a3])


  def jm_skip(this, p_n) when is_integer(p_n) do
    _ = this
    JR.call(JR.get(this, :fileInputStream), :jm_skip, [p_n])
  end

  def jm_skip(this, a1), do: JR.scall(J.InputStream, :jm_skip, [this, a1])
end


