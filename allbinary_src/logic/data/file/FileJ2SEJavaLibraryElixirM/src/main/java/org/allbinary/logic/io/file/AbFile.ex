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

defmodule AbFile do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AbFileInterface]
  def jstatic_method?(:jm_createAbFileWithChild, 2), do: true
  def jstatic_method?(:jm_createAbFile, 1), do: true
  def jstatic_method?(:jm_createAbFilePathAndName, 2), do: true
  def jstatic_method?(:jm_createAbFileFromAbPath, 1), do: true
  def jstatic_method?(:jm_createAbFileFromRawPath, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_listWithFilter), do: FilenameFilter
  def jparam_type(:jm_listFilesFileNameFilter), do: FilenameFilter
  def jparam_type(:jm_listFilesFileFilter), do: FileFilter
  def jparam_type(:jm_renameTo), do: AbFile
  def jparam_type(:jm_compareTo), do: J.File
  def jparam_type(:jm_equals), do: JObject
  def jparam_type(_), do: nil

def jstatic_NULL_FILE(), do: JR.static_get(__MODULE__, :NULL_FILE, fn -> nil end)
  def jstatic_set_NULL_FILE(value), do: JR.static_put(__MODULE__, :NULL_FILE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_FILE, fn -> jstatic_set_NULL_FILE(AbFile.jm_createAbFileFromRawPath(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :file, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_createAbFileWithChild(p_file, p_childPathName) when (is_binary(p_childPathName) or is_nil(p_childPathName)) do
    JR.class_init(__MODULE__)
    AbFile.jnew(J.File.jnew(JR.call(p_file, :jm_getFile, []), p_childPathName))
  end


  def jm_createAbFile(p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.class_init(__MODULE__)
    AbFile.jnew(J.File.jnew(JR.call(AbPath.jnew(p_filePath, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)), :jm_toFileSystemString, [])))
  end


  def jm_createAbFilePathAndName(p_filePath, p_fileName) when (is_binary(p_filePath) or is_nil(p_filePath)) and (is_binary(p_fileName) or is_nil(p_fileName)) do
    JR.class_init(__MODULE__)
    AbFile.jnew(J.File.jnew(JR.call(AbPath.jnew(p_filePath, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)), :jm_toFileSystemString, []), p_fileName))
  end


  def jm_createAbFileFromAbPath(p_abPath) do
    JR.class_init(__MODULE__)
    AbFile.jnew(J.File.jnew(JR.call(p_abPath, :jm_toFileSystemString, [])))
  end


  def jm_createAbFileFromRawPath(p_filePath) when (is_binary(p_filePath) or is_nil(p_filePath)) do
    JR.class_init(__MODULE__)
    AbFile.jnew(J.File.jnew(p_filePath))
  end


  def jnew(p_file) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_file)
    this
  end

  def jinit(this, p_file) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :file, p_file)
    end)
  end


  def jm_getFile(this) do
    _ = this
    JR.get(this, :file)
  end


  def jm_getName(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_getName, [])
  end


  def jm_getParent(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_getParent, [])
  end


  def jm_getParentFile(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_getParentFile, [])
  end


  def jm_getPath(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_getPath, [])
  end


  def jm_isAbsolute(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_isAbsolute, [])
  end


  def jm_getAbsolutePath(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_getAbsolutePath, [])
  end


  def jm_getAbsoluteFile(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_getAbsoluteFile, [])
  end


  def jm_getCanonicalPath(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_getCanonicalPath, [])
  end


  def jm_getCanonicalFile(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_getCanonicalFile, [])
  end


  def jm_toURI(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_toURI, [])
  end


  def jm_canRead(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_canRead, [])
  end


  def jm_canWrite(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_canWrite, [])
  end


  def jm_exists(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_exists, [])
  end


  def jm_isDirectory(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_isDirectory, [])
  end


  def jm_isFile(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_isFile, [])
  end


  def jm_isHidden(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_isHidden, [])
  end


  def jm_lastModified(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_lastModified, [])
  end


  def jm_length(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_length, [])
  end


  def jm_createNewFile(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_createNewFile, [])
  end


  def jm_delete(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_delete, [])
  end


  def jm_deleteOnExit(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :file), :jm_deleteOnExit, [])
    end)
  end


  def jm_list(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_list, [])
  end


  def jm_listWithFilter(this, p_filter) do
    _ = this
    JR.call(JR.get(this, :file), :jm_list, [p_filter])
  end


  def jm_listFiles(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_listFiles, [])
  end


  def jm_listFilesFileNameFilter(this, p_filter) do
    _ = this
    JR.call(JR.get(this, :file), :jm_listFiles, [p_filter])
  end


  def jm_listFilesFileFilter(this, p_filter) do
    _ = this
    JR.call(JR.get(this, :file), :jm_listFiles, [p_filter])
  end


  def jm_mkdir(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_mkdir, [])
  end


  def jm_mkdirs(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_mkdirs, [])
  end


  def jm_renameTo(this, p_dest) do
    _ = this
    JR.call(JR.get(this, :file), :jm_renameTo, [JR.call(p_dest, :jm_getFile, [])])
  end


  def jm_setLastModified(this, p_time) when is_integer(p_time) do
    _ = this
    JR.call(JR.get(this, :file), :jm_setLastModified, [p_time])
  end


  def jm_setReadOnly(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_setReadOnly, [])
  end


  def jm_setWritable(this, p_writable, p_ownerOnly) when is_boolean(p_writable) and is_boolean(p_ownerOnly) do
    _ = this
    JR.call(JR.get(this, :file), :jm_setExecutable, [p_writable, p_ownerOnly])
  end


  def jm_setWritable(this, p_writable) when is_boolean(p_writable) do
    _ = this
    JR.call(JR.get(this, :file), :jm_setWritable, [p_writable])
  end


  def jm_setReadable(this, p_readable, p_ownerOnly) when is_boolean(p_readable) and is_boolean(p_ownerOnly) do
    _ = this
    JR.call(JR.get(this, :file), :jm_setReadable, [p_readable, p_ownerOnly])
  end


  def jm_setReadable(this, p_readable) when is_boolean(p_readable) do
    _ = this
    JR.call(JR.get(this, :file), :jm_setReadable, [p_readable])
  end


  def jm_setExecutable(this, p_executable, p_ownerOnly) when is_boolean(p_executable) and is_boolean(p_ownerOnly) do
    _ = this
    JR.call(JR.get(this, :file), :jm_setExecutable, [p_executable, p_ownerOnly])
  end


  def jm_setExecutable(this, p_executable) when is_boolean(p_executable) do
    _ = this
    JR.call(JR.get(this, :file), :jm_setExecutable, [p_executable])
  end


  def jm_canExecute(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_canExecute, [])
  end


  def jm_getTotalSpace(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_getTotalSpace, [])
  end


  def jm_getFreeSpace(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_getFreeSpace, [])
  end


  def jm_getUsableSpace(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_getUsableSpace, [])
  end


  def jm_compareTo(this, p_pathname) do
    _ = this
    JR.call(JR.get(this, :file), :jm_compareTo, [p_pathname])
  end


  def jm_equals(this, p_obj) do
    _ = this
    JR.call(TsUtil.jm_getInstance(), :jm_equalsNotstring, [JR.get(this, :file), p_obj])
  end


  def jm_hashCode(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_hashCode, [])
  end


  def jm_toString(this) do
    _ = this
    JR.call(JR.get(this, :file), :jm_toString, [])
  end
end


