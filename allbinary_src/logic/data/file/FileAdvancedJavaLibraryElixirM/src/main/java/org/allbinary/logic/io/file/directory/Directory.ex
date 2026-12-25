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
# package org.allbinary.logic.io.file.directory

defmodule Directory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_search), do: AbFile
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(Directory.jnew()) end)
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    Directory.jstatic_instance()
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


  def jm_create(this, p_directory) when (is_binary(p_directory) or is_nil(p_directory)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_directoryFile = JR.call(FileFactory.jm_getInstance(), :jm_getInstance, [p_directory])
            if !JR.call(l_directoryFile, :jm_isDirectory, []) do
                PreLogUtil.jm_put("Creating Directories: " <> JR.str(p_directory), this, "create")
                if !JR.call(l_directoryFile, :jm_mkdirs, []) do
                    throw({:jreturn, false})
                end
            end
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE("Error Creating Directories: " <> JR.str(p_directory), this, "create", JR.lget(f, :e))
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_create(this, p_directoryAbPath) do
    _ = this
    __MODULE__.jm_create(this, JR.call(p_directoryAbPath, :jm_toFileSystemString, []))
  end


  def jm_remove(this, p_existingDirectory) when (is_binary(p_existingDirectory) or is_nil(p_existingDirectory)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_existingDirectoryFile = JR.call(FileFactory.jm_getInstance(), :jm_getInstance, [p_existingDirectory])
        if JR.call(l_existingDirectoryFile, :jm_isDirectory, []) do
            if (JR.alength(JR.call(l_existingDirectoryFile, :jm_list, [])) > 0) do
                throw({:jexception, JR.exception("Exception", "Did not remove category: " <> JR.str(p_existingDirectory) <> " because files exist")})
            else
                if JR.call(l_existingDirectoryFile, :jm_delete, []) do
                PreLogUtil.jm_put("Successfully Removed: " <> JR.str(p_existingDirectory), "Directory", "remove")
            end
            end
        else
            throw({:jexception, JR.exception("Exception", "Category Directory Is Missing:" <> JR.str(p_existingDirectory))})
        end
    end)
  end

  def jm_remove(this, p_existingDirectoryAbPath) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_remove(this, JR.call(p_existingDirectoryAbPath, :jm_toFileSystemString, []))
    end)
  end




  def jm_search(this, p_level, p_file) when is_integer(p_level) do
    _ = this
    JR.call(this, :jm_search, [p_level, p_file, false])
  end

  def jm_search(this, p_file, p_isRecursiveSearch) when is_boolean(p_isRecursiveSearch) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_fileList = BasicArrayListD.jnew()
        JR.lset(f, :recursiveFileList, nil)
        if JR.call(p_file, :jm_isDirectory, []) do
            l_fileArray = JR.call(p_file, :jm_listFiles, [])
            if (l_fileArray == nil) do
                throw({:jreturn, l_fileList})
            end
            l_files = FileWrapperUtil.jm_wrapFiles(l_fileArray)
            if (l_files == nil) do
                throw({:jreturn, l_fileList})
            end
            (jloop_n70754 = fn jloop_n70754, l_index ->
              if (l_index < JR.alength(l_files)) do
                JR.call(l_fileList, :jm_add, [JR.aget(l_files, l_index)])
                if p_isRecursiveSearch do
                    JR.lset(f, :recursiveFileList, JR.call(this, :jm_search, [JR.aget(l_files, l_index), p_isRecursiveSearch]))
                    JR.call(l_fileList, :jm_addAllList, [JR.lget(f, :recursiveFileList)])
                end
                jloop_n70754.(jloop_n70754, JR.int32(l_index + 1))
              end
            end
            jloop_n70754.(jloop_n70754, 0))
        end
        throw({:jreturn, l_fileList})
    end)
  end

  def jm_search(this, p_searchValue, p_file) when (is_binary(p_searchValue) or is_nil(p_searchValue)) do
    _ = this
    JR.call(this, :jm_search, [p_searchValue, p_file, false])
  end

  def jm_search(this, p_fileFilter, p_file) do
    _ = this
    JR.call(this, :jm_search, [p_fileFilter, p_file, false])
  end


  def jm_search(this, p_level, p_file, p_isRecursiveSearch) when is_integer(p_level) and is_boolean(p_isRecursiveSearch) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_fileList = BasicArrayListD.jnew()
        JR.lset(f, :recursiveFileList, nil)
        if JR.call(p_file, :jm_isDirectory, []) do
            l_fileArray = JR.call(p_file, :jm_listFiles, [])
            if (l_fileArray == nil) do
                throw({:jreturn, l_fileList})
            end
            l_files = FileWrapperUtil.jm_wrapFiles(l_fileArray)
            if (l_files == nil) do
                throw({:jreturn, l_fileList})
            end
            (jloop_n72339 = fn jloop_n72339, l_index ->
              if (l_index < JR.alength(l_files)) do
                JR.call(l_fileList, :jm_add, [JR.aget(l_files, l_index)])
                if (p_level <= 0) do
                    throw({:jreturn, l_fileList})
                end
                JR.lset(f, :recursiveFileList, JR.call(this, :jm_search, [JR.int32(p_level - 1), JR.aget(l_files, l_index), p_isRecursiveSearch]))
                JR.call(l_fileList, :jm_addAllList, [JR.lget(f, :recursiveFileList)])
                jloop_n72339.(jloop_n72339, JR.int32(l_index + 1))
              end
            end
            jloop_n72339.(jloop_n72339, 0))
        end
        throw({:jreturn, l_fileList})
    end)
  end

  def jm_search(this, p_searchValue, p_file, p_isRecursiveSearch) when (is_binary(p_searchValue) or is_nil(p_searchValue)) and is_boolean(p_isRecursiveSearch) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_fileList = BasicArrayListD.jnew()
        JR.lset(f, :recursiveFileList, nil)
        if JR.call(p_file, :jm_isDirectory, []) do
            l_fileArray = JR.call(p_file, :jm_listFiles, [])
            if (l_fileArray == nil) do
                throw({:jreturn, l_fileList})
            end
            l_files = FileWrapperUtil.jm_wrapFiles(l_fileArray)
            if (l_files == nil) do
                throw({:jreturn, l_fileList})
            end
            (jloop_n71499 = fn jloop_n71499, l_index ->
              if (l_index < JR.alength(l_files)) do
                if (JR.call(JR.call(JR.aget(l_files, l_index), :jm_getPath, []), :jm_indexOf, [p_searchValue]) >= 0) do
                    JR.call(l_fileList, :jm_add, [JR.aget(l_files, l_index)])
                end
                if p_isRecursiveSearch do
                    JR.lset(f, :recursiveFileList, JR.call(this, :jm_search, [p_searchValue, JR.aget(l_files, l_index), p_isRecursiveSearch]))
                    JR.call(l_fileList, :jm_addAllList, [JR.lget(f, :recursiveFileList)])
                end
                jloop_n71499.(jloop_n71499, JR.int32(l_index + 1))
              end
            end
            jloop_n71499.(jloop_n71499, 0))
        end
        throw({:jreturn, l_fileList})
    end)
  end

  def jm_search(this, p_fileFilter, p_file, p_isRecursiveSearch) when is_boolean(p_isRecursiveSearch) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_fileList = BasicArrayListD.jnew()
        JR.lset(f, :recursiveFileList, nil)
        if JR.call(p_file, :jm_isDirectory, []) do
            l_fileArray = JR.call(p_file, :jm_listFilesFileFilter, [p_fileFilter])
            if (l_fileArray == nil) do
                throw({:jreturn, l_fileList})
            end
            l_files = FileWrapperUtil.jm_wrapFiles(l_fileArray)
            if (l_files == nil) do
                throw({:jreturn, l_fileList})
            end
            l_size = JR.alength(l_files)
            (jloop_n70017 = fn jloop_n70017, l_index ->
              if (l_index < l_size) do
                JR.call(l_fileList, :jm_add, [JR.aget(l_files, l_index)])
                if p_isRecursiveSearch do
                    JR.lset(f, :recursiveFileList, JR.call(this, :jm_search, [p_fileFilter, JR.aget(l_files, l_index), p_isRecursiveSearch]))
                    JR.call(l_fileList, :jm_addAllList, [JR.lget(f, :recursiveFileList)])
                end
                jloop_n70017.(jloop_n70017, JR.int32(l_index + 1))
              end
            end
            jloop_n70017.(jloop_n70017, 0))
        end
        throw({:jreturn, l_fileList})
    end)
  end


  def jm_search(this, p_file) do
    _ = this
    JR.call(this, :jm_search, [p_file, false])
  end





end


