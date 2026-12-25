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

defmodule ConstructorUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_viewAll, 2), do: true
  def jstatic_method?(:jm_view, 2), do: true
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


  def jm_viewAll(p_myClass, p_lineBreak) when (is_binary(p_lineBreak) or is_nil(p_lineBreak)) do
    JR.method(fn ->
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_constructor = JR.call(p_myClass, :jm_getConstructors, [])
        JR.call(l_stringBuffer, :jm_append, ["Constructors: "])
        JR.call(l_stringBuffer, :jm_append, [p_lineBreak])
        (jloop_n66853 = fn jloop_n66853, l_index ->
          if (l_index < JR.alength(l_constructor)) do
            JR.call(l_stringBuffer, :jm_append, [ConstructorUtil.jm_view(JR.aget(l_constructor, l_index), p_lineBreak)])
            jloop_n66853.(jloop_n66853, JR.int32(l_index + 1))
          end
        end
        jloop_n66853.(jloop_n66853, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_view(p_constructor, p_lineBreak) when (is_binary(p_lineBreak) or is_nil(p_lineBreak)) do
    JR.method(fn ->
      _ = nil
        if (p_constructor != nil) do
            l_commonSeps = CommonSeps.jm_getInstance()
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.call(p_constructor, :jm_getName, [])])
            l_classes = JR.call(p_constructor, :jm_getParameterTypes, [])
            (jloop_n67332 = fn jloop_n67332, l_index ->
              if (l_index < JR.alength(l_classes)) do
                JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.aget(l_classes, l_index), :jm_getName, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :COLON)])
                JR.call(l_stringBuffer, :jm_appendint, [l_index])
                jloop_n67332.(jloop_n67332, JR.int32(l_index + 1))
              end
            end
            jloop_n67332.(jloop_n67332, 0))
            JR.call(l_stringBuffer, :jm_append, [p_lineBreak])
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        else
            throw({:jreturn, "Constructor Null"})
        end
    end)
  end
end


