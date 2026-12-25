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

defmodule FileStreamFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :context, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (FileStreamFactory.jstatic_SINGLETON() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            FileStreamFactory.jstatic_set_SINGLETON(FileStreamFactory.jnew(JR.call(ResourceUtil.jm_getInstance(), :jm_getContext, [])))
        end
        throw({:jreturn, FileStreamFactory.jstatic_SINGLETON()})
    end)
  end


  def jnew(p_context) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_context)
    this
  end

  def jinit(this, p_context) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :context, p_context)
    end)
  end


  def jm_getFileInputStreamInstance(this, p_path, p_fileName) when (is_binary(p_path) or is_nil(p_path)) and (is_binary(p_fileName) or is_nil(p_fileName)) do
    _ = this
    AbFileInputStream.jnew(JR.call(__MODULE__.jm_getContext(this), :jm_openFileInput, [p_fileName]))
  end


  def jm_getFileOutputStreamInstance(this, p_path, p_fileName) when (is_binary(p_path) or is_nil(p_path)) and (is_binary(p_fileName) or is_nil(p_fileName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_context = __MODULE__.jm_getContext(this)
        JR.call(l_context, :jm_deleteFile, [p_fileName])
        throw({:jreturn, AbFileOutputStream.jnew(JR.call(l_context, :jm_openFileOutput, [p_fileName, 0]))})
    end)
  end


  def jm_delete(this, p_path, p_fileName) when (is_binary(p_path) or is_nil(p_path)) and (is_binary(p_fileName) or is_nil(p_fileName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(__MODULE__.jm_getContext(this), :jm_deleteFile, [p_fileName])
    end)
  end


  def jm_getContext(this) do
    _ = this
    JR.get(this, :context)
  end
end


