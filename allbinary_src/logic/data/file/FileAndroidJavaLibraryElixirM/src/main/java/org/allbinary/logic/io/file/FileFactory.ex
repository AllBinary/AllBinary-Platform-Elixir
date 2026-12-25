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
# package org.allbinary.logic.io.file

defmodule FileFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isFile), do: String
  def jparam_type(:jm_getFile), do: String
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(FileFactory.jnew(JR.call(ResourceUtil.jm_getInstance(), :jm_getContext, []))) end)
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    FileFactory.jstatic_SINGLETON()
  end


  def jm_isFile(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :context), :jm_openFileInput, [p_path])
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "FileNotFoundException", FileNotFoundException) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getContext(this) do
    _ = this
    JR.get(this, :context)
  end


  def jm_getFile(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    _ = this
    AbFile.jm_createAbFileFromRawPath(p_filePath)
  end


  def jm_getInstance(this, p_file, p_childFilePath) when (is_binary(p_childFilePath) or is_nil(p_childFilePath)) do
    _ = this
    AbFile.jm_createAbFileWithChild(p_file, p_childFilePath)
  end
end


