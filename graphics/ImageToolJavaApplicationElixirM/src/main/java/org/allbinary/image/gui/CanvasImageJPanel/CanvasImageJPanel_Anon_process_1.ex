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
# package org.allbinary.image.gui.CanvasImageJPanel

defmodule CanvasImageJPanel_Anon_process_1 do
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
        CanvasImageJPanel_Anon_process_1.jinitfields(this)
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
            l_canvasTrimUtil = CanvasTrimUtil.jm_getInstance()
            l_canvasExpandUtil = CanvasExpandUtil.jm_getInstance()
            l_leftReduction = JR.box_integer(JR.call(JR.get(JR.get(this, :jouter), :widthReductionTextField1), :jm_getText, []), 32)
            l_topReduction = JR.box_integer(JR.call(JR.get(JR.get(this, :jouter), :heightReductionTextField1), :jm_getText, []), 32)
            l_widthReduction = JR.box_integer(JR.call(JR.get(JR.get(this, :jouter), :widthReductionTextField), :jm_getText, []), 32)
            l_heightReduction = JR.box_integer(JR.call(JR.get(JR.get(this, :jouter), :heightReductionTextField), :jm_getText, []), 32)
            if ((((l_leftReduction <= 0) || (l_topReduction <= 0)) || (l_widthReduction <= 0)) || (l_heightReduction <= 0)) do
                JR.call(l_canvasTrimUtil, :jm_process, [JR.call(JR.get(this, :jouter), :jm_getImageProcessorInput, []), JR.int32(-l_leftReduction), JR.int32(-l_topReduction), JR.int32(-l_widthReduction), JR.int32(-l_heightReduction), JR.get(this, :jouter)])
            else
                JR.call(l_canvasExpandUtil, :jm_process, [JR.call(JR.get(this, :jouter), :jm_getImageProcessorInput, []), l_leftReduction, l_topReduction, JR.get(this, :jouter)])
            end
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


