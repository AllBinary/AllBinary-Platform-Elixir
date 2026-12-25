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
# package org.allbinary.logic.communication.log

defmodule LogBuffer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: Log
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :logEntryVector, nil)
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
        JR.rput(this, :logEntryVector, BasicArrayListD.jnew())
    end)
  end


  def jm_add(this, p_log) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logEntryVector), :jm_add, [p_log])
    end)
  end


  def jm_logAll(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :logEntryVector), :jm_size, [])
        (jloop_n68573 = fn jloop_n68573, l_index ->
          if (l_index < l_size) do
            l_log = JR.call(JR.get(this, :logEntryVector), :jm_get, [l_index])
            JR.call(JR.get(this, :logUtil), :jm_putL, [l_log])
            jloop_n68573.(jloop_n68573, JR.int32(l_index + 1))
          end
        end
        jloop_n68573.(jloop_n68573, 0))
    end)
  end
end


