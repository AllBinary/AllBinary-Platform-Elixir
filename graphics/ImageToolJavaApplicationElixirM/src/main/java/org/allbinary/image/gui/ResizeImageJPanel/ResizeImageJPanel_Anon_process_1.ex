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

defmodule ResizeImageJPanel_Anon_process_1 do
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
        ResizeImageJPanel_Anon_process_1.jinitfields(this)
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
            l_imageUtil = ImageUtil.jm_getInstance()
            l_percent = JR.call(JR.get(JR.get(this, :jouter), :jComboBox1), :jm_getSelectedItem, [])
            l_percentAsFloat = String.to_float(String.trim(JR.call(JR.get(JR.get(this, :jouter), :floatPercentJTextField), :jm_getText, [])))
            l_imageProcessorInput = JR.call(JR.get(this, :jouter), :jm_getImageProcessorInput, [])
            l_files = JR.call(l_imageProcessorInput, :jm_getFiles, [])
            JR.lset(f, :generatedBufferedImageArray, nil)
            if (JR.call(l_percentAsFloat, :jm_intValue, []) != -1) do
                JR.lset(f, :generatedBufferedImageArray, JR.call(l_imageUtil, :jm_createBufferedImage2, [JR.call(l_imageProcessorInput, :jm_getBufferedImageArray, []), l_percentAsFloat, true]))
            else
                if (JR.call(l_percent, :jm_intValue, []) != -1) do
                JR.lset(f, :generatedBufferedImageArray, JR.call(l_imageUtil, :jm_createBufferedImageForResize, [JR.call(l_imageProcessorInput, :jm_getBufferedImageArray, []), l_percent, true]))
            else
                l_width = JR.call(JR.get(JR.get(this, :jouter), :jTextField1), :jm_getText, [])
                l_height = JR.call(JR.get(JR.get(this, :jouter), :jTextField2), :jm_getText, [])
                JR.lset(f, :generatedBufferedImageArray, JR.call(l_imageUtil, :jm_createBufferedImage3, [JR.call(l_imageProcessorInput, :jm_getBufferedImageArray, []), l_width, l_height, true]))
            end
            end
            l_araster = JR.call(JR.aget(JR.lget(f, :generatedBufferedImageArray), 0), :jm_getAlphaRaster, [])
            if (l_araster == nil) do
                IO.puts(JR.str("No Alpha Channel In Result"))
            else
                IO.puts(JR.str("Found Alpha Channel In Result"))
            end
            l_imagePersistanceUtil = ImagePersistanceUtil.jm_getInstance()
            (jloop_n73632 = fn jloop_n73632, l_index ->
              if (l_index < JR.alength(JR.lget(f, :generatedBufferedImageArray))) do
                JR.call(l_imagePersistanceUtil, :jm_saveWithBatik, [FileWrapperUtil.jm_wrapFile(JR.aget(l_files, l_index)), JR.aget(JR.lget(f, :generatedBufferedImageArray), l_index)])
                jloop_n73632.(jloop_n73632, JR.int32(l_index + 1))
              end
            end
            jloop_n73632.(jloop_n73632, 0))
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


