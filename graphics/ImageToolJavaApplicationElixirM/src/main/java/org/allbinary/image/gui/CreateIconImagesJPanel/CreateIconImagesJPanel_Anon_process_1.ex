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
# package org.allbinary.image.gui.CreateIconImagesJPanel

defmodule CreateIconImagesJPanel_Anon_process_1 do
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
        CreateIconImagesJPanel_Anon_process_1.jinitfields(this)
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
            l_stringMaker = StringMaker.jnew()
            l_imageProcessorInput = JR.call(JR.get(this, :jouter), :jm_getImageProcessorInput, [])
            l_files = JR.call(l_imageProcessorInput, :jm_getFiles, [])
            l_iconWidthList = BasicArrayListD.jnew()
            l_iconHeightList = BasicArrayListD.jnew()
            JR.call(l_iconWidthList, :jm_add, [864])
            JR.call(l_iconHeightList, :jm_add, [864])
            l_ANDROID = "android-icon-"
            l_IOS = "ios-icon-"
            l_size = JR.call(l_iconWidthList, :jm_size, [])
            JR.lset(f, :width, 0)
            JR.lset(f, :height, 0)
            (jloop_n73001 = fn jloop_n73001, l_index2 ->
              if (l_index2 < l_size) do
                JR.lset(f, :width, JR.call((JR.call(l_iconWidthList, :jm_get, [l_index2])), :jm_intValue, []))
                JR.lset(f, :height, JR.call((JR.call(l_iconHeightList, :jm_get, [l_index2])), :jm_intValue, []))
                l_generatedBufferedImageArray = JR.call(l_imageUtil, :jm_createBufferedImage3, [JR.call(l_imageProcessorInput, :jm_getBufferedImageArray, []), JR.lget(f, :width), JR.lget(f, :height), true])
                l_imagePersistanceUtil = ImagePersistanceUtil.jm_getInstance()
                (jloop_n73282 = fn jloop_n73282, l_index ->
                  if (l_index < JR.alength(l_generatedBufferedImageArray)) do
                    l_filePath = JR.call(JR.aget(l_files, l_index), :jm_getAbsolutePath, [])
                    l_endIndex = JR.call(l_filePath, :jm_lastIndexOf, [?\\])
                    l_path = JR.substring(l_filePath, 0, JR.int32(l_endIndex + 1))
                    JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                    JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [l_path]), :jm_append, [l_ANDROID]), :jm_appendint, [JR.lget(f, :width)]), :jm_append, [JR.get(CanvasStrings.jm_getInstance(), :_PNG)])
                    JR.lset(f, :newFilePath, JR.call(l_stringMaker, :jm_toString, []))
                    JR.call(l_imagePersistanceUtil, :jm_saveWithBatik, [AbFile.jm_createAbFile(JR.lget(f, :newFilePath)), JR.aget(l_generatedBufferedImageArray, l_index)])
                    JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                    JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [l_path]), :jm_append, [l_IOS]), :jm_appendint, [JR.lget(f, :width)]), :jm_append, [JR.get(CanvasStrings.jm_getInstance(), :_PNG)])
                    JR.lset(f, :newFilePath, JR.call(l_stringMaker, :jm_toString, []))
                    JR.call(l_imagePersistanceUtil, :jm_saveWithBatik, [AbFile.jm_createAbFile(JR.lget(f, :newFilePath)), JR.aget(l_generatedBufferedImageArray, l_index)])
                    jloop_n73282.(jloop_n73282, JR.int32(l_index + 1))
                  end
                end
                jloop_n73282.(jloop_n73282, 0))
                jloop_n73001.(jloop_n73001, JR.int32(l_index2 + 1))
              end
            end
            jloop_n73001.(jloop_n73001, 0))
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


