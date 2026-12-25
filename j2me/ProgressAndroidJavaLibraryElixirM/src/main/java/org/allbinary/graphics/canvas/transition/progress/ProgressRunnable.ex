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
# package org.allbinary.graphics.canvas.transition.progress

defmodule ProgressRunnable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ARunnable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :midletActivity, nil)
    JR.put(this, :progressCanvas, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_midletActivity, p_progressCanvas) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_midletActivity, p_progressCanvas)
    this
  end

  def jinit(this, p_midletActivity, p_progressCanvas) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      ARunnable.jinit(this)
      jinitfields(this)
        l_midletActivity2 = p_midletActivity
        JR.rput(this, :midletActivity, l_midletActivity2)
        JR.rput(this, :progressCanvas, p_progressCanvas)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


