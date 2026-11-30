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

defmodule SelectedRTSLayersPlayerGameInputProcessor do
  def jsuper(), do: GameInputProcessor

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    JR.put(this, :selectedRTSLayersPlayerGameInput, nil)
        
    nil
  end


  def jnew(p_selectedRTSLayersPlayerGameInput) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_selectedRTSLayersPlayerGameInput)
    this
  end

  def jinit(this, p_selectedRTSLayersPlayerGameInput) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :selectedRTSLayersPlayerGameInput, p_selectedRTSLayersPlayerGameInput)
      GameInputProcessor.jinit(this)
      jinitfields(this)
        JR.put(this, :selectedRTSLayersPlayerGameInput, JR.lget(f, :selectedRTSLayersPlayerGameInput))
    end)
  end
end


