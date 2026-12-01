# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.input

defmodule RTSPlayerGameInputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: GameInputProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :rtsPlayerGameInput, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_rtsPlayerGameInput) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_rtsPlayerGameInput)
    this
  end

  def jinit(this, p_rtsPlayerGameInput) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsPlayerGameInput, p_rtsPlayerGameInput)
      GameInputProcessor.jinit(this)
      jinitfields(this)
        JR.put(this, :rtsPlayerGameInput, JR.lget(f, :rtsPlayerGameInput))
    end)
  end
end


