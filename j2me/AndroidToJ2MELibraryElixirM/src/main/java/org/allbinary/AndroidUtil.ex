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
# package org.allbinary

defmodule AndroidUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_isMemoryRestrictive, 0), do: true
  def jstatic_method?(:jm_isAndroid, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_ACTIVITY(), do: JR.static_get(__MODULE__, :NULL_ACTIVITY, fn -> nil end)
  def jstatic_set_NULL_ACTIVITY(value), do: JR.static_put(__MODULE__, :NULL_ACTIVITY, value)
def jstatic_version(), do: JR.static_get(__MODULE__, :version, fn -> 0 end)
  def jstatic_set_version(value), do: JR.static_put(__MODULE__, :version, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_ACTIVITY, fn -> jstatic_set_NULL_ACTIVITY(Activity.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :version, fn -> jstatic_set_version(JR.parse_integer(JR.get(Build.jstatic_VERSION(), :SDK), 10, 32)) end)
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_isMemoryRestrictive() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (AndroidUtil.jstatic_version() < 30) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_isAndroid() do
    JR.class_init(__MODULE__)
    true
  end
end


