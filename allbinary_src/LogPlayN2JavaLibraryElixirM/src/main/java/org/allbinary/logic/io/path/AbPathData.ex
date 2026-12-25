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
defmodule AbPathData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getExtensionIndex), do: String
  def jparam_type(:jm_getExtensionWithDot), do: String
  def jparam_type(:jm_getExtension), do: String
  def jparam_type(:jm_getNameFromPath), do: String
  def jparam_type(:jm_removeNameFromPath), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AbPathData.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :EXTENSION_SEP, nil)
    JR.put(this, :SEPARATORCHAR, 0)
    JR.put(this, :SEPARATOR, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :EXTENSION_SEP, JR.get(CommonSeps.jm_getInstance(), :PERIOD))
        JR.put(this, :SEPARATORCHAR, ?/)
        JR.rput(this, :SEPARATOR, JR.get(CommonSeps.jm_getInstance(), :FORWARD_SLASH))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AbPathData.jstatic_instance()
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


  def jm_getExtensionIndex(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_indexOfFileExtensionDelmiter = JR.call(p_filePath, :jm_lastIndexOf, [JR.get(this, :EXTENSION_SEP)])
        l_indexOfLatDelimiter = JR.call(p_filePath, :jm_lastIndexOf, [JR.get(this, :SEPARATORCHAR)])
        if (l_indexOfFileExtensionDelmiter < 0) do
            throw({:jreturn, -1})
        end
        if (l_indexOfFileExtensionDelmiter < l_indexOfLatDelimiter) do
            throw({:jreturn, -1})
        end
        throw({:jreturn, l_indexOfFileExtensionDelmiter})
    end)
  end


  def jm_getExtensionWithDot(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_indexOfFileExtensionDelmiter = JR.call(this, :jm_getExtensionIndex, [p_filePath])
        JR.lset(f, :extension, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        if (l_indexOfFileExtensionDelmiter >= 0) do
            JR.lset(f, :extension, JR.substring(p_filePath, l_indexOfFileExtensionDelmiter))
        end
        throw({:jreturn, JR.lget(f, :extension)})
    end)
  end


  def jm_getExtension(this, p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_indexOfFileExtensionDelmiter = JR.call(this, :jm_getExtensionIndex, [p_filePath])
        JR.lset(f, :extension, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        if (l_indexOfFileExtensionDelmiter >= 0) do
            JR.lset(f, :extension, JR.substring(p_filePath, JR.int32(l_indexOfFileExtensionDelmiter + 1)))
        end
        throw({:jreturn, JR.lget(f, :extension)})
    end)
  end


  def jm_getNameFromPath(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :endIndex, JR.call(p_path, :jm_lastIndexOf, [JR.get(this, :SEPARATORCHAR)]))
        if (JR.lget(f, :endIndex) < 0) do
            JR.lset(f, :endIndex, JR.call(p_path, :jm_lastIndexOf, [JR.get(FilePathData.jm_getInstance(), :SEPARATORCHAR)]))
        end
        if (JR.lget(f, :endIndex) < 0) do
            throw({:jreturn, p_path})
        end
        if (JR.string_length(p_path) == JR.int32(JR.lget(f, :endIndex) + 1)) do
            JR.lset(f, :categoryName, JR.substring(p_path, 0, JR.lget(f, :endIndex)))
            throw({:jreturn, JR.call(this, :jm_getNameFromPath, [JR.lget(f, :categoryName)])})
        else
            JR.lset(f, :categoryName, JR.substring(p_path, JR.int32(JR.lget(f, :endIndex) + 1)))
            throw({:jreturn, JR.lget(f, :categoryName)})
        end
    end)
  end


  def jm_removeNameFromPath(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :endIndex, JR.call(p_path, :jm_lastIndexOf, [JR.get(this, :SEPARATORCHAR)]))
        if (JR.lget(f, :endIndex) < 0) do
            JR.lset(f, :endIndex, JR.call(p_path, :jm_lastIndexOf, [JR.get(FilePathData.jm_getInstance(), :SEPARATORCHAR)]))
        end
        if (JR.lget(f, :endIndex) < 0) do
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
        end
        if (JR.string_length(p_path) == JR.int32(JR.lget(f, :endIndex) + 1)) do
            throw({:jreturn, JR.call(this, :jm_removeNameFromPath, [JR.substring(p_path, 0, JR.int32(JR.lget(f, :endIndex) - 1))])})
        else
            l_pathWithoutName = JR.substring(p_path, 0, JR.lget(f, :endIndex))
            throw({:jreturn, l_pathWithoutName})
        end
    end)
  end
end


