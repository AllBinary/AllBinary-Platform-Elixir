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
# package org.allbinary.logic.io.file.zip

defmodule ZipFileUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ZipFileUtil.jnew()) end)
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
    ZipFileUtil.jstatic_instance()
  end


  def jm_create(this, p_outFilename, p_fileBasicArrayList) when (is_binary(p_outFilename) or is_nil(p_outFilename)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_zipFile = AbFile.jm_createAbFile(p_outFilename)
            if JR.call(l_zipFile, :jm_exists, []) do
                JR.call(l_zipFile, :jm_delete, [])
            end
            JR.call(l_zipFile, :jm_createNewFile, [])
            l_outputStream = ZipOutputStream.jnew(AbFileOutputStream.jm_createFromAbFile(l_zipFile))
            l_streamUtil = StreamUtil.jm_getInstance()
            l_stringBuffer = StringMaker.jnew()
            l_byteArray = JR.anew(16384, 0, "B")
            JR.lset(f, :fileInputStream, nil)
            l_size = JR.call(p_fileBasicArrayList, :jm_size, [])
            JR.lset(f, :current, 0)
            (jloop_n72509 = fn jloop_n72509, l_i ->
              if (l_i < l_size) do
                l_file = JR.call(p_fileBasicArrayList, :jm_get, [l_i])
                if JR.call(l_file, :jm_isDirectory, []) do
                    nil
                else
                    if JR.call(l_file, :jm_isFile, []) do
                    JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                    JR.call(l_stringBuffer, :jm_appendint, [JR.lget(f, :current)])
                    JR.call(l_stringBuffer, :jm_append, [" Creating Zip File Entry: "])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(l_file, :jm_getPath, [])])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "create()"])
                    try do
                        JR.lset(f, :fileInputStream, AbFileInputStream.jm_createFromAbFile(l_file))
                        JR.call(l_outputStream, :jm_putNextEntry, [ZipEntry.jnew(JR.call(l_file, :jm_getPath, []))])
                        JR.call(l_streamUtil, :jm_get, [JR.lget(f, :fileInputStream), l_outputStream, l_byteArray])
                        JR.call(l_outputStream, :jm_closeEntry, [])
                        JR.call(l_streamUtil, :jm_close, [JR.lget(f, :fileInputStream)])
                    catch
                        jkind, jreason ->
                            jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                            cond do
                                JR.exception_is(jexception, "Exception", J.Exception) ->
                                    JR.lset(f, :e, jexception)
                        JR.call(JR.get(this, :logUtil), :jm_putF, ["Skipping File (Probably Local): " <> JR.str(JR.call(l_file, :jm_getPath, [])), this, "create()"])
                                true -> throw({:jexception, jexception})
                            end
                    end
                end
                end
                JR.lpostinc(f, :current, 1, :int32)
                jloop_n72509.(jloop_n72509, JR.int32(l_i + 1))
              end
            end
            jloop_n72509.(jloop_n72509, 0))
            JR.call(l_streamUtil, :jm_close, [l_outputStream])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "create", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_unzip(this, p_path, p_zipFile, p_fileName) when (is_binary(p_path) or is_nil(p_path)) and (is_binary(p_fileName) or is_nil(p_fileName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_buffer = JR.anew(16384, 0, "B")
        JR.lset(f, :inputStream, nil)
        try do
            JR.lset(f, :inputStream, ZipInputStream.jnew(AbFileInputStream.jm_createFromAbFile(p_zipFile)))
            JR.lset(f, :zipEntry, nil)
            l_stringBuffer = StringMaker.jnew()
            l_fileUtil = FileUtil.jm_getInstance()
            JR.jwhile(fn -> ((JR.lset(f, :zipEntry, JR.call(JR.lget(f, :inputStream), :jm_getNextEntry, []))) != nil) end, fn ->
                l_entryName = JR.call(JR.lget(f, :zipEntry), :jm_getName, [])
                if JR.call(JR.lget(f, :zipEntry), :jm_isDirectory, []) do
                    nil
                else
                    l_entryFile = AbFile.jm_createAbFile(JR.str(p_path) <> JR.str(l_entryName))
                    JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                    JR.call(l_stringBuffer, :jm_append, ["ZipEntry Name: "])
                    JR.call(l_stringBuffer, :jm_append, [l_entryName])
                    JR.call(l_stringBuffer, :jm_append, [" isFile: "])
                    JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(l_entryFile, :jm_isFile, [])])
                    JR.call(l_stringBuffer, :jm_append, [" isDirectory: "])
                    JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(l_entryFile, :jm_isDirectory, [])])
                    JR.call(l_stringBuffer, :jm_append, [" getParent: "])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(l_entryFile, :jm_getParent, [])])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "unzip"])
                    l_dataOutputStream = JR.call(DataOutputStreamFactory.jm_getInstance(), :jm_getInstanceForAbFile, [l_entryFile])
                    JR.call(l_fileUtil, :jm_write, [JR.lget(f, :inputStream), l_dataOutputStream, l_buffer])
                end
                JR.call(JR.lget(f, :inputStream), :jm_closeEntry, [])
            end)
        after
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.lget(f, :inputStream)])
        end
    end)
  end
end


