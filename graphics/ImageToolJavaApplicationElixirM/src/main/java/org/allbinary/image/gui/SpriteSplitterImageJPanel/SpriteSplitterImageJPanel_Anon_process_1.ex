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
# package org.allbinary.image.gui.SpriteSplitterImageJPanel

defmodule SpriteSplitterImageJPanel_Anon_process_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: J.Thread
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        J.Thread.jinit(this)
        SpriteSplitterImageJPanel_Anon_process_1.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        try do
            l_spriteSplitterUtil = SpriteSplitterUtil.jm_getInstance()
            l_spriteType = JR.call(JR.get(JR.get(this, :jouter), :spriteTypeJComboBox), :jm_getSelectedItem, [])
            l_totalFrames = JR.call(JR.get(JR.get(this, :jouter), :totalFramesJComboBox), :jm_getSelectedItem, [])
            l_totalAnimations = JR.call(JR.get(JR.get(this, :jouter), :totalAnimationsJComboBox), :jm_getSelectedItem, [])
            l_widthReduction = JR.box_integer(JR.call(JR.get(JR.get(this, :jouter), :widthReductionTextField), :jm_getText, []), 32)
            l_heightReduction = JR.box_integer(JR.call(JR.get(JR.get(this, :jouter), :heightReductionTextField), :jm_getText, []), 32)
            l_increaseWidth = JR.box_integer(JR.call(JR.get(JR.get(this, :jouter), :increaseWidthTextField), :jm_getText, []), 32)
            l_increaseHeight = JR.box_integer(JR.call(JR.get(JR.get(this, :jouter), :increaseHeightTextField), :jm_getText, []), 32)
            JR.call(l_spriteSplitterUtil, :jm_process, [JR.call(JR.get(this, :jouter), :jm_getImageProcessorInput, []), l_totalFrames, l_totalAnimations, l_widthReduction, l_heightReduction, l_increaseWidth, l_increaseHeight, l_spriteType, JR.get(this, :jouter)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(l_logUtil, :jm_put, [JR.get(JR.get(JR.get(this, :jouter), :commonStrings), :EXCEPTION), this, JR.get(JR.get(JR.get(this, :jouter), :commonStrings), :RUN), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


