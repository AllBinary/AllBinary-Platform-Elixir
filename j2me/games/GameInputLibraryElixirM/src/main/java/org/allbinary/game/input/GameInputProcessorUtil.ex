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
# package org.allbinary.game.input

defmodule GameInputProcessorUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_init, 1), do: true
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
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_init(p_inputProcessorArray) do
    JR.method(fn ->
      _ = nil
        l_noInputProcessor = GameInputProcessor.jm_getInstance()
        l_total = JR.get(InputFactory.jm_getInstance(), :MAX)
        (jloop_n66656 = fn jloop_n66656, l_index ->
          if (l_index < l_total) do
            l_inputProcessorCanBeNull = JR.aget(p_inputProcessorArray, l_index)
            if (l_inputProcessorCanBeNull == nil) do
                JR.aset(p_inputProcessorArray, l_index, l_noInputProcessor)
            end
            jloop_n66656.(jloop_n66656, JR.int32(l_index + 1))
          end
        end
        jloop_n66656.(jloop_n66656, 0))
    end)
  end
end


