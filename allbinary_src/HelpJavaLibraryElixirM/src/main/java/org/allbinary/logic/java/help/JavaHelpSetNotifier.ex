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
# package org.allbinary.logic.java.help

defmodule JavaHelpSetNotifier do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_get, 0), do: true
  def jstatic_method?(:jm_isNotified, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_vector(), do: JR.static_get(__MODULE__, :vector, fn -> nil end)
  def jstatic_set_vector(value), do: JR.static_put(__MODULE__, :vector, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :vector, fn -> jstatic_set_vector(BasicArrayListD.jnew()) end)
    end)
    nil
  end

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


  def jm_get() do
    JR.class_init(__MODULE__)
    JavaHelpSetNotifier.jstatic_vector()
  end


  def jm_isNotified(p_helpSet) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        JR.lset(f, :isNotified, false)
        l_url = JR.call(p_helpSet, :jm_getHelpSetURL, [])
        l_size = JR.call(JavaHelpSetNotifier.jstatic_vector(), :jm_size, [])
        l_urlArray = JR.call(JavaHelpSetNotifier.jstatic_vector(), :jm_toArray, [])
        (jloop_n67198 = fn jloop_n67198, l_i ->
          if (l_i < l_size) do
            l_nextURL = JR.aget(l_urlArray, l_i)
            if (JR.call(JR.call(l_url, :jm_toString, []), :jm_compareTo, [JR.call(l_nextURL, :jm_toString, [])]) == 0) do
                JR.lset(f, :isNotified, true)
            end
            jloop_n67198.(jloop_n67198, JR.int32(l_i + 1))
          end
        end
        jloop_n67198.(jloop_n67198, 0))
        JR.call(JavaHelpSetNotifier.jstatic_vector(), :jm_add, [l_url])
        throw({:jreturn, JR.lget(f, :isNotified)})
    end)
  end
end


