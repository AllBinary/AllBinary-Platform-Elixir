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
# package org.allbinary.logic.java.anyType.clazz

defmodule ClassUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_viewAll, 2), do: true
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


  def jm_viewAll(p_anyType, p_lineBreak) when (is_binary(p_lineBreak) or is_nil(p_lineBreak)) do
    cond do
      JR.instance_of(p_anyType, Class) -> jm_viewAll__LClass_2LString_2(p_anyType, p_lineBreak)
      true -> jm_viewAll__LAny_2LString_2(p_anyType, p_lineBreak)
    end
  end

  # Java overload viewAll(Class myClass, String lineBreak) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_viewAll__LAny_2LString_2(p_anyType, p_lineBreak) when (is_binary(p_lineBreak) or is_nil(p_lineBreak)) do
    JR.method(fn ->
      _ = nil
        if (p_anyType != nil) do
            throw({:jreturn, ClassUtil.jm_viewAll(JR.class_name(p_anyType), p_lineBreak)})
        else
            throw({:jreturn, "Object Null"})
        end
    end)
  end

  def jm_viewAll__LClass_2LString_2(p_myClass, p_lineBreak) when (is_binary(p_lineBreak) or is_nil(p_lineBreak)) do
    JR.method(fn ->
      _ = nil
        if (p_myClass != nil) do
            l_stringBuffer = StringMaker.jnew()
            l_classes = JR.call(p_myClass, :jm_getClasses, [])
            JR.call(l_stringBuffer, :jm_append, [p_lineBreak])
            JR.call(l_stringBuffer, :jm_append, ["Class: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(p_myClass, :jm_getName, [])])
            JR.call(l_stringBuffer, :jm_append, [" uses "])
            JR.call(l_stringBuffer, :jm_appendint, [JR.alength(l_classes)])
            JR.call(l_stringBuffer, :jm_append, [" other classes"])
            JR.call(l_stringBuffer, :jm_append, [p_lineBreak])
            JR.call(l_stringBuffer, :jm_append, [p_lineBreak])
            JR.call(l_stringBuffer, :jm_append, ["Classes: "])
            JR.call(l_stringBuffer, :jm_append, [p_lineBreak])
            (jloop_n67274 = fn jloop_n67274, l_index ->
              if (l_index < JR.alength(l_classes)) do
                JR.call(l_stringBuffer, :jm_append, ["Class: "])
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.aget(l_classes, l_index), :jm_getName, [])])
                JR.call(l_stringBuffer, :jm_append, [p_lineBreak])
                jloop_n67274.(jloop_n67274, JR.int32(l_index + 1))
              end
            end
            jloop_n67274.(jloop_n67274, 0))
            JR.call(l_stringBuffer, :jm_append, [InterfaceUtil.jm_viewAll(p_myClass, p_lineBreak)])
            JR.call(l_stringBuffer, :jm_append, [p_lineBreak])
            JR.call(l_stringBuffer, :jm_append, [ConstructorUtil.jm_viewAll(p_myClass, p_lineBreak)])
            JR.call(l_stringBuffer, :jm_append, [p_lineBreak])
            JR.call(l_stringBuffer, :jm_append, [MethodUtil.jm_viewAll(p_myClass, p_lineBreak)])
            throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
        else
            throw({:jreturn, "Class Null"})
        end
    end)
  end

end


