# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

defmodule SimpleFileUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_nullOutputStream, 0), do: true
  def jstatic_method?(:jm_nullWriter, 0), do: true
  def jstatic_method?(:jm_nullReader, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> SimpleFileUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :NULL_WRITER, nil)
    JR.put(this, :NULL_READER, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :streamUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :NULL_WRITER, SimpleFileUtil.jm_nullWriter())
        JR.put(this, :NULL_READER, SimpleFileUtil.jm_nullReader())
        JR.put(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.put(this, :nullUtil, NullUtil.jm_getInstance())
        JR.put(this, :streamUtil, StreamUtil.jm_getInstance())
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
    SimpleFileUtil.jstatic_instance()
  end


  def jm_nullOutputStream() do
    NullOutputStream.jstatic_NULL_OUTPUT_STREAM()
  end


  def jm_nullWriter() do
    NullWriter.jstatic_NULL_WRITER()
  end


  def jm_nullReader() do
    NullReader.jstatic_NULL_READER()
  end


  def jm_loadFileAsList(this, p_inputStream, p_max, p_byteArray1) when is_integer(p_max) do
    _ = this
    JR.call(this, :jm_loadFileAsListReturnLine, [p_inputStream, p_max, p_byteArray1, 0])
  end


  def jm_loadFileAsListReturnLine(this, p_inputStream, p_max, p_byteArray1, p_includeReturnLine) when is_integer(p_max) and is_integer(p_includeReturnLine) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringList = BasicArrayListD.jnew()
        if (p_inputStream == nil) do
            throw({:jreturn, l_stringList})
        end
        JR.lset(f, :byteArray, JR.get(JR.get(this, :nullUtil), :NULL_BYTE_ARRAY))
        try do
            l_outputStream2 = J.ByteArrayOutputStream.jnew(p_max)
            JR.lset(f, :byteArray, JR.call(JR.get(this, :streamUtil), :jm_getByteArray, [p_inputStream, l_outputStream2, p_byteArray1]))
            JR.call(JR.get(this, :streamUtil), :jm_close, [p_inputStream])
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :streamUtil), :jm_close, [p_inputStream])
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :ADD), JR.lget(f, :e)])
        end
        if (JR.lget(f, :byteArray) == nil) do
            throw({:jreturn, l_stringList})
        end
        l_size = JR.alength(JR.lget(f, :byteArray))
        JR.lset(f, :index, 0)
        JR.lset(f, :startIndex, 0)
        JR.lset(f, :returnLine, 0)
        JR.jwhile(fn -> (JR.lget(f, :index) < l_size) end, fn ->
            JR.lset(f, :startIndex, JR.lget(f, :index))
            JR.jwhile(fn -> ((JR.lget(f, :index) < JR.int32(l_size - 1)) && (JR.aget(JR.lget(f, :byteArray), JR.lget(f, :index)) != JR.int8(?\n))) end, fn ->
                JR.lpostinc(f, :index, 1)
            end)
            if (p_includeReturnLine == 0) do
                if ((JR.lget(f, :index) > 0) && (JR.aget(JR.lget(f, :byteArray), JR.int32(JR.lget(f, :index) - 1)) == JR.int8(?\r))) do
                    JR.lset(f, :returnLine, 1)
                else
                    JR.lset(f, :returnLine, 0)
                end
            end
            l_s = JR.from_chars(JR.lget(f, :byteArray), JR.lget(f, :startIndex), (JR.int32(JR.int32(JR.int32(JR.lget(f, :index) + p_includeReturnLine) - JR.lget(f, :returnLine)) - JR.lget(f, :startIndex))))
            JR.call(l_stringList, :jm_add, [l_s])
            JR.lpostinc(f, :index, 1)
        end)
        throw({:jreturn, l_stringList})
    end)
  end


  def jm_createStringFromArrayOfStrings(this, p_stringArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringMaker = StringMaker.jnew()
        l_size = JR.alength(p_stringArray)
        (jloop_n68025 = fn jloop_n68025, l_index ->
          if (l_index < l_size) do
            JR.call(l_stringMaker, :jm_append, [JR.aget(p_stringArray, l_index)])
            jloop_n68025.(jloop_n68025, JR.int32(l_index + 1))
          end
        end
        jloop_n68025.(jloop_n68025, 0))
        throw({:jreturn, JR.call(l_stringMaker, :jm_toString, [])})
    end)
  end
end


