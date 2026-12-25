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
# package org.allbinary.data.generator

defmodule UniqueIdGenerator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [IdGeneratorInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_EXT(), do: ".unq"
  def jstatic_set_EXT(value), do: JR.static_put(__MODULE__, :EXT, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :newFile, nil)
    JR.put(this, :id, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        JR.put(this, :id, 0)
    nil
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


  def jm_initialize(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :newFile), :jm_createNewFile, [])
            l_idData = JR.call(DataOutputStreamFactory.jm_getInstance(), :jm_getInstanceForAbFile, [JR.get(this, :newFile)])
            JR.call(l_idData, :jm_writeLong, [p_value])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :IDLOGGING)]) do
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "initialize", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setFile(this, p_filePathName, p_name) when (is_binary(p_filePathName) or is_nil(p_filePathName)) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :newFile, AbFile.jm_createAbFile(p_filePathName))
    end)
  end


  def jm_getNext(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :idData, nil)
        JR.lset(f, :idOutData, nil)
        try do
            l_idFile = AbFileInputStream.jm_createFromAbFile(JR.get(this, :newFile))
            JR.lset(f, :idData, AbDataInputStream.jnew(l_idFile))
            JR.put(this, :id, JR.call(JR.lget(f, :idData), :jm_readLong, []))
            l_idOutFile = AbFileOutputStream.jm_createFromAbFile(JR.get(this, :newFile))
            JR.lset(f, :idOutData, AbDataOutputStream.jnew(l_idOutFile))
            JR.call(JR.lget(f, :idOutData), :jm_writeLong, [JR.int64(JR.get(this, :id) + 1)])
            l_idLong = JR.get(this, :id)
            throw({:jreturn, JR.call(l_idLong, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if JR.call(LogConfigTypes.jstatic_LOGGING(), :jm_contains, [JR.get(LogConfigTypeFactory.jm_getInstance(), :IDLOGGING)]) do
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "getNext", JR.lget(f, :e)])
            end
            throw({:jreturn, "Error"})
                    true -> throw({:jexception, jexception})
                end
        after
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.lget(f, :idData)])
            JR.call(StreamUtil.jm_getInstance(), :jm_close, [JR.lget(f, :idOutData)])
        end
    end)
  end
end


