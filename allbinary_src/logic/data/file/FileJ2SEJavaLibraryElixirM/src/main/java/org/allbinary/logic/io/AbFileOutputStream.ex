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
  def jsuper(), do: FileOutputStream
  def jstatic_method?(:jm_createFromAbFile, 1), do: true
  def jstatic_method?(:jm_createFromAbFileAppend, 2), do: true
  def jstatic_method?(:jm_createFromFilePath, 1), do: true
  def jstatic_method?(:jm_createFromFilePathAppend, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jm_createFromAbFile(p_file) do
    AbFileOutputStream.jnew(JR.call(p_file, :jm_getPath, []), false)
  end


  def jm_createFromAbFileAppend(p_file, p_append) when is_boolean(p_append) do
    AbFileOutputStream.jnew(JR.call(p_file, :jm_getPath, []), p_append)
  end

  def jm_createFromAbFileAppend(a1, a2), do: JR.scall(FileOutputStream, :jm_createFromAbFileAppend, [a1, a2])


  def jm_createFromFilePath(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    AbFileOutputStream.jnew(p_name, false)
  end

  def jm_createFromFilePath(a1), do: JR.scall(FileOutputStream, :jm_createFromFilePath, [a1])


  def jm_createFromFilePathAppend(p_name, p_append) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_append) do
    AbFileOutputStream.jnew(p_name, p_append)
  end

  def jm_createFromFilePathAppend(a1, a2), do: JR.scall(FileOutputStream, :jm_createFromFilePathAppend, [a1, a2])


  def jnew(p_name, p_append) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_append) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_append)
    this
  end

  def jinit(this, p_name, p_append) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_append) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        FileOutputStream.jinit(this, p_name, p_append)
        AbFileOutputStream.jinitfields(this)
    end)
  end
end


