# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.unit

defmodule UnitGameInputProcessor do
  def jsuper(), do: GameInputProcessor

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    JR.put(this, :unitLayer, nil)
        
    nil
  end


  def jnew(p_unitLayer) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_unitLayer)
    this
  end

  def jinit(this, p_unitLayer) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :unitLayer, p_unitLayer)
      GameInputProcessor.jinit(this)
      jinitfields(this)
        JR.put(this, :unitLayer, JR.lget(f, :unitLayer))
    end)
  end
end


