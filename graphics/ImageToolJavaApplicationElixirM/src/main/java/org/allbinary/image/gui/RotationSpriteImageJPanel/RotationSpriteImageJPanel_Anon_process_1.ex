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
# package org.allbinary.image.gui.RotationSpriteImageJPanel

defmodule RotationSpriteImageJPanel_Anon_process_1 do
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
        RotationSpriteImageJPanel_Anon_process_1.jinitfields(this)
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
            JR.lset(f, :generatedBufferedImageArray, nil)
            l_imageProcessorInput = JR.call(JR.get(this, :jouter), :jm_getImageProcessorInput, [])
            l_bufferedImageArray = JR.call(l_imageProcessorInput, :jm_getBufferedImageArray, [])
            (jloop_n71537 = fn jloop_n71537, l_index ->
              if (l_index < JR.alength(l_bufferedImageArray)) do
                l_totalFrames = JR.call(JR.get(JR.get(this, :jouter), :totalFramesJComboBox), :jm_getSelectedItem, [])
                l_totalAngle = JR.call(JR.get(JR.get(this, :jouter), :totalAngleJComboBox), :jm_getSelectedItem, [])
                JR.lset(f, :generatedBufferedImageArray, JR.call(ImageJ2SERotationUtil.jm_getInstance(), :jm_getRotatedImages, [JR.aget(l_bufferedImageArray, l_index), l_totalFrames, l_totalAngle]))
                JR.rput(JR.get(this, :jouter), :result, JR.call(ImageJ2SERotationUtil.jm_getInstance(), :jm_createSpriteImage, [JR.lget(f, :generatedBufferedImageArray)]))
                JR.call(JR.call(JR.get(this, :jouter), :jm_getParent, []), :jm_repaint, [])
                JR.lset(f, :file, JR.aget(JR.call(l_imageProcessorInput, :jm_getFiles, []), l_index))
                if !JR.call(JR.get(JR.get(this, :jouter), :writeOverOriginalJCheckBox), :jm_isSelected, []) do
                    JR.lset(f, :filePath, JR.call(JR.lget(f, :file), :jm_getAbsolutePath, []))
                    l_extensionIndex = JR.index_of(JR.lget(f, :filePath), JR.get(JR.get(JR.get(this, :jouter), :imageStrings), :PNG_EXTENSION))
                    JR.lset(f, :filePath, JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.substring(JR.lget(f, :filePath), 0, l_extensionIndex)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_append, ["sprite"]), :jm_append, [JR.get(JR.get(JR.get(this, :jouter), :imageStrings), :PNG_EXTENSION)]), :jm_toString, []))
                    JR.call(l_logUtil, :jm_putF, ["New File Path: " <> JR.str(JR.lget(f, :filePath)), this, JR.get(JR.get(JR.get(this, :jouter), :commonStrings), :RUN)])
                    JR.lset(f, :file, J.File.jnew(JR.lget(f, :filePath)))
                end
                l_isWritten = ImageIO.jm_write(JR.get(JR.get(this, :jouter), :result), JR.get(JR.get(JR.get(this, :jouter), :imageStrings), :PNG), JR.lget(f, :file))
                JR.call(l_logUtil, :jm_putF, ["File: " <> JR.str(JR.lget(f, :file)) <> " Wrote: " <> JR.str(l_isWritten), this, JR.get(JR.get(JR.get(this, :jouter), :commonStrings), :RUN)])
                jloop_n71537.(jloop_n71537, JR.int32(l_index + 1))
              end
            end
            jloop_n71537.(jloop_n71537, 0))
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


