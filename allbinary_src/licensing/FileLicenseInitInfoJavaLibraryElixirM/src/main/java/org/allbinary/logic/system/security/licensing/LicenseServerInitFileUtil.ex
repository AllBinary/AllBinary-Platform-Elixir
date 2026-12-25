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
# package org.allbinary.logic.system.security.licensing

defmodule LicenseServerInitFileUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :NULL_OUTPUT_STREAM, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :NULL_OUTPUT_STREAM, SimpleFileUtil.jm_nullOutputStream())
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


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_filePath = JR.get(LicenseInitInfoUtil.jm_getInstance(), :INITFILENAME)
            JR.call(LicenseInitInfoUtil.jm_getInstance(), :jm_setFilePath, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)])
            if JR.call(FileFactory.jm_getInstance(), :jm_isFile, [l_filePath]) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Using Existing License File", this, JR.get(JR.get(this, :commonStrings), :INIT)])
            else
                __MODULE__.jm_write(this)
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :INIT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_write(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :fileOutputStream, JR.get(this, :NULL_OUTPUT_STREAM))
        try do
            l_resourceUtil = ResourceUtil.jm_getInstance()
            l_filePath = JR.get(LicenseInitInfoUtil.jm_getInstance(), :INITFILENAME)
            l_inputStream = JR.call(l_resourceUtil, :jm_getResourceAsStream, [l_filePath])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Writing Default License File", this, JR.get(JR.get(this, :commonStrings), :INIT)])
            l_fileStreamFactory = FileStreamFactory.jm_getInstance()
            JR.lset(f, :fileOutputStream, JR.call(l_fileStreamFactory, :jm_getFileOutputStreamInstance, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_filePath]))
            JR.lset(f, :b, 0)
            JR.lset(f, :index, 0)
            JR.jwhile(fn -> true end, fn ->
                JR.lset(f, :b, JR.call(l_inputStream, :jm_read, []))
                if (JR.lget(f, :b) == -1) do
                    throw(:jbreak)
                end
                JR.call(JR.lget(f, :fileOutputStream), :jm_write, [JR.lget(f, :b)])
                JR.lpostinc(f, :index, 1, :int32)
            end)
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Wrote Bytes: " <> JR.str(JR.lget(f, :index)), this, JR.get(JR.get(this, :commonStrings), :INIT)])
            JR.call(JR.lget(f, :fileOutputStream), :jm_flush, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :INIT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        after
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.lget(f, :fileOutputStream)])
        end
    end)
  end
end


