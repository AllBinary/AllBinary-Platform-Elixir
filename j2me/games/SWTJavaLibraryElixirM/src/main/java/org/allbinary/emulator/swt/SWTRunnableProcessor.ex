# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.emulator.swt

defmodule SWTRunnableProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SWTProcessor
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: Display
  def jparam_type(_), do: nil

def jstatic_instanceR(), do: JR.static_get(__MODULE__, :instanceR, fn -> nil end)
  def jstatic_set_instanceR(value), do: JR.static_put(__MODULE__, :instanceR, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instanceR, fn -> jstatic_set_instanceR(SWTRunnableProcessor.jnew()) end)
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    SWTRunnableProcessor.jstatic_instanceR()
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
      SWTProcessor.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_process(this, p_display) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :runnable), :jm_run, [])
    end)
  end
end


