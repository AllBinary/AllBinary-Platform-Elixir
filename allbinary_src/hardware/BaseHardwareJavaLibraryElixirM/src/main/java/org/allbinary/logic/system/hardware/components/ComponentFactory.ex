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
# package org.allbinary.logic.system.hardware.components

defmodule ComponentFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ComponentFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :VGA, nil)
    JR.put(this, :IDE, nil)
    JR.put(this, :SCSI, nil)
    JR.put(this, :BRIDGE, nil)
    JR.put(this, :ETHERNET, nil)
    JR.put(this, :USB, nil)
    JR.put(this, :MULTIMEDIA, nil)
    JR.put(this, :PCI, nil)
    JR.put(this, :RAID, nil)
    JR.put(this, :SMBUS, nil)
    JR.put(this, :PIC, nil)
    JR.put(this, :Class, nil)
    JR.put(this, :UNKNOWN, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :VGA, Component.jnew("VGA"))
        JR.rput(this, :IDE, Component.jnew("IDE"))
        JR.rput(this, :SCSI, Component.jnew("SCSI"))
        JR.rput(this, :BRIDGE, Component.jnew("bridge"))
        JR.rput(this, :ETHERNET, Component.jnew("Ethernet"))
        JR.rput(this, :USB, Component.jnew("USB"))
        JR.rput(this, :MULTIMEDIA, Component.jnew("Multimedia"))
        JR.rput(this, :PCI, Component.jnew("PCI"))
        JR.rput(this, :RAID, Component.jnew("RAID"))
        JR.rput(this, :SMBUS, Component.jnew("SMBus"))
        JR.rput(this, :PIC, Component.jnew("PIC"))
        JR.rput(this, :Class, Component.jnew("Class"))
        JR.rput(this, :UNKNOWN, Component.jnew(JR.get(CommonStrings.jm_getInstance(), :UNKNOWN)))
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
    ComponentFactory.jstatic_instance()
  end
end


