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
# package org.allbinary.thread

defmodule ConcurrentImageLoadingProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseImageLoadingProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :runnable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_imageCache) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_imageCache)
    this
  end

  def jinit(this, p_imageCache) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BaseImageLoadingProcessor.jinit(this)
      jinitfields(this)
        JR.rput(this, :runnable, ImageCacheRunnable.jnew(this, p_imageCache))
    end)
  end


  def jm_runTask(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :runnable), :jm_isRunning, []) do
            JR.call(ImageThreadPool.jm_getInstance(), :jm_runTask, [JR.get(this, :runnable)])
        end
    end)
  end
end


