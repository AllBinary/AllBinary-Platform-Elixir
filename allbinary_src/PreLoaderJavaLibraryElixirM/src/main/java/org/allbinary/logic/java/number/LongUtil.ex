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
# package org.allbinary.logic.java.number

defmodule LongUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_fillIn, 1), do: true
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


  def jm_fillIn(p_end) when (is_binary(p_end) or is_nil(p_end)) do
    JR.method(fn ->
      _ = nil
        l_frameStringBuffer = StringMaker.jnew()
        if (JR.call(l_frameStringBuffer, :jm_length, []) < LongData.jstatic_MAX_LONG_LENGTH()) do
            l_commonPhoneStrings = CommonPhoneStrings.jm_getInstance()
            l_size = JR.int32(LongData.jstatic_MAX_LONG_LENGTH() - JR.call(l_frameStringBuffer, :jm_length, []))
            (jloop_n66437 = fn jloop_n66437, l_index ->
              if (l_index < l_size) do
                JR.call(l_frameStringBuffer, :jm_append, [JR.get(l_commonPhoneStrings, :ZERO)])
                jloop_n66437.(jloop_n66437, JR.int32(l_index + 1))
              end
            end
            jloop_n66437.(jloop_n66437, 0))
        end
        JR.call(l_frameStringBuffer, :jm_append, [p_end])
        throw({:jreturn, JR.call(l_frameStringBuffer, :jm_toString, [])})
    end)
  end
end


