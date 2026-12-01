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
# package org.allbinary.midlet

defmodule MidletExitProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: Processor
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :midlet, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_midlet) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_midlet)
    this
  end

  def jinit(this, p_midlet) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :midlet, p_midlet)
      Processor.jinit(this)
      jinitfields(this)
        JR.put(this, :midlet, JR.lget(f, :midlet))
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        J.System.jm_exit(0)
    end)
  end
end


