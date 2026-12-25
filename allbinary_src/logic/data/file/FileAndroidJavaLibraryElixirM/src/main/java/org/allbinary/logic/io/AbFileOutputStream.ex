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

defmodule AbFileOutputStream do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: OutputStream
  def jstatic_method?(:jm_createFromAbFile, 1), do: true
  def jstatic_method?(:jm_createFromAbFileAppend, 2), do: true
  def jstatic_method?(:jm_createFromFilePath, 1), do: true
  def jstatic_method?(:jm_createFromFilePathAppend, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :fileOutputStream, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_createFromAbFile(p_file) do
    AbFileOutputStream.jnew(FileOutputStream.jnew(AbFileNativeUtil.jm_get(p_file)))
  end


  def jm_createFromAbFileAppend(p_file, p_append) when is_boolean(p_append) do
    AbFileOutputStream.jnew(FileOutputStream.jnew(JR.call(p_file, :jm_getPath, [])))
  end

  def jm_createFromAbFileAppend(a1, a2), do: JR.scall(OutputStream, :jm_createFromAbFileAppend, [a1, a2])


  def jm_createFromFilePath(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    AbFileOutputStream.jnew(FileOutputStream.jnew(p_name))
  end

  def jm_createFromFilePath(a1), do: JR.scall(OutputStream, :jm_createFromFilePath, [a1])


  def jm_createFromFilePathAppend(p_name, p_append) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_append) do
    AbFileOutputStream.jnew(FileOutputStream.jnew(p_name))
  end

  def jm_createFromFilePathAppend(a1, a2), do: JR.scall(OutputStream, :jm_createFromFilePathAppend, [a1, a2])


  def jnew(p_fileOutputStream) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_fileOutputStream)
    this
  end

  def jinit(this, p_fileOutputStream) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      OutputStream.jinit(this)
      jinitfields(this)
        JR.rput(this, :fileOutputStream, p_fileOutputStream)
    end)
  end


  def jm_close(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :fileOutputStream), :jm_close, [])
    end)
  end


  def jm_getChannel(this) do
    _ = this
    JR.call(JR.get(this, :fileOutputStream), :jm_getChannel, [])
  end


  def jm_write(this, p_b) when is_integer(p_b) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :fileOutputStream), :jm_write, [p_b])
    end)
  end

  def jm_write(this, p_buffer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :fileOutputStream), :jm_write, [p_buffer])
    end)
  end


  def jm_write(this, p_buffer, p_offset, p_count) when is_integer(p_offset) and is_integer(p_count) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :fileOutputStream), :jm_write, [p_buffer, p_offset, p_count])
    end)
  end

  def jm_write(this, a1, a2, a3), do: JR.scall(OutputStream, :jm_write, [this, a1, a2, a3])

end


