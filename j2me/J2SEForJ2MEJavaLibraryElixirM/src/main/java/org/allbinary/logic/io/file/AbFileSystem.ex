# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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

#J2SEForJ2ME
defmodule AbFileSystem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jparam_type(:jm_isDirectoryOrFile), do: String
  def jparam_type(:jm_isDirectory), do: String
  def jparam_type(:jm_getFilesAsStringArrayForPath), do: String
  def jparam_type(:jm_readAsString), do: String
  def jparam_type(:jm_close), do: Any
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> AbFileSystem.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :commonStrings, CommonStrings.jm_getInstance())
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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, AbFileSystem.jstatic_instance()})
    end)
  end


  def jm_isDirectoryOrFile(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :path, p_path)
        JR.lset(f, :file, J.File.jnew(JR.lget(f, :path)))
        throw({:jreturn, (JR.call(JR.lget(f, :file), :jm_isDirectory, []) || JR.call(JR.lget(f, :file), :jm_isFile, []))})
    end)
  end


  def jm_isDirectory(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :path, p_path)
        throw({:jreturn, JR.call(J.File.jnew(JR.lget(f, :path)), :jm_isDirectory, [])})
    end)
  end


  def jm_getFilesAsStringArrayForPath(this, p_currentDirPath) when (is_binary(p_currentDirPath) or is_nil(p_currentDirPath)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :currentDirPath, p_currentDirPath)
        JR.lset(f, :file, J.File.jnew(JR.lget(f, :currentDirPath)))
        if JR.call(JR.lget(f, :file), :jm_exists, []) do
            throw({:jreturn, JR.call(JR.lget(f, :file), :jm_list, [])})
        else
            throw({:jreturn, JR.call(StringUtil.jm_getInstance(), :jm_getArrayInstance, [])})
        end
    end)
  end


  def jm_readAsString(this, p_fileName) when (is_binary(p_fileName) or is_nil(p_fileName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :fileName, p_fileName)
        JR.lset(f, :bytes, JR.anew(1000000, 0, "B"))
        throw({:jreturn, JR.call(this, :jm_readAsString, [JR.lget(f, :fileName), JR.lget(f, :bytes)])})
    end)
  end


  def jm_readAsString(this, p_fileName, p_bytes) when (is_binary(p_fileName) or is_nil(p_fileName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :fileName, p_fileName)
      JR.lset(f, :bytes, p_bytes)
        JR.lset(f, :closeable, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
        try do
            JR.lset(f, :idFile, FileInputStream.jnew(JR.lget(f, :fileName)))
            JR.lset(f, :closeable, JR.lget(f, :idFile))
            JR.lset(f, :size, JR.call(JR.lget(f, :idFile), :jm_read, [JR.lget(f, :bytes)]))
            if (JR.lget(f, :size) > 0) do
                throw({:jreturn, JR.from_chars(JR.lget(f, :bytes), 0, JR.lget(f, :size))})
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "readAsString", JR.lget(f, :e)])
        after
            JR.call(this, :jm_close, [JR.lget(f, :closeable)])
        end
        throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
    end)
  end


  def jm_close(this, p_closeable) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :closeable, p_closeable)
        try do
            if (JR.lget(f, :closeable) != nil) do
                JR.lset(f, :inputStream, (JR.lget(f, :closeable)))
                JR.call(JR.lget(f, :inputStream), :jm_close, [])
            end
            throw({:jreturn, true})
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CLOSE), JR.lget(f, :e)])
            throw({:jreturn, false})
        end
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :args, p_args)
        JR.lset(f, :isDirectory, JR.call(AbFileSystem.jm_getInstance(), :jm_isDirectory, ["c:"]))
        IO.puts(JR.str("isDirectory: " <> JR.str(JR.lget(f, :isDirectory))))
    end)
  end
end


