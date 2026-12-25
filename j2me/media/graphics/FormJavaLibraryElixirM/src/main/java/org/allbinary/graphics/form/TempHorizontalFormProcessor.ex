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
# package org.allbinary.graphics.form

defmodule TempHorizontalFormProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Processor
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :scrollCurrentSelectionForm, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_scrollCurrentSelectionForm) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_scrollCurrentSelectionForm)
    this
  end

  def jinit(this, p_scrollCurrentSelectionForm) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Processor.jinit(this)
      jinitfields(this)
        JR.rput(this, :scrollCurrentSelectionForm, p_scrollCurrentSelectionForm)
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :scrollCurrentSelectionForm), :jm_processTempHorizontalForm, [])
        JR.rput(JR.get(this, :scrollCurrentSelectionForm), :processor, Processor.jm_getInstance())
    end)
  end
end


