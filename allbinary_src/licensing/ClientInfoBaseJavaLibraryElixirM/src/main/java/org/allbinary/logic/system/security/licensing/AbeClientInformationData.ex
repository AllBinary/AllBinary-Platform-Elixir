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

defmodule AbeClientInformationData do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AbeClientInformationData.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :KEY, nil)
    JR.put(this, :NAME, nil)
    JR.put(this, :VERSION, nil)
    JR.put(this, :SPECIALNAME, nil)
    JR.put(this, :LICENSEID, nil)
    JR.put(this, :LICENSE_TYPE, nil)
    JR.put(this, :PREVIOUSLICENSEID, nil)
    JR.put(this, :OSNAME, nil)
    JR.put(this, :OSARCH, nil)
    JR.put(this, :OSVERSION, nil)
    JR.put(this, :OS, nil)
    JR.put(this, :HARDWARE, nil)
    JR.put(this, :LICENSESERVERS, nil)
    JR.put(this, :NEWLICENSE, nil)
    JR.put(this, :ISNEW, nil)
    JR.put(this, :SPECIAL, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :KEY, "KEY")
        JR.rput(this, :NAME, "NAME")
        JR.rput(this, :VERSION, "VERSION")
        JR.rput(this, :SPECIALNAME, "SPECIALNAME")
        JR.rput(this, :LICENSEID, "LICENSEID")
        JR.rput(this, :LICENSE_TYPE, "LICENSETYPE")
        JR.rput(this, :PREVIOUSLICENSEID, "PREVIOUSLICENSEID")
        JR.rput(this, :OSNAME, "OSNAME")
        JR.rput(this, :OSARCH, "OSARCH")
        JR.rput(this, :OSVERSION, "OSVERSION")
        JR.rput(this, :OS, "OS")
        JR.rput(this, :HARDWARE, "HARDWARE")
        JR.rput(this, :LICENSESERVERS, "LICENSESERVERS")
        JR.rput(this, :NEWLICENSE, "NEWLICENSE")
        JR.rput(this, :ISNEW, "ISNEW")
        JR.rput(this, :SPECIAL, "SPECIAL")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AbeClientInformationData.jstatic_instance()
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
end


