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
# package org.allbinary.logic.java.bool

defmodule BooleanFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BooleanFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :TRUE, nil)
    JR.put(this, :FALSE, nil)
    JR.put(this, :TRUE_STRING, nil)
    JR.put(this, :FALSE_STRING, nil)
    JR.put(this, :YES, nil)
    JR.put(this, :NO, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :TRUE, true)
        JR.rput(this, :FALSE, false)
        JR.rput(this, :TRUE_STRING, JR.call(JR.get(this, :TRUE), :jm_toString, []))
        JR.rput(this, :FALSE_STRING, JR.call(JR.get(this, :FALSE), :jm_toString, []))
        JR.rput(this, :YES, "yes")
        JR.rput(this, :NO, "no")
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    BooleanFactory.jstatic_instance()
  end


  def jm_toStringb(this, p_bool) when is_boolean(p_bool) do
    JR.method(fn ->
      _ = this
      _ = nil
        if p_bool do
            throw({:jreturn, JR.get(this, :TRUE_STRING)})
        else
            throw({:jreturn, JR.get(this, :FALSE_STRING)})
        end
    end)
  end
end


