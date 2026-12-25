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

defmodule UniqueTokens do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getWhithoutDashesAndSkipNumberOnlyTokens), do: BasicArrayList
  def jparam_type(:jm_numberOnly), do: String
  def jparam_type(:jm_isSpecialCharacter), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :specialCharacters, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :specialCharacters, BasicArrayListD.jnew())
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
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["!"])
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["@"])
        JR.call(JR.get(this, :specialCharacters), :jm_add, [JR.get(CommonPhoneStrings.jm_getInstance(), :POUND)])
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["$"])
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["%"])
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["^"])
        JR.call(JR.get(this, :specialCharacters), :jm_add, [JR.get(CommonSeps.jm_getInstance(), :AMPERSAND)])
        JR.call(JR.get(this, :specialCharacters), :jm_add, [JR.get(CommonPhoneStrings.jm_getInstance(), :STAR)])
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["("])
        JR.call(JR.get(this, :specialCharacters), :jm_add, [")"])
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["-"])
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["_"])
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["+"])
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["="])
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["\\"])
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["|"])
        JR.call(JR.get(this, :specialCharacters), :jm_add, [JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP)])
        JR.call(JR.get(this, :specialCharacters), :jm_add, [","])
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["<"])
        JR.call(JR.get(this, :specialCharacters), :jm_add, [">"])
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["?"])
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["/"])
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["~"])
        JR.call(JR.get(this, :specialCharacters), :jm_add, ["`"])
    end)
  end


  def jm_getWhithoutDashesAndSkipNumberOnlyTokens(this, p_stringVector) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_hashSet = J.HashSet.jnew()
            JR.lset(f, :index, 0)
            l_commonSeps = CommonSeps.jm_getInstance()
            JR.jwhile(fn -> (JR.lget(f, :index) < JR.call(p_stringVector, :jm_size, [])) end, fn ->
                l_keywords = JR.call(p_stringVector, :jm_get, [JR.lget(f, :index)])
                l_tokenizer = Tokenizer.jnew(JR.get(l_commonSeps, :COMMA))
                l_keywordVector = JR.call(l_tokenizer, :jm_getTokensFromString, [l_keywords, BasicArrayListD.jnew()])
                (jloop_n70027 = fn jloop_n70027, l_forIndex ->
                  if (l_forIndex < JR.call(l_keywordVector, :jm_size, [])) do
                    JR.lset(f, :cleanString, JR.call(l_keywordVector, :jm_get, [l_forIndex]))
                    JR.lset(f, :cleanString, String.trim(JR.lget(f, :cleanString)))
                    if (JR.index_of(JR.lget(f, :cleanString), ?-) != -1) do
                        JR.lset(f, :cleanString, JR.call(Replace.jnew("-", JR.get(l_commonSeps, :SPACE)), :jm_all, [JR.lget(f, :cleanString)]))
                    end
                    JR.call(l_hashSet, :jm_add, [JR.lget(f, :cleanString)])
                    if (JR.index_of(JR.lget(f, :cleanString), ?\s) != -1) do
                        l_spaceTokenizer = Tokenizer.jnew(JR.get(l_commonSeps, :SPACE))
                        l_subKeywordVector = JR.call(l_spaceTokenizer, :jm_getTokensFromString, [JR.lget(f, :cleanString), BasicArrayListD.jnew()])
                        (jloop_n70446 = fn jloop_n70446, l_spaceIndex ->
                          if (l_spaceIndex < JR.call(l_subKeywordVector, :jm_size, [])) do
                            l_subCleanString = JR.call(l_subKeywordVector, :jm_get, [l_spaceIndex])
                            if (!__MODULE__.jm_isSpecialCharacter(this, l_subCleanString) && !__MODULE__.jm_numberOnly(this, l_subCleanString)) do
                                JR.call(l_hashSet, :jm_add, [l_subCleanString])
                            end
                            jloop_n70446.(jloop_n70446, JR.int32(l_spaceIndex + 1))
                          end
                        end
                        jloop_n70446.(jloop_n70446, 0))
                    end
                    jloop_n70027.(jloop_n70027, JR.int32(l_forIndex + 1))
                  end
                end
                jloop_n70027.(jloop_n70027, 0))
                JR.lpostinc(f, :index, 1, :int32)
            end)
            throw({:jreturn, l_hashSet})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.lget(f, :e)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_numberOnly(this, p_subCleaningString) when (is_binary(p_subCleaningString) or is_nil(p_subCleaningString)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.parse_integer(p_subCleaningString, 10, 32)
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "NumberFormatException", J.NumberFormatException) ->
                        JR.lset(f, :e, jexception)
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isSpecialCharacter(this, p_subCleaningString) when (is_binary(p_subCleaningString) or is_nil(p_subCleaningString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n71076 = fn jloop_n71076, l_index ->
          if (l_index < JR.call(JR.get(this, :specialCharacters), :jm_size, [])) do
            if (JR.call(p_subCleaningString, :jm_compareTo, [JR.call(JR.get(this, :specialCharacters), :jm_get, [l_index])]) == 0) do
                throw({:jreturn, true})
            end
            jloop_n71076.(jloop_n71076, JR.int32(l_index + 1))
          end
        end
        jloop_n71076.(jloop_n71076, 0))
        throw({:jreturn, false})
    end)
  end
end


