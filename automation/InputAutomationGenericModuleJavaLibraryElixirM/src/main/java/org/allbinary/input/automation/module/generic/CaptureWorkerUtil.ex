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
# package org.allbinary.input.automation.module.generic

defmodule CaptureWorkerUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_processProfileActionConditions, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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
        nil
    end)
  end


  def jm_processProfileActionConditions(p_vector, p_frame) do
    JR.method(fn ->
      _ = nil
        l_logUtil = LogUtil.jm_getInstance()
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(l_logUtil, :jm_putF, [JR.get(l_commonStrings, :START), "CaptureWorkerUtil", "processProfileActionConditions"])
        l_size = JR.call(p_vector, :jm_size, [])
        (jloop_n68415 = fn jloop_n68415, l_index ->
          if (l_index < l_size) do
            l_profileActionConditionInterface = JR.call(p_vector, :jm_get, [l_index])
            if JR.call(l_profileActionConditionInterface, :jm_shouldProcess, [p_frame]) do
                JR.call(l_profileActionConditionInterface, :jm_process, [p_frame])
            else
                nil
            end
            jloop_n68415.(jloop_n68415, JR.int32(l_index + 1))
          end
        end
        jloop_n68415.(jloop_n68415, 0))
    end)
  end
end


