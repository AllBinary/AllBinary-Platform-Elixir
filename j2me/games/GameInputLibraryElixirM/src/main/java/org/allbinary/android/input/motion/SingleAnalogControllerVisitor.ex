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
# package org.allbinary.android.input.motion

defmodule SingleAnalogControllerVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AnalogControllerVisitor
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :playerInputId, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_playerInputId) when is_integer(p_playerInputId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_playerInputId)
    this
  end

  def jinit(this, p_playerInputId) when is_integer(p_playerInputId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      AnalogControllerVisitor.jinit(this)
      jinitfields(this)
        JR.put(this, :playerInputId, p_playerInputId)
    end)
  end


  def jm_process(this, p_allbinaryLayerManager, p_analogLocationInputProcessor) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_analogLocationInput = JR.call(AnalogLocationInputFactory.jm_getInstance(), :jm_getInstanceForPlayer, [JR.get(this, :playerInputId)])
        JR.call(p_analogLocationInputProcessor, :jm_process, [p_allbinaryLayerManager, l_analogLocationInput])
    end)
  end
end


