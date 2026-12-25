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
# package org.allbinary.logic.java.anyType

defmodule ParamsUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_viewParams, 1), do: true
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


  def jm_viewParams(p_params) do
    JR.method(fn ->
      _ = nil
        if (p_params != nil) do
            l_stringBuffer = StringMaker.jnew()
            (jloop_n66559 = fn jloop_n66559, l_index ->
              if (l_index < JR.alength(p_params)) do
                JR.call(l_stringBuffer, :jm_append, [" "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.aget(p_params, l_index), :jm_getName, [])])
                jloop_n66559.(jloop_n66559, JR.int32(l_index + 1))
              end
            end
            jloop_n66559.(jloop_n66559, 0))
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        else
            throw({:jreturn, "Params Null"})
        end
    end)
  end
end


