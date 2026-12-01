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
# package org.allbinary.game.input.TestingInputSingleton

defmodule TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: GameInputProcessor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :testInputInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_testInputInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_testInputInterface)
    this
  end

  def jinit(this, p_testInputInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :testInputInterface, p_testInputInterface)
        GameInputProcessor.jinit(this)
        TestingInputSingleton_Anon_initInputProcessorsForTestInput_6.jinitfields(this)
        JR.put(this, :testInputInterface, JR.lget(f, :testInputInterface))
    end)
  end


  def jm_processEvent(this, p_allbinaryLayerManager, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allbinaryLayerManager, p_allbinaryLayerManager)
      JR.lset(f, :gameKeyEvent, p_gameKeyEvent)
        JR.call(JR.get(this, :testInputInterface), :jm_strafeRight, [])
    end)
  end
end


