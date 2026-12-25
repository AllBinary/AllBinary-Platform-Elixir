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
# package org.allbinary.logic.system.security.crypt

defmodule DatabaseEncoder do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_encode, 1), do: true
  def jstatic_method?(:jm_decode, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jm_encode(p_value) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        try do
            l_array = p_value
            l_stringBuffer = StringMaker.jnew()
            (jloop_n69152 = fn jloop_n69152, l_index ->
              if (l_index < JR.alength(l_array)) do
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.aget(l_array, l_index), :jm_toString, [])])
                if (l_index < JR.int32(JR.alength(l_array) - 1)) do
                    JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
                end
                jloop_n69152.(jloop_n69152, JR.int32(l_index + 1))
              end
            end
            jloop_n69152.(jloop_n69152, 0))
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            PreLogUtil.jm_putOE(JR.get(l_commonStrings, :EXCEPTION), "DatabaseEncoder", "decode", JR.lget(f, :e))
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_decode(p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        try do
            l_tokenizer = Tokenizer.jnew(JR.get(CommonSeps.jm_getInstance(), :SPACE))
            l_vector = JR.call(l_tokenizer, :jm_getTokensFromString, [p_value, BasicArrayListD.jnew()])
            l_size = JR.call(l_vector, :jm_size, [])
            l_decode = JR.anew(l_size, 0, "B")
            JR.lset(f, :byteOfData, nil)
            (jloop_n69935 = fn jloop_n69935, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :byteOfData, JR.aget(JR.get(l_vector, :objectArray), l_index))
                JR.aset(l_decode, l_index, J.Byte.jm_parseByte(JR.lget(f, :byteOfData)))
                jloop_n69935.(jloop_n69935, JR.int32(l_index + 1))
              end
            end
            jloop_n69935.(jloop_n69935, 0))
            throw({:jreturn, l_decode})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            PreLogUtil.jm_putSE(JR.get(l_commonStrings, :EXCEPTION), "DatabaseEncoder", "decode", JR.lget(f, :e))
            throw({:jreturn, JR.get(NullUtil.jm_getInstance(), :NULL_BYTE_ARRAY)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


