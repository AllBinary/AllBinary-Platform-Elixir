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

#data/init/views/TestStore/template/type/genericTemplateObjectConfig.xml
defmodule FileUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_getNewDirectory, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(FileUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :directory, nil)
    JR.put(this, :logConfigTypeFactory, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :streamUtil, nil)
    JR.put(this, :WRITE_LABEL, nil)
    JR.put(this, :DATA_LABEL, nil)
    JR.put(this, :WRITE_METHOD, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :directory, Directory.jm_getInstance())
        JR.rput(this, :logConfigTypeFactory, LogConfigTypeFactory.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :streamUtil, StreamUtil.jm_getInstance())
        JR.rput(this, :WRITE_LABEL, "Write file: ")
        JR.rput(this, :DATA_LABEL, " data: ")
        JR.rput(this, :WRITE_METHOD, "write")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    FileUtil.jstatic_instance()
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


  def jm_write(this, p_filePath, p_string) when (is_binary(p_filePath) or is_nil(p_filePath)) and (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :dataOutputStream, nil)
        try do
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :WRITE_LABEL)]), :jm_append, [p_filePath]), :jm_append, [JR.get(this, :DATA_LABEL)]), :jm_append, [p_string]), :jm_toString, []), this, JR.get(this, :WRITE_METHOD))
            l_fileInputStreamFactory = FileStreamFactory.jm_getInstance()
            l_fileOutputStream = JR.call(l_fileInputStreamFactory, :jm_getFileOutputStreamInstance, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), p_filePath])
            JR.lset(f, :dataOutputStream, AbDataOutputStream.jnew(l_fileOutputStream))
            JR.call(JR.lget(f, :dataOutputStream), :jm_write, [JR.call(p_string, :jm_getBytes, []), 0, JR.string_length(p_string)])
            JR.call(JR.lget(f, :dataOutputStream), :jm_flush, [])
        after
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.lget(f, :dataOutputStream)])
        end
    end)
  end

  def jm_write(this, p_inputStream, p_file) do
    cond do
      JR.instance_of(p_file, AbFile) -> jm_write__LInputStream_2LAbFile_2(this, p_inputStream, p_file)
      true -> jm_write__LInputStream_2LAbDataOutputStream_2(this, p_inputStream, p_file)
    end
  end

  # Java overload write(InputStream inputStream, AbDataOutputStream dataOutputStream) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_write__LInputStream_2LAbFile_2(this, p_inputStream, p_file) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_dataOutputStream = JR.call(DataOutputStreamFactory.jm_getInstance(), :jm_getInstanceForAbFile, [p_file])
        JR.call(this, :jm_write, [p_inputStream, l_dataOutputStream])
    end)
  end

  def jm_write__LInputStream_2LAbDataOutputStream_2(this, p_inputStream, p_dataOutputStream) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :dataOutputStream, p_dataOutputStream)
        try do
            JR.lset(f, :dataOutputStream, JR.call(StreamUtil.jm_getInstance(), :jm_get, [p_inputStream, JR.lget(f, :dataOutputStream), JR.anew(16384, 0, "B")]))
            JR.call(JR.lget(f, :dataOutputStream), :jm_flush, [])
        after
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.lget(f, :dataOutputStream)])
        end
    end)
  end

  def jm_write__LString_2LString_2(this, p_filePath, p_string) when (is_binary(p_filePath) or is_nil(p_filePath)) and (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :dataOutputStream, nil)
        try do
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :WRITE_LABEL)]), :jm_append, [p_filePath]), :jm_append, [JR.get(this, :DATA_LABEL)]), :jm_append, [p_string]), :jm_toString, []), this, JR.get(this, :WRITE_METHOD))
            l_fileInputStreamFactory = FileStreamFactory.jm_getInstance()
            l_fileOutputStream = JR.call(l_fileInputStreamFactory, :jm_getFileOutputStreamInstance, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), p_filePath])
            JR.lset(f, :dataOutputStream, AbDataOutputStream.jnew(l_fileOutputStream))
            JR.call(JR.lget(f, :dataOutputStream), :jm_write, [JR.call(p_string, :jm_getBytes, []), 0, JR.string_length(p_string)])
            JR.call(JR.lget(f, :dataOutputStream), :jm_flush, [])
        after
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.lget(f, :dataOutputStream)])
        end
    end)
  end



  def jm_write(this, p_inputStream, p_dataOutputStream, p_buffer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :dataOutputStream, p_dataOutputStream)
        try do
            JR.lset(f, :dataOutputStream, JR.call(StreamUtil.jm_getInstance(), :jm_get, [p_inputStream, JR.lget(f, :dataOutputStream), p_buffer]))
            JR.call(JR.lget(f, :dataOutputStream), :jm_flush, [])
        after
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.lget(f, :dataOutputStream)])
        end
    end)
  end


  def jm_copy(this, p_dataInputStream, p_dataOutputStream) do
    cond do
      JR.instance_of(p_dataInputStream, AbFileInputStream) and JR.instance_of(p_dataOutputStream, AbDataOutputStream) -> jm_copy__LAbFileInputStream_2LAbDataOutputStream_2(this, p_dataInputStream, p_dataOutputStream)
      true -> jm_copy__LAbPath_2LAbPath_2(this, p_dataInputStream, p_dataOutputStream)
    end
  end

  # Java overload copy(AbPath fromAbPath, AbPath to) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_copy__LAbFileInputStream_2LAbDataOutputStream_2(this, p_dataInputStream, p_dataOutputStream) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :dataOutputStream, p_dataOutputStream)
        try do
            JR.lset(f, :dataOutputStream, JR.call(StreamUtil.jm_getInstance(), :jm_get, [p_dataInputStream, JR.lget(f, :dataOutputStream), JR.anew(16384, 0, "B")]))
            JR.call(JR.lget(f, :dataOutputStream), :jm_flush, [])
        after
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.lget(f, :dataOutputStream)])
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [p_dataInputStream])
        end
    end)
  end

  def jm_copy__LAbPath_2LAbPath_2(this, p_fromAbPath, p_to) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_COPY = "copy"
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Copying AbPaths from: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_fromAbPath, :jm_toString, [])])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [" to: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_to, :jm_toString, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), FileUtil.jm_getInstance(), l_COPY])
            end
            if (p_fromAbPath == nil) do
                throw({:jexception, JR.exception("Exception", "Cannot Copy From A Null Location")})
            end
            if (p_to == nil) do
                throw({:jexception, JR.exception("Exception", "Cannot Copy To A Null Location")})
            end
            l_fromLocationFile = AbFile.jm_createAbFileFromAbPath(p_fromAbPath)
            l_toLocationFile = AbFile.jm_createAbFileFromAbPath(p_to)
            if JR.call(l_fromLocationFile, :jm_isFile, []) do
                if JR.call(l_toLocationFile, :jm_isDirectory, []) do
                    JR.lset(f, :file, AbFile.jm_createAbFileWithChild(l_toLocationFile, JR.call(l_fromLocationFile, :jm_getName, [])))
                    __MODULE__.jm_copyFile(this, l_fromLocationFile, JR.lget(f, :file))
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
                        JR.lset(f, :stringBuffer, StringMaker.jnew())
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Copied file="])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(l_fromLocationFile, :jm_getName, [])])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" from: "])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(l_fromLocationFile, :jm_getPath, [])])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" to: "])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(l_toLocationFile, :jm_getPath, [])])
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), FileUtil.jm_getInstance(), l_COPY])
                    end
                else
                    __MODULE__.jm_copyFile(this, l_fromLocationFile, l_toLocationFile)
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
                        JR.lset(f, :stringBuffer, StringMaker.jnew())
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Copied file with new name "])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" from: "])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(l_fromLocationFile, :jm_getPath, [])])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" to: "])
                        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(l_toLocationFile, :jm_getPath, [])])
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), FileUtil.jm_getInstance(), l_COPY])
                    end
                end
            else
                if (JR.call(l_fromLocationFile, :jm_isDirectory, []) && JR.call(l_toLocationFile, :jm_isDirectory, [])) do
                if (JR.call(JR.call(p_fromAbPath, :jm_toFileSystemString, []), :jm_charAt, [JR.int32(JR.call(JR.call(p_fromAbPath, :jm_toFileSystemString, []), :jm_length, []) - 1)]) == J.File.jstatic_separatorChar()) do
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Copying subdirectories", FileUtil.jm_getInstance(), l_COPY])
                    end
                    l_fileArray = FileWrapperUtil.jm_wrapFiles(JR.call(l_fromLocationFile, :jm_listFiles, []))
                    (jloop_n84921 = fn jloop_n84921, l_index ->
                      if (l_index < JR.alength(l_fileArray)) do
                        JR.lset(f, :file, JR.aget(l_fileArray, l_index))
                        if JR.call(JR.lget(f, :file), :jm_isFile, []) do
                            l_aFile = AbFile.jm_createAbFileWithChild(l_toLocationFile, JR.call(JR.lget(f, :file), :jm_getName, []))
                            __MODULE__.jm_copyFile(this, JR.lget(f, :file), l_aFile)
                        else
                            if JR.call(JR.lget(f, :file), :jm_isDirectory, []) do
                            __MODULE__.jm_copyDirectory(this, JR.lget(f, :file), l_toLocationFile)
                        else
                            throw({:jexception, JR.exception("Exception", "File Copy Error")})
                        end
                        end
                        jloop_n84921.(jloop_n84921, JR.int32(l_index + 1))
                      end
                    end
                    jloop_n84921.(jloop_n84921, 0))
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Copied subdirectories", FileUtil.jm_getInstance(), l_COPY])
                    end
                else
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Copyinhg directory", FileUtil.jm_getInstance(), l_COPY])
                    end
                    __MODULE__.jm_copyDirectory(this, l_fromLocationFile, l_toLocationFile)
                    if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Copied directory", FileUtil.jm_getInstance(), l_COPY])
                    end
                end
            end
            end
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILEERROR)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Error Copying fromAbPath: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_fromAbPath, :jm_toString, [])])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [" to: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_to, :jm_toString, [])])
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), FileUtil.jm_getInstance(), l_COPY, JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_fixPath(this, p_file, p_path, p_realPath, p_cloud) when (is_binary(p_cloud) or is_nil(p_cloud)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_beginIndex = JR.int32(JR.call(JR.call(p_file, :jm_getPath, []), :jm_indexOf, [p_cloud]) + JR.string_length(p_cloud))
        l_endIndex = JR.call(JR.call(p_file, :jm_getPath, []), :jm_indexOf, [JR.call(p_file, :jm_getName, [])])
        l_fixedPathString = JR.str(JR.call(p_realPath, :jm_toFileSystemString, [])) <> JR.str(JR.call(JR.call(p_file, :jm_getPath, []), :jm_substring, [l_beginIndex, l_endIndex]))
        l_fixedPath = AbPath.jnew(l_fixedPathString, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.call(JR.get(this, :directory), :jm_create, [l_fixedPath])
        l_string = JR.call(l_fixedPath, :jm_toFileSystemString, [])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [l_string, this, "fixPath"])
        end
        l_outPath = AbPath.jnew(l_string, JR.call(p_file, :jm_getName, []))
        throw({:jreturn, l_outPath})
    end)
  end


  def jm_copyToCloud(this, p_file, p_outFile, p_overwriteNewer, p_overwriteAll) when is_boolean(p_overwriteNewer) and is_boolean(p_overwriteAll) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :stringBuffer, StringMaker.jnew())
            if !__MODULE__.jm_copyPrepare(this, p_file, p_outFile, p_overwriteNewer, p_overwriteAll) do
                throw({:jreturn, nil})
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
                    JR.call(JR.lget(f, :stringBuffer), :jm_delete, [0, JR.call(JR.lget(f, :stringBuffer), :jm_length, [])])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Out File: "])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_outFile, :jm_getPath, [])])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [" In File: "])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_file, :jm_getPath, [])])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [" to cloud."])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), FileUtil.jm_getInstance(), "copyToCloud"])
                end
            end
            l_dataOutputStream = JR.call(DataOutputStreamFactory.jm_getInstance(), :jm_getInstanceForAbFile, [p_outFile])
            l_fileInputStream = AbFileLocalInputStream.jnew(p_file)
            __MODULE__.jm_copy(this, l_fileInputStream, l_dataOutputStream)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILEERROR)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Error Copying File File: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_file, :jm_toString, [])])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [" to cloud."])
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), FileUtil.jm_getInstance(), "copyToCloud", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_copyToCloud(this, p_file, p_path, p_realPath, p_cloud) when (is_binary(p_cloud) or is_nil(p_cloud)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_copyToCloud, [p_file, p_path, p_realPath, p_cloud, false, false])
    end)
  end


  def jm_copyToCloud(this, p_file, p_path, p_realPath, p_cloud, p_overwriteNewer, p_overwriteAll) when (is_binary(p_cloud) or is_nil(p_cloud)) and is_boolean(p_overwriteNewer) and is_boolean(p_overwriteAll) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_outPath = __MODULE__.jm_fixPath(this, p_file, p_path, p_realPath, p_cloud)
            l_outFile = AbFile.jm_createAbFileFromAbPath(l_outPath)
            if !__MODULE__.jm_copyPrepare(this, p_file, l_outFile, p_overwriteNewer, p_overwriteAll) do
                throw({:jreturn, nil})
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
                    JR.lset(f, :stringBuffer, StringMaker.jnew())
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Out File: "])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(l_outFile, :jm_getPath, [])])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [" In File: "])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_file, :jm_getPath, [])])
                    JR.call(JR.lget(f, :stringBuffer), :jm_append, [" to cloud."])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), FileUtil.jm_getInstance(), "copyToCloud"])
                end
            end
            l_dataOutputStream = JR.call(DataOutputStreamFactory.jm_getInstance(), :jm_getInstanceForAbFile, [l_outFile])
            l_fileInputStream = AbFileLocalInputStream.jnew(p_file)
            __MODULE__.jm_copy(this, l_fileInputStream, l_dataOutputStream)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILEERROR)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Error Copying File File: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_file, :jm_toString, [])])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [" to cloud."])
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), FileUtil.jm_getInstance(), "copyToCloud", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_copyToCloud(this, p_file, p_outFile) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_copyToCloud, [p_file, p_outFile, false, false])
    end)
  end



  def jm_copyPrepare(this, p_fromFile, p_toFile, p_overwriteNewer, p_overwriteAll) when is_boolean(p_overwriteNewer) and is_boolean(p_overwriteAll) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_toFile, :jm_exists, []) do
            l_stringBuffer = StringMaker.jnew()
            if p_overwriteAll do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
                    JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                    JR.call(l_stringBuffer, :jm_append, ["Overwriting File: "])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(p_toFile, :jm_getPath, [])])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), FileUtil.jm_getInstance(), "copyFile"])
                end
                JR.call(p_toFile, :jm_delete, [])
                JR.call(p_toFile, :jm_createNewFile, [])
            else
                if ((JR.call(p_toFile, :jm_lastModified, []) < JR.call(p_fromFile, :jm_lastModified, [])) && p_overwriteNewer) do
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
                    JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                    JR.call(l_stringBuffer, :jm_append, ["Newer by: "])
                    JR.call(l_stringBuffer, :jm_appendlong, [JR.int64(JR.call(p_fromFile, :jm_lastModified, []) - JR.call(p_toFile, :jm_lastModified, []))])
                    JR.call(l_stringBuffer, :jm_append, ["ms "])
                    JR.call(l_stringBuffer, :jm_append, ["Copying File: "])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(p_toFile, :jm_getPath, [])])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), FileUtil.jm_getInstance(), "copyFile"])
                end
                JR.call(p_toFile, :jm_delete, [])
                JR.call(p_toFile, :jm_createNewFile, [])
            else
                if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
                    JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                    JR.call(l_stringBuffer, :jm_append, ["File Already Exists"])
                    if p_overwriteNewer do
                        JR.call(l_stringBuffer, :jm_append, [" And Is Not Older"])
                    else
                        JR.call(l_stringBuffer, :jm_append, [" And Not A In Overwrite Mode"])
                    end
                    JR.call(l_stringBuffer, :jm_append, [JR.get(CommonLabels.jm_getInstance(), :COLON_SEP)])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(p_toFile, :jm_getPath, [])])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), FileUtil.jm_getInstance(), "copyFile"])
                end
                throw({:jreturn, false})
            end
            end
        else
            JR.call(p_toFile, :jm_createNewFile, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_copyFile(this, p_fromFile, p_toFile) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_copyFile(this, p_fromFile, p_toFile, false, false)
    end)
  end


  def jm_copyFile(this, p_fromFile, p_toFile, p_overwriteNewer, p_overwriteAll) when is_boolean(p_overwriteNewer) and is_boolean(p_overwriteAll) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Copying "])
                JR.call(JR.lget(f, :stringBuffer), :jm_appendlong, [JR.call(p_fromFile, :jm_length, [])])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [" bytes from File: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_fromFile, :jm_getPath, [])])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [" to: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_toFile, :jm_getPath, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), FileUtil.jm_getInstance(), "copyFile"])
            end
            if !__MODULE__.jm_copyPrepare(this, p_fromFile, p_toFile, p_overwriteNewer, p_overwriteAll) do
                throw({:jreturn, nil})
            end
            l_dataOutputStream = JR.call(DataOutputStreamFactory.jm_getInstance(), :jm_getInstanceForAbFile, [p_toFile])
            l_fileInputStream = AbFileInputStream.jm_createFromAbFile(p_fromFile)
            __MODULE__.jm_copy(this, l_fileInputStream, l_dataOutputStream)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILEERROR)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Error Copying File fromFile: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_fromFile, :jm_toString, [])])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [" to: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_toFile, :jm_toString, [])])
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), FileUtil.jm_getInstance(), "copyFile", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getNewDirectory(p_fromFile) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        JR.lset(f, :newDirectory, JR.call(p_fromFile, :jm_getPath, []))
        JR.lset(f, :separatorChar, JR.get(FilePathData.jm_getInstance(), :PATH_START))
        if JR.call(AbIOSystem.jm_getInstance(), :jm_isType, ["com.vobject.appengine.java.io"]) do
            JR.lset(f, :separatorChar, JR.get(AbPathData.jm_getInstance(), :SEPARATOR))
        end
        JR.lset(f, :lastIndex, JR.call(JR.lget(f, :newDirectory), :jm_lastIndexOf, [JR.lget(f, :separatorChar)]))
        if (JR.lget(f, :lastIndex) >= JR.string_length(JR.lget(f, :newDirectory))) do
            JR.lset(f, :newDirectory, JR.substring(JR.lget(f, :newDirectory), 0, JR.int32(JR.string_length(JR.lget(f, :newDirectory)) - 1)))
            JR.lset(f, :lastIndex, JR.call(JR.lget(f, :newDirectory), :jm_lastIndexOf, [JR.lget(f, :separatorChar)]))
        end
        throw({:jreturn, JR.substring(JR.lget(f, :newDirectory), JR.lget(f, :lastIndex), JR.string_length(JR.lget(f, :newDirectory)))})
    end)
  end


  def jm_copyDirectoryPortion(this, p_fromDirectoryAbPath, p_toDirectoryAbPath, p_overwriteNewer, p_overwriteAll, p_current, p_total) when is_boolean(p_overwriteNewer) and is_boolean(p_overwriteAll) and is_integer(p_current) and is_integer(p_total) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_file = AbFile.jm_createAbFileFromAbPath(p_fromDirectoryAbPath)
        if !JR.call(l_file, :jm_isDirectory, []) do
            throw({:jexception, JR.exception("Exception", "Not a directory: " <> JR.str(JR.call(l_file, :jm_getPath, [])))})
        end
        l_fileList = JR.call(JR.get(this, :directory), :jm_search, [l_file, true])
        l_size = JR.call(l_fileList, :jm_size, [])
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Searched: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_file, :jm_getPath, [])])
        JR.call(l_stringBuffer, :jm_append, [" Total: "])
        JR.call(l_stringBuffer, :jm_appendint, [l_size])
        l_portion = JR.int32(JR.idiv(l_size, p_total) + 1)
        l_start = JR.int32(l_portion * p_current)
        JR.lset(f, :end, JR.int32(l_start + l_portion))
        if (JR.lget(f, :end) > l_size) do
            JR.lset(f, :end, l_size)
        end
        JR.call(l_stringBuffer, :jm_append, [" Section: "])
        JR.call(l_stringBuffer, :jm_appendint, [l_start])
        JR.call(l_stringBuffer, :jm_append, [" - "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.lget(f, :end)])
        if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), FileUtil.jm_getInstance(), "copySomeFilesToDirectory()"])
        end
        JR.lset(f, :nextFile, nil)
        (jloop_n81113 = fn jloop_n81113, l_index ->
          if (l_index < JR.lget(f, :end)) do
            JR.lset(f, :nextFile, JR.call(l_fileList, :jm_get, [l_index]))
            if JR.call(JR.lget(f, :nextFile), :jm_isDirectory, []) do
                nil
            else
                l_path = JR.call(AbPath.jnew(JR.call(JR.lget(f, :nextFile), :jm_getPath, []), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)), :jm_getPath, [])
                JR.lset(f, :beginIndex, JR.call(JR.call(p_fromDirectoryAbPath, :jm_getPath, []), :jm_length, []))
                if (JR.index_of(l_path, URLGLOBALS.jm_getWebappPath()) < 0) do
                    JR.lset(f, :beginIndex, JR.int32(JR.lget(f, :beginIndex) - JR.call(JR.call(AbPath.jnew(URLGLOBALS.jm_getWebappPath(), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)), :jm_getPath, []), :jm_length, [])))
                end
                l_newPath = JR.str(JR.call(p_toDirectoryAbPath, :jm_toFileSystemString, [])) <> JR.str(JR.substring(l_path, JR.lget(f, :beginIndex)))
                l_toFile = AbFile.jm_createAbFileFromAbPath(AbPath.jnew(l_newPath, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)))
                __MODULE__.jm_copyFile(this, JR.lget(f, :nextFile), l_toFile, p_overwriteNewer, p_overwriteAll)
            end
            jloop_n81113.(jloop_n81113, JR.int32(l_index + 1))
          end
        end
        jloop_n81113.(jloop_n81113, l_start))
    end)
  end


  def jm_copyDirectory(this, p_fromFile, p_to) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Copying Directory from: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_fromFile, :jm_getPath, [])])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [" to: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_to, :jm_getPath, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), FileUtil.jm_getInstance(), "copyDirectory"])
            end
            l_newDirectory = FileUtil.jm_getNewDirectory(p_fromFile)
            l_newDirectoryAbPath = AbPath.jnew(JR.str(JR.call(p_to, :jm_getPath, [])) <> JR.str(JR.get(AbPathData.jm_getInstance(), :SEPARATOR)) <> JR.str(l_newDirectory), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            if !JR.call(JR.get(this, :directory), :jm_create, [l_newDirectoryAbPath]) do
                throw({:jexception, JR.exception("Exception", "Failed to create directory: " <> JR.str(l_newDirectoryAbPath))})
            end
            l_fileArray = FileWrapperUtil.jm_wrapFiles(JR.call(p_fromFile, :jm_listFiles, []))
            l_size = JR.alength(l_fileArray)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILE)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Copying "])
                JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [l_size])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [" files from: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_fromFile, :jm_getPath, [])])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [" to: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_to, :jm_getPath, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), FileUtil.jm_getInstance(), "copyDirectory"])
            end
            JR.lset(f, :file, nil)
            (jloop_n83031 = fn jloop_n83031, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :file, JR.aget(l_fileArray, l_index))
                if JR.call(JR.lget(f, :file), :jm_isFile, []) do
                    __MODULE__.jm_copyFile(this, JR.lget(f, :file), AbFile.jm_createAbFilePathAndName(JR.call(l_newDirectoryAbPath, :jm_toString, []), JR.call(JR.lget(f, :file), :jm_getName, [])))
                else
                    if JR.call(JR.lget(f, :file), :jm_isDirectory, []) do
                    __MODULE__.jm_copyDirectory(this, JR.lget(f, :file), AbFile.jm_createAbFileFromAbPath(l_newDirectoryAbPath))
                else
                    throw({:jexception, JR.exception("Exception", "File Copy Error")})
                end
                end
                jloop_n83031.(jloop_n83031, JR.int32(l_index + 1))
              end
            end
            jloop_n83031.(jloop_n83031, 0))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(JR.get(this, :logConfigTypeFactory), :FILEERROR)]) do
                JR.lset(f, :stringBuffer, StringMaker.jnew())
                JR.call(JR.lget(f, :stringBuffer), :jm_append, ["Error Copying Directory fromFile: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_fromFile, :jm_toString, [])])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [" to: "])
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(p_to, :jm_toString, [])])
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), FileUtil.jm_getInstance(), "copyDirectory", JR.lget(f, :e)])
            end
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end



  def jm_shouldSkip(this, p_file, p_skipFiles) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.alength(p_skipFiles)
        JR.lset(f, :skipFile, nil)
        (jloop_n86770 = fn jloop_n86770, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :skipFile, JR.aget(p_skipFiles, l_index))
            if (JR.call(JR.call(p_file, :jm_getPath, []), :jm_compareTo, [JR.lget(f, :skipFile)]) == 0) do
                throw({:jreturn, true})
            end
            jloop_n86770.(jloop_n86770, JR.int32(l_index + 1))
          end
        end
        jloop_n86770.(jloop_n86770, 0))
        throw({:jreturn, false})
    end)
  end



  def jm_loadFileAsList(this, p_file, p_max, p_byteArray1) when is_integer(p_max) do
    _ = this
    JR.call(FileUtil2.jm_getInstance(), :jm_loadFileAsList, [p_file, p_max, p_byteArray1])
  end
end


