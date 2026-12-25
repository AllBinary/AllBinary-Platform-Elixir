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

defmodule DataOutputStreamFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstanceForAbFile), do: AbFile
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(DataOutputStreamFactory.jnew()) end)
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    DataOutputStreamFactory.jstatic_instance()
  end


  def jm_getInstanceForAbFile(this, p_file) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_idFileOutputStream = AbFileOutputStream.jm_createFromAbFile(p_file)
        l_idOutData = AbDataOutputStream.jnew(l_idFileOutputStream)
        throw({:jreturn, l_idOutData})
    end)
  end


  def jm_getInstance(this, p_filePath, p_fileName) when (is_binary(p_filePath) or is_nil(p_filePath)) and (is_binary(p_fileName) or is_nil(p_fileName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fileStreamFactory = FileStreamFactory.jm_getInstance()
        l_fileOutputStream = JR.call(l_fileStreamFactory, :jm_getFileOutputStreamInstance, [p_filePath, p_fileName])
        l_idOutData = AbDataOutputStream.jnew(l_fileOutputStream)
        throw({:jreturn, l_idOutData})
    end)
  end
end


