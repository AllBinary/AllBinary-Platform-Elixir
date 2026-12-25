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
# package org.allbinary.logic.system.security.licensing

defmodule LicenseTypeFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstance), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LicenseTypeFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :UNKNOWN, nil)
    JR.put(this, :DEMO, nil)
    JR.put(this, :NORMAL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :UNKNOWN, LicenseType.jnew(JR.get(CommonStrings.jm_getInstance(), :UNKNOWN)))
        JR.rput(this, :DEMO, LicenseType.jnew("Demo"))
        JR.rput(this, :NORMAL, LicenseType.jnew("Normal"))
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
    LicenseTypeFactory.jstatic_instance()
  end


  def jm_getInstance(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.call(JR.get(this, :DEMO), :jm_getName, []), :jm_compareTo, [p_name]) == 0) do
            throw({:jreturn, JR.get(this, :DEMO)})
        else
            if (JR.call(JR.call(JR.get(this, :NORMAL), :jm_getName, []), :jm_compareTo, [p_name]) == 0) do
            throw({:jreturn, JR.get(this, :NORMAL)})
        end
        end
        throw({:jreturn, JR.get(this, :UNKNOWN)})
    end)
  end
end


