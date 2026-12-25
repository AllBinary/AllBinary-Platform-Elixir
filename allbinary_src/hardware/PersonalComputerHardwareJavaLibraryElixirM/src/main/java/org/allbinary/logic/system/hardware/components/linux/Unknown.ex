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
# package org.allbinary.logic.system.hardware.components.linux

#import org.allbinary.logic.system.hardware.components.interfaces.MediaInterface;
defmodule Unknown do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [HardwareComponentInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_compareTo), do: HardwareComponentInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :data, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_data) when (is_binary(p_data) or is_nil(p_data)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_data)
    this
  end

  def jinit(this, p_data) when (is_binary(p_data) or is_nil(p_data)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :data, p_data)
    end)
  end


  def jm_compareTo(this, p_componentInterface) do
    _ = this
    true
  end


  def jm_toString(this) do
    _ = this
    JR.get(this, :data)
  end
end


