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
# package org.allbinary.logic.system.os

defmodule OperatingSystems do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(OperatingSystems.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :LINUX, nil)
    JR.put(this, :WINDOWS, nil)
    JR.put(this, :SOLARIS, nil)
    JR.put(this, :WINDOWS2000, nil)
    JR.put(this, :WINDOWS_NT, nil)
    JR.put(this, :WINDOWS_10, nil)
    JR.put(this, :WINDOWS_11, nil)
    JR.put(this, :WINDOWS_VISTA, nil)
    JR.put(this, :WINDOWS_XP, nil)
    JR.put(this, :ANDROID, nil)
    JR.put(this, :HARMONY, nil)
    JR.put(this, :unknownSpecificOSAllowed, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :LINUX, "Linux")
        JR.rput(this, :WINDOWS, "Windows")
        JR.rput(this, :SOLARIS, "Solaris")
        JR.rput(this, :WINDOWS2000, "Windows 2000")
        JR.rput(this, :WINDOWS_NT, "Windows NT")
        JR.rput(this, :WINDOWS_10, "Windows 10")
        JR.rput(this, :WINDOWS_11, "Windows 11")
        JR.rput(this, :WINDOWS_VISTA, "Windows Vista")
        JR.rput(this, :WINDOWS_XP, "Windows XP")
        JR.rput(this, :ANDROID, JR.get(this, :LINUX))
        JR.rput(this, :HARMONY, "HarmonyOS")
        JR.put(this, :unknownSpecificOSAllowed, true)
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


  def jm_isUnknownSpecificOSAllowed(this) do
    _ = this
    JR.get(this, :unknownSpecificOSAllowed)
  end


  def jm_setUnknownSpecificOSAllowed(this, p_aUnknownSpecificOSAllowed) when is_boolean(p_aUnknownSpecificOSAllowed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :unknownSpecificOSAllowed, p_aUnknownSpecificOSAllowed)
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    OperatingSystems.jstatic_instance()
  end
end


