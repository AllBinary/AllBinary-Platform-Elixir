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

defmodule SelectedRTSLayersPlayerDowngradeGameInputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: SelectedRTSLayersPlayerGameInputProcessor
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
        SelectedRTSLayersPlayerGameInputProcessor.jinit(this, JR.lget(f, :selectedRTSLayersPlayerGameInput))
        SelectedRTSLayersPlayerDowngradeGameInputProcessor.jinitfields(this)
    end)
  end


  def jm_processEvent(this, p_allbinaryLayerManager, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allbinaryLayerManager, p_allbinaryLayerManager)
      JR.lset(f, :gameKeyEvent, p_gameKeyEvent)
        JR.call(JR.get(this, :selectedRTSLayersPlayerGameInput), :jm_downgrade, [])
    end)
  end
end


