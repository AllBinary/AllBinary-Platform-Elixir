# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.media.audio

defmodule NullJ2SEControl do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: Control
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jnew(p_type) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_type)
    this
  end

  def jinit(this, p_type) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :type, p_type)
        Control.jinit(this, JR.lget(f, :type))
        NullJ2SEControl.jinitfields(this)
    end)
  end
end


