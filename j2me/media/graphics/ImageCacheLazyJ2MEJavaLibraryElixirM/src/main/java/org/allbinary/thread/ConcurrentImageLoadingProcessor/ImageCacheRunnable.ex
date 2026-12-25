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
# package org.allbinary.thread.ConcurrentImageLoadingProcessor

defmodule ImageCacheRunnable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ABRunnable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :imageCache, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_jouter, p_imageCache) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_imageCache)
    this
  end

  def jinit(this, p_jouter, p_imageCache) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      ABRunnable.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
        JR.rput(this, :imageCache, p_imageCache)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        try do
            JR.call(this, :jm_setRunning, [true])
            JR.call(JR.get(this, :imageCache), :jm_waitForLoadNow, [])
            JR.call(JR.get(this, :imageCache), :jm_loadImages, [])
            JR.call(JR.get(this, :imageCache), :jm_loadRemainingAnimations, [])
            JR.call(this, :jm_setRunning, [false])
            l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
            if !JR.get(l_progressCanvas, :inProgress) do
                JR.call(l_progressCanvas, :jm_endFromInitialLazyLoadingComplete, [])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(this, :jm_setRunning, [false])
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :RUN), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


