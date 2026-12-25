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

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_isDirectoryOrFile), do: String
  def jparam_type(:jm_isDirectory), do: String
  def jparam_type(:jm_getFilesAsStringArrayForPath), do: String
  def jparam_type(:jm_readAsString), do: String
  def jparam_type(:jm_close), do: JObject
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AbFileSystem.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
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
    AbFileSystem.jstatic_instance()
  end


  def jm_isDirectoryOrFile(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_file = J.File.jnew(p_path)
        throw({:jreturn, (JR.call(l_file, :jm_isDirectory, []) || JR.call(l_file, :jm_isFile, []))})
    end)
  end


  def jm_isDirectory(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    _ = this
    JR.call(J.File.jnew(p_path), :jm_isDirectory, [])
  end


  def jm_getFilesAsStringArrayForPath(this, p_currentDirPath) when (is_binary(p_currentDirPath) or is_nil(p_currentDirPath)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_file = J.File.jnew(p_currentDirPath)
        if JR.call(l_file, :jm_exists, []) do
            throw({:jreturn, JR.call(l_file, :jm_list, [])})
        else
            throw({:jreturn, JR.call(StringUtil.jm_getInstance(), :jm_getArrayInstance, [])})
        end
    end)
  end


  def jm_readAsString(this, p_fileName) when (is_binary(p_fileName) or is_nil(p_fileName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_bytes = JR.anew(1000000, 0, "B")
        throw({:jreturn, JR.call(this, :jm_readAsString, [p_fileName, l_bytes])})
    end)
  end


  def jm_readAsString(this, p_fileName, p_bytes) when (is_binary(p_fileName) or is_nil(p_fileName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :closeable, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
        try do
            l_idFile = FileInputStream.jnew(p_fileName)
            JR.lset(f, :closeable, l_idFile)
            l_size = JR.call(l_idFile, :jm_read, [p_bytes])
            if (l_size > 0) do
                throw({:jreturn, JR.from_chars(p_bytes, 0, l_size)})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "readAsString", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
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
        try do
            if (p_closeable != nil) do
                l_inputStream = (p_closeable)
                JR.call(l_inputStream, :jm_close, [])
            end
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CLOSE), JR.lget(f, :e)])
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_isDirectory = JR.call(AbFileSystem.jm_getInstance(), :jm_isDirectory, ["c:"])
        IO.puts(JR.str("isDirectory: " <> JR.str(l_isDirectory)))
    end)
  end
end


