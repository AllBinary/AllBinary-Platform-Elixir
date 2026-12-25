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

defmodule InterfaceUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_viewAll, 2), do: true
  def jstatic_method?(:jm_getClass, 2), do: true
  def jstatic_method?(:jm_isImplemented, 2), do: true
  def jstatic_method?(:jm_isImplementedView, 2), do: true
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
        l_interfaces = JR.call(p_myClass, :jm_getInterfaces, [])
        JR.call(l_stringBuffer, :jm_append, [p_lineBreak])
        JR.call(l_stringBuffer, :jm_append, ["Interfaces: "])
        JR.call(l_stringBuffer, :jm_append, [p_lineBreak])
        (jloop_n66877 = fn jloop_n66877, l_index ->
          if (l_index < JR.alength(l_interfaces)) do
            JR.call(l_stringBuffer, :jm_append, ["Interface: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.aget(l_interfaces, l_index), :jm_getName, [])])
            JR.call(l_stringBuffer, :jm_append, [p_lineBreak])
            jloop_n66877.(jloop_n66877, JR.int32(l_index + 1))
          end
        end
        jloop_n66877.(jloop_n66877, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getClass(p_interfaceName, p_interfaces) when (is_binary(p_interfaceName) or is_nil(p_interfaceName)) do
    JR.method(fn ->
      _ = nil
        if (((p_interfaceName != nil) && (p_interfaces != nil)) && (JR.alength(p_interfaces) > 0)) do
            (jloop_n67248 = fn jloop_n67248, l_index ->
              if (l_index < JR.alength(p_interfaces)) do
                if (JR.call(JR.call(JR.aget(p_interfaces, l_index), :jm_getName, []), :jm_indexOf, [p_interfaceName]) >= 0) do
                    throw({:jreturn, JR.aget(p_interfaces, l_index)})
                end
                jloop_n67248.(jloop_n67248, JR.int32(l_index + 1))
              end
            end
            jloop_n67248.(jloop_n67248, 0))
        end
        throw({:jreturn, nil})
    end)
  end


  def jm_isImplemented(p_className, p_anyType) when (is_binary(p_className) or is_nil(p_className)) do
    JR.method(fn ->
      _ = nil
        l_classes = JR.call(JR.class_name(p_anyType), :jm_getInterfaces, [])
        (jloop_n67866 = fn jloop_n67866, l_index ->
          if (l_index < JR.alength(l_classes)) do
            if (JR.call(JR.call(JR.aget(l_classes, l_index), :jm_getName, []), :jm_indexOf, [p_className]) == 0) do
                throw({:jreturn, true})
            end
            jloop_n67866.(jloop_n67866, JR.int32(l_index + 1))
          end
        end
        jloop_n67866.(jloop_n67866, 0))
        throw({:jreturn, false})
    end)
  end

  def jm_isImplemented(p_clazz, p_anyType) do
    JR.method(fn ->
      _ = nil
        l_classes = JR.call(JR.class_name(p_anyType), :jm_getInterfaces, [])
        (jloop_n67577 = fn jloop_n67577, l_index ->
          if (l_index < JR.alength(l_classes)) do
            if (JR.call(JR.call(p_clazz, :jm_getName, []), :jm_compareTo, [JR.call(JR.aget(l_classes, l_index), :jm_getName, [])]) == 0) do
                throw({:jreturn, true})
            end
            jloop_n67577.(jloop_n67577, JR.int32(l_index + 1))
          end
        end
        jloop_n67577.(jloop_n67577, 0))
        throw({:jreturn, false})
    end)
  end



  def jm_isImplementedView(p_clazz, p_anyType) do
    JR.method(fn ->
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_classes = JR.call(JR.class_name(p_anyType), :jm_getInterfaces, [])
        JR.call(l_stringBuffer, :jm_append, ["isImplementedView: \n"])
        (jloop_n68220 = fn jloop_n68220, l_index ->
          if (l_index < JR.alength(l_classes)) do
            JR.call(l_stringBuffer, :jm_append, [JR.call(p_clazz, :jm_getName, [])])
            JR.call(l_stringBuffer, :jm_append, [" should be = "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.aget(l_classes, l_index), :jm_getName, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.aget(l_classes, l_index), :jm_getName, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
            jloop_n68220.(jloop_n68220, JR.int32(l_index + 1))
          end
        end
        jloop_n68220.(jloop_n68220, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


