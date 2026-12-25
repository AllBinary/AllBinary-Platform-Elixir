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
# package org.allbinary.input.automation.module

defmodule TestInputAutomationWorker do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :captureWorker, nil)
    JR.put(this, :imageComparisonWorker, nil)
    JR.put(this, :motionRectanglesWorker, nil)
    JR.put(this, :changedPixelsImageComparisonResultsWorker, nil)
    JR.put(this, :saveMotionRectanglesAsImagesWorker, nil)
    JR.put(this, :moveMouseToFirstMotionRectanglesResultsWorker, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :captureWorker, ScreenCaptureImagesWorker.jnew())
        JR.rput(this, :changedPixelsImageComparisonResultsWorker, SaveImageComparisonWorker.jnew())
        JR.rput(this, :saveMotionRectanglesAsImagesWorker, SaveMotionRectanglesResultsWorker.jnew())
        JR.rput(this, :moveMouseToFirstMotionRectanglesResultsWorker, TestInputForMotionRectanglesResultsWorker.jnew())
        JR.call(JR.get(this, :motionRectanglesWorker), :jm_addListenerInterface, [JR.get(this, :saveMotionRectanglesAsImagesWorker)])
        JR.call(JR.get(this, :motionRectanglesWorker), :jm_addListenerInterface, [JR.get(this, :moveMouseToFirstMotionRectanglesResultsWorker)])
        JR.call(JR.get(this, :imageComparisonWorker), :jm_addListenerInterface, [JR.get(this, :changedPixelsImageComparisonResultsWorker)])
        JR.call(JR.get(this, :imageComparisonWorker), :jm_addListenerInterface, [JR.get(this, :motionRectanglesWorker)])
        JR.call(JR.get(this, :captureWorker), :jm_addListenerInterface, [JR.get(this, :imageComparisonWorker)])
    end)
  end
end


