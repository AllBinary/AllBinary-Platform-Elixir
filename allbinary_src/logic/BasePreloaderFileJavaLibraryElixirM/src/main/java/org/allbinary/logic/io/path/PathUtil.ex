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
# package org.allbinary.logic.io.path

#Used to correct user input for paths
defmodule PathUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getExtensionWithAbFilePath), do: AbFilePath
  def jparam_type(:jm_getExtensionWithAbPath), do: AbPath
  def jparam_type(:jm_getWithoutExtensionWithAbFilePath), do: AbFilePath
  def jparam_type(:jm_getWithoutExtensionWithAbPath), do: AbPath
  def jparam_type(:jm_getWithoutExtension), do: String
  def jparam_type(:jm_isValid), do: String
  def jparam_type(:jm_isValidStart), do: String
  def jparam_type(:jm_isValidEnd), do: String
  def jparam_type(:jm_adjustStart), do: String
  def jparam_type(:jm_adjustEnd), do: String
  def jparam_type(:jm_adjust), do: String
  def jparam_type(:jm_removeNameFromPath), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PathUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :abPathData, nil)
    JR.put(this, :filePathData, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :abPathData, AbPathData.jm_getInstance())
        JR.rput(this, :filePathData, FilePathData.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    PathUtil.jstatic_instance()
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getExtensionWithAbFilePath(this, p_abFilePath) do
    _ = this
    JR.call(JR.get(this, :abPathData), :jm_getExtension, [JR.call(p_abFilePath, :jm_toString, [])])
  end


  def jm_getExtensionWithAbPath(this, p_abPath) do
    _ = this
    JR.call(JR.get(this, :abPathData), :jm_getExtension, [JR.call(p_abPath, :jm_toString, [])])
  end


  def jm_getWithoutExtensionWithAbFilePath(this, p_abFilePath) do
    _ = this
    JR.call(this, :jm_getWithoutExtension, [JR.call(p_abFilePath, :jm_toString, [])])
  end


  def jm_getWithoutExtensionWithAbPath(this, p_abPath) do
    _ = this
    JR.call(this, :jm_getWithoutExtension, [JR.call(p_abPath, :jm_toString, [])])
  end


  def jm_getWithoutExtension(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_indexOfFileExtensionDelmiter = JR.call(JR.get(this, :abPathData), :jm_getExtensionIndex, [p_filePath])
        JR.lset(f, :pathWithoutExtension, p_filePath)
        if (l_indexOfFileExtensionDelmiter >= 0) do
            JR.lset(f, :pathWithoutExtension, JR.substring(p_filePath, 0, l_indexOfFileExtensionDelmiter))
        end
        throw({:jreturn, JR.lget(f, :pathWithoutExtension)})
    end)
  end


  def jm_isValid(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if __MODULE__.jm_isValidStart(this, p_path) do
            if __MODULE__.jm_isValidEnd(this, p_path) do
                throw({:jreturn, true})
            end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isValidStart(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.char_at(p_path, 0) == JR.get(JR.get(this, :abPathData), :SEPARATORCHAR)) || (JR.char_at(p_path, 0) == ?.)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isValidEnd(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        if JR.call(l_stringValidationUtil, :jm_isEmpty, [p_path]) do
            throw({:jreturn, false})
        end
        if (JR.char_at(p_path, JR.int32(JR.string_length(p_path) - 1)) == JR.get(JR.get(this, :abPathData), :SEPARATORCHAR)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_adjustStart(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :path, p_path)
        if !__MODULE__.jm_isValidStart(this, JR.lget(f, :path)) do
            JR.lset(f, :path, JR.str(JR.get(JR.get(this, :abPathData), :SEPARATOR)) <> JR.str(JR.lget(f, :path)))
        end
        throw({:jreturn, JR.lget(f, :path)})
    end)
  end


  def jm_adjustEnd(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :path, p_path)
        if !__MODULE__.jm_isValidEnd(this, JR.lget(f, :path)) do
            JR.lset(f, :path, JR.str(JR.lget(f, :path)) <> JR.str(JR.get(JR.get(this, :abPathData), :SEPARATOR)))
        end
        throw({:jreturn, JR.lget(f, :path)})
    end)
  end


  def jm_adjust(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :path, p_path)
        l_stringValidationUtil = StringValidationUtil.jm_getInstance()
        if JR.call(l_stringValidationUtil, :jm_isEmpty, [JR.lget(f, :path)]) do
            throw({:jreturn, JR.get(JR.get(this, :abPathData), :SEPARATOR)})
        end
        if (JR.index_of(JR.lget(f, :path), "\\") >= 0) do
            JR.lset(f, :path, JR.call(JR.lget(f, :path), :jm_replace, [?\\, JR.get(JR.get(this, :abPathData), :SEPARATORCHAR)]))
        end
        throw({:jreturn, JR.lget(f, :path)})
    end)
  end


  def jm_removeNameFromPath(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :endIndex, JR.call(p_path, :jm_lastIndexOf, [JR.get(JR.get(this, :abPathData), :SEPARATOR)]))
        if (JR.lget(f, :endIndex) < 0) do
            JR.lset(f, :endIndex, JR.call(p_path, :jm_lastIndexOf, [JR.get(JR.get(this, :filePathData), :SEPARATORCHAR)]))
        end
        if (JR.lget(f, :endIndex) < 0) do
            throw({:jreturn, AbPath.jm_createAbPath()})
        end
        if (JR.string_length(p_path) == JR.int32(JR.lget(f, :endIndex) + 1)) do
            throw({:jreturn, JR.call(this, :jm_removeNameFromPath, [JR.substring(p_path, 0, JR.int32(JR.lget(f, :endIndex) - 1))])})
        else
            l_pathWithoutName = JR.substring(p_path, 0, JR.lget(f, :endIndex))
            throw({:jreturn, AbPath.jnew(l_pathWithoutName, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))})
        end
    end)
  end
end


