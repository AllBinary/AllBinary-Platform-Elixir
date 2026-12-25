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

defmodule BufferedWriterUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BufferedWriterUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :commonLabels, nil)
    JR.put(this, :REMOVING_OLD, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :commonLabels, CommonLabels.jm_getInstance())
        JR.rput(this, :REMOVING_OLD, "Remove old for overwriting: ")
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
    BufferedWriterUtil.jstatic_instance()
  end


  def jm_overwrite(this, p_path, p_data) when (is_binary(p_path) or is_nil(p_path)) and (is_binary(p_data) or is_nil(p_data)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_abFile = AbFile.jm_createAbFile(p_path)
        if JR.call(l_abFile, :jm_exists, []) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :REMOVING_OLD)) <> JR.str(p_path), this, JR.get(JR.get(this, :commonStrings), :CREATE)])
            JR.call(l_abFile, :jm_delete, [])
        else
            l_name = JR.call(AbPathData.jm_getInstance(), :jm_removeNameFromPath, [p_path])
            l_abFileDirectory = AbFile.jm_createAbFile(l_name)
            if JR.call(l_abFileDirectory, :jm_exists, []) do
                nil
            else
                l_stringBuilder = StringMaker.jnew()
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :commonStrings), :CREATE)]), :jm_append, [JR.get(JR.get(this, :commonLabels), :COLON_SEP)]), :jm_append, [l_name]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :CREATE)])
                l_result = JR.call(l_abFileDirectory, :jm_mkdirs, [])
                JR.call(l_stringBuilder, :jm_delete, [0, JR.call(l_stringBuilder, :jm_length, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :commonLabels), :RESULT_)]), :jm_appendboolean, [l_result]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :CREATE)])
            end
        end
        JR.call(this, :jm_write, [l_abFile, p_data])
    end)
  end

  def jm_overwrite(this, p_abFile, p_data) when (is_binary(p_data) or is_nil(p_data)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_abFile, :jm_exists, []) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :REMOVING_OLD)) <> JR.str(JR.call(p_abFile, :jm_getPath, [])), this, JR.get(JR.get(this, :commonStrings), :CREATE)])
            JR.call(p_abFile, :jm_delete, [])
        else
            l_name = JR.call(AbPathData.jm_getInstance(), :jm_removeNameFromPath, [JR.call(p_abFile, :jm_getAbsolutePath, [])])
            l_abFileDirectory = AbFile.jm_createAbFile(l_name)
            if JR.call(l_abFileDirectory, :jm_exists, []) do
                nil
            else
                l_stringBuilder = StringMaker.jnew()
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :commonStrings), :CREATE)]), :jm_append, [JR.get(JR.get(this, :commonLabels), :COLON_SEP)]), :jm_append, [l_name]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :CREATE)])
                l_result = JR.call(l_abFileDirectory, :jm_mkdirs, [])
                JR.call(l_stringBuilder, :jm_delete, [0, JR.call(l_stringBuilder, :jm_length, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :commonLabels), :RESULT_)]), :jm_appendboolean, [l_result]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :CREATE)])
            end
        end
        JR.call(this, :jm_write, [p_abFile, p_data])
    end)
  end



  def jm_write(this, p_abFile, p_data) when (is_binary(p_data) or is_nil(p_data)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_fileOut = BufferedWriter.jnew(FileWriter.jnew(AbFileNativeUtil.jm_get(p_abFile)))
        JR.call(l_fileOut, :jm_write, [p_data, 0, JR.string_length(p_data)])
        JR.call(l_fileOut, :jm_newLine, [])
        JR.call(l_fileOut, :jm_flush, [])
    end)
  end
end


