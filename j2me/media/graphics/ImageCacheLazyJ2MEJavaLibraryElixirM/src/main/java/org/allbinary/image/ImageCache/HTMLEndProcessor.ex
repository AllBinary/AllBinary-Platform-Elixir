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
# package org.allbinary.image.ImageCache

defmodule HTMLEndProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Processor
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


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.get(JR.get(JR.get(this, :jouter), :gdResources), :currentLayoutRequiredTotal)
        if (l_size == 0) do
            JR.lset(f, :progressCanvas, ProgressCanvasFactory.jm_getInstance())
            JR.call(JR.lget(f, :progressCanvas), :jm_endIfPaintedSinceStart, [])
        else
            if (JR.get(JR.get(this, :jouter), :totalLoaded) > div(l_size, 12)) do
            JR.lset(f, :progressCanvas, ProgressCanvasFactory.jm_getInstance())
            JR.call(JR.lget(f, :progressCanvas), :jm_endIfPaintedSinceStart, [])
            JR.rput(JR.get(this, :jouter), :endProcessor, NotHTMLEndProcessor.jnew(JR.get(this, :jouter)))
        end
        end
    end)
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
      Processor.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end


