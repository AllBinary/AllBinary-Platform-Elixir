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

defmodule AllAnalogControllerVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AnalogControllerVisitor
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

  def jinit(this) do
    AnalogControllerVisitor.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_process(this, p_allbinaryLayerManager, p_analogLocationInputProcessor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_analogLocationInputList = JR.call(AnalogLocationInputFactory.jm_getInstance(), :jm_getList, [])
        JR.lset(f, :analogLocationInput, nil)
        (jloop_n68434 = fn jloop_n68434, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :analogLocationInput, JR.call(l_analogLocationInputList, :jm_get, [l_index]))
            JR.call(p_analogLocationInputProcessor, :jm_process, [p_allbinaryLayerManager, JR.lget(f, :analogLocationInput)])
            jloop_n68434.(jloop_n68434, JR.int32(l_index - 1))
          end
        end
        jloop_n68434.(jloop_n68434, JR.int32(JR.call(l_analogLocationInputList, :jm_size, []) - 1)))
    end)
  end
end


