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
# package org.allbinary.input.automation.module.generic

defmodule SavedCaptureImagesWorker do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicEventHandler
  def jinterfaces(), do: [CaptureWorkerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setThread), do: J.Thread
  def jparam_type(_), do: nil

def jstatic_index(), do: JR.static_get(__MODULE__, :index, fn -> 0 end)
  def jstatic_set_index(value), do: JR.static_put(__MODULE__, :index, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :running, false)
    JR.put(this, :screenScavangerRobot, nil)
    JR.put(this, :savedCaptureGenericProfileDataWorkerType, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_savedCaptureGenericProfileDataWorkerType) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_savedCaptureGenericProfileDataWorkerType)
    this
  end

  def jinit(this, p_savedCaptureGenericProfileDataWorkerType) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BasicEventHandler.jinit(this)
      jinitfields(this)
        JR.rput(this, :savedCaptureGenericProfileDataWorkerType, p_savedCaptureGenericProfileDataWorkerType)
        JR.rput(this, :screenScavangerRobot, ScreenScavangerRobot.jnew())
        SavedCaptureImagesWorker.jstatic_set_index(ProcessingFrameIndexFactory.jm_next())
    end)
  end


  def jm_setThread(this, p_thread) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isRunning(this) do
    _ = this
    JR.get(this, :running)
  end


  def jm_setRunning(this, p_running) when is_boolean(p_running) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :running, p_running)
    end)
  end

  def jm_setRunning(this, a1), do: JR.scall(BasicEventHandler, :jm_setRunning, [this, a1])


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :RUN)])
            JR.call(this, :jm_setRunning, [true])
            l_timeHelper = TimeDelayHelper.jnew(1000)
            JR.jwhile(fn -> JR.call(this, :jm_isRunning, []) end, fn ->
                JR.call(l_timeHelper, :jm_setStartTimeTNT, [])
                l_frame = SavedCaptureImagesWorker.jstatic_index()
                l_filePathStringBuffer = StringMaker.jnew()
                JR.call(l_filePathStringBuffer, :jm_append, [JR.call(JR.get(this, :savedCaptureGenericProfileDataWorkerType), :jm_getPath, [])])
                JR.call(l_filePathStringBuffer, :jm_append, [LongUtil.jm_fillIn(JR.call(l_frame, :jm_toString, []))])
                JR.call(l_filePathStringBuffer, :jm_append, [JR.call(JR.get(MediaDataFactory.jm_getInstance(), :JPG), :jm_getExtension, [])])
                l_filePath = JR.call(l_filePathStringBuffer, :jm_toString, [])
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Loading Image File Path: " <> JR.str(l_filePath), this, JR.get(JR.get(this, :commonStrings), :RUN)])
                l_file = J.File.jnew(l_filePath)
                if JR.call(l_file, :jm_isFile, []) do
                    l_bufferedImage = ImageIO.jm_read(l_file)
                    JR.postinc(SavedCaptureImagesWorker, :index, 1, :int64)
                    JR.call(CapturedBufferedImagesCacheSingleton.jm_getInstance(), :jm_add, [BufferedImageFrameCacheable.jnew(l_bufferedImage, l_frame)])
                    l_capturedImageEvent = CapturedImageWorkerResultsEvent.jnew(this, l_frame, l_bufferedImage)
                    JR.call(this, :jm_fireEvent, [l_capturedImageEvent])
                else
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Could Not Load File: " <> JR.str(l_filePath), this, JR.get(JR.get(this, :commonStrings), :RUN)])
                end
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :ELAPSED)) <> JR.str(JR.call(l_timeHelper, :jm_getElapsedTNT, [])), this, JR.get(JR.get(this, :commonStrings), :RUN)])
                JR.call(this, :jm_setRunning, [false])
            end)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :RUN)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :RUN), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


