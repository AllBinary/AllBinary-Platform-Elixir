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
# package org.allbinary.game.input

defmodule ScrollMapGameInputProcessor do
  def jsuper(), do: GameInputProcessor

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    JR.put(this, :scrollMapPlayerGameInput, nil)
        
    nil
  end


  def jnew(p_scrollMapPlayerGameInput) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_scrollMapPlayerGameInput)
    this
  end

  def jinit(this, p_scrollMapPlayerGameInput) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :scrollMapPlayerGameInput, p_scrollMapPlayerGameInput)
      GameInputProcessor.jinit(this)
      jinitfields(this)
        JR.put(this, :scrollMapPlayerGameInput, JR.lget(f, :scrollMapPlayerGameInput))
    end)
  end
end


