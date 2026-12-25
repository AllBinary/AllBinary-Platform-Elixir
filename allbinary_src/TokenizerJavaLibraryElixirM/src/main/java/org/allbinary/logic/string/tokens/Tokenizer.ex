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
# package org.allbinary.logic.string.tokens

defmodule Tokenizer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setSep), do: String
  def jparam_type(:jm_setEndSep), do: String
  def jparam_type(:jm_getInsideSep), do: String
  def jparam_type(:jm_getTokens), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :sep, nil)
    JR.put(this, :endSep, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :endSep, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
    nil
  end


  def jnew(p_sep) when (is_binary(p_sep) or is_nil(p_sep)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_sep)
    this
  end

  def jinit(this, p_sep) when (is_binary(p_sep) or is_nil(p_sep)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if (JR.call(TsUtil.jm_getInstance(), :jm_compareTo, [p_sep, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]) == 0) do
            throw({:jexception, JR.exception("Exception", "Sep provided is not valid")})
        end
        JR.rput(this, :sep, p_sep)
    end)
  end


  def jm_setSep(this, p_sep) when (is_binary(p_sep) or is_nil(p_sep)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :sep, p_sep)
    end)
  end


  def jm_setEndSep(this, p_endSep) when (is_binary(p_endSep) or is_nil(p_endSep)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :endSep, p_endSep)
    end)
  end


  def jm_getInsideSep(this, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_tokenList = BasicArrayListD.jnew()
        JR.lset(f, :index, 0)
        l_size = JR.string_length(p_string)
        JR.jwhile(fn -> (JR.lget(f, :index) < l_size) end, fn ->
            JR.lset(f, :index, JR.index_of(p_string, JR.get(this, :sep)))
            if (JR.lget(f, :index) != -1) do
                l_end = JR.index_of(p_string, JR.get(this, :endSep))
                if (l_end != -1) do
                    JR.call(l_tokenList, :jm_add, [JR.substring(p_string, JR.int32(JR.lget(f, :index) + JR.string_length(JR.get(this, :sep))), JR.int32(l_end - (JR.int32(JR.string_length(JR.get(this, :endSep)) - 1))))])
                    JR.lset(f, :index, JR.int32(l_end + JR.string_length(JR.get(this, :endSep))))
                else
                    nil
                end
            else
                throw(:jbreak)
            end
        end)
        throw({:jreturn, l_tokenList})
    end)
  end


  def jm_getTokensFromString(this, p_string, p_tokenVector) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, 0)
        JR.lset(f, :end, 0)
        JR.jwhile(fn -> (JR.lget(f, :index) < JR.string_length(p_string)) end, fn ->
            JR.lset(f, :end, JR.index_of(p_string, JR.get(this, :sep)))
            if (JR.lget(f, :end) != -1) do
                JR.call(p_tokenVector, :jm_add, [JR.substring(p_string, JR.lget(f, :index), JR.lget(f, :end))])
                JR.lset(f, :index, JR.int32(JR.lget(f, :end) + JR.string_length(JR.get(this, :sep))))
            else
                JR.call(p_tokenVector, :jm_add, [JR.substring(p_string, JR.lget(f, :index), JR.string_length(p_string))])
                throw(:jbreak)
            end
        end)
        throw({:jreturn, p_tokenVector})
    end)
  end


  def jm_getTokens(this, p_stringVector) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_tokenHashtable = JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, [])
        JR.lset(f, :string, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.lset(f, :end, 0)
        l_size = JR.call(p_stringVector, :jm_size, [])
        (jloop_n70928 = fn jloop_n70928, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :string, JR.aget(JR.get(p_stringVector, :objectArray), l_index))
            JR.lset(f, :end, JR.index_of(JR.lget(f, :string), JR.get(this, :sep)))
            if (JR.lget(f, :end) >= 0) do
                JR.call(l_tokenHashtable, :jm_put, [JR.substring(JR.lget(f, :string), 0, JR.lget(f, :end)), JR.substring(JR.lget(f, :string), JR.int32(JR.lget(f, :end) + 1), JR.string_length(JR.lget(f, :string)))])
            end
            jloop_n70928.(jloop_n70928, JR.int32(l_index + 1))
          end
        end
        jloop_n70928.(jloop_n70928, 0))
        throw({:jreturn, l_tokenHashtable})
    end)
  end
end


