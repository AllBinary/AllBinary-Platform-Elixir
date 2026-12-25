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
# package org.allbinary.logic.string

defmodule SpecialCharacterUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getHashMap, 0), do: true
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getHashMap() do
    JR.method(fn ->
      _ = nil
        l_commonSeps = CommonSeps.jm_getInstance()
        l_commonPhoneStrings = CommonPhoneStrings.jm_getInstance()
        l_stringUtil = StringUtil.jm_getInstance()
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, ["!", JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, ["@", JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, [JR.get(l_commonPhoneStrings, :POUND), JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, ["$", JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, ["%", JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, ["^", JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, [JR.get(l_commonSeps, :AMPERSAND), JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, [JR.get(l_commonPhoneStrings, :STAR), JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, [JR.get(l_commonSeps, :PARENTHESIS_OPEN), JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, [JR.get(l_commonSeps, :PARENTHESIS_CLOSE), JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, [JR.get(l_commonSeps, :DASH), JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, [JR.get(l_commonSeps, :UNDERSCORE), JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, [JR.get(MathData.jm_getInstance(), :PLUS), JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, [JR.get(l_commonSeps, :EQUALS), JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, ["\\", JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, ["|", JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, [JR.get(AbPathData.jm_getInstance(), :EXTENSION_SEP), JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, [",", JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, ["<", JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, [">", JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, ["?", JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, [JR.get(AbPathData.jm_getInstance(), :SEPARATOR), JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, ["~", JR.get(l_stringUtil, :EMPTY_STRING)])
        JR.call(l_hashMap, :jm_put, ["`", JR.get(l_stringUtil, :EMPTY_STRING)])
        throw({:jreturn, l_hashMap})
    end)
  end
end


