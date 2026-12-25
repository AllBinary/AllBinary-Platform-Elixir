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
# package org.allbinary.logic.communication.http

defmodule AcceptableResponse do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jnew(p_candidate, p_tagName, p_index) when (is_binary(p_candidate) or is_nil(p_candidate)) and (is_binary(p_tagName) or is_nil(p_tagName)) and is_integer(p_index) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_candidate, p_tagName, p_index)
    this
  end

  def jinit(this, p_candidate, p_tagName, p_index) when (is_binary(p_candidate) or is_nil(p_candidate)) and (is_binary(p_tagName) or is_nil(p_tagName)) and is_integer(p_index) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [p_tagName, this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        l_acceptableResponseUtil = AcceptableResponseUtil.jm_getInstance()
        JR.call(JR.get(l_acceptableResponseUtil, :candidateVector), :jm_addAt, [p_index, p_candidate])
        JR.call(JR.get(l_acceptableResponseUtil, :tagNameVector), :jm_addAt, [p_index, p_tagName])
    end)
  end
end


