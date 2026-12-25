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
# package org.allbinary.graphics.canvas.transition.progress

defmodule LazyProgressCanvas do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ProgressCanvas
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew(p_title, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_title, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_title, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ProgressCanvas.jinit(this, p_title, p_backgroundBasicColor, p_foregroundBasicColor)
        LazyProgressCanvas.jinitfields(this)
    end)
  end


  def jm_start(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ProgressCanvas, :jm_start, [this])
        JR.rput(this, :hasPainted, false)
    end)
  end


  def jm_end(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :END_METHOD_NAME)])
            JR.call(this, :jm_endActual, [])
            JR.rput(this, :paintable, JR.get(this, :GAUGE_PAINTABLE))
            JR.call(ImageCacheFactory.jm_getInstance(), :jm_runTask, [])
            JR.call(ImageCacheFactory.jm_getInstance(), :jm_progressEnded, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :END_METHOD_NAME)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_inGame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :inGameProcessor, Processor.jm_getInstance())
    end)
  end


  def jm_endFromInitialLazyLoadingComplete(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ProgressCanvas, :jm_endFromInitialLazyLoadingComplete, [this])
        JR.rput(this, :paintable, NullPaintable.jm_getInstance())
    end)
  end


  def jm_endIfPaintedSinceStart(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(this, :paintable) == JR.get(this, :GAUGE_PAINTABLE)) && JR.get(this, :hasPainted)) do
            JR.call(this, :jm_endFromInitialLazyLoadingComplete, [])
        end
    end)
  end
end


