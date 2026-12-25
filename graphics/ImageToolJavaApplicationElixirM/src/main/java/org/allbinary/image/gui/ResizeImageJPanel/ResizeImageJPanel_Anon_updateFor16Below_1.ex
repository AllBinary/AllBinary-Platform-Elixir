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
# package org.allbinary.image.gui.ResizeImageJPanel

defmodule ResizeImageJPanel_Anon_updateFor16Below_1 do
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
        ResizeImageJPanel_Anon_updateFor16Below_1.jinitfields(this)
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
            l_imageProcessorInput = JR.call(JR.get(this, :jouter), :jm_getImageProcessorInput, [])
            l_size = JR.alength(JR.call(l_imageProcessorInput, :jm_getBufferedImageArray, []))
            l_bufferedImageArray = JR.call(l_imageProcessorInput, :jm_getBufferedImageArray, [])
            JR.lset(f, :bufferedImage, nil)
            (jloop_n72320 = fn jloop_n72320, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :bufferedImage, JR.aget(l_bufferedImageArray, 0))
                JR.call(JR.get(JR.get(this, :jouter), :jTextField1), :jm_setText, [JR.str(JR.int32((JR.int32((div(JR.call(JR.lget(f, :bufferedImage), :jm_getWidth, []), 16)) + 1)) * 16))])
                JR.call(JR.get(JR.get(this, :jouter), :jTextField2), :jm_setText, [JR.str(JR.int32((JR.int32((div(JR.call(JR.lget(f, :bufferedImage), :jm_getHeight, []), 16)) + 1)) * 16))])
                jloop_n72320.(jloop_n72320, JR.int32(l_index + 1))
              end
            end
            jloop_n72320.(jloop_n72320, 0))
            JR.call(JR.call(JR.get(this, :jouter), :jm_getParent, []), :jm_repaint, [])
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


