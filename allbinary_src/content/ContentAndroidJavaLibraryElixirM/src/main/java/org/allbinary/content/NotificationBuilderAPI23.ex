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
# package org.allbinary.content

defmodule NotificationBuilderAPI23 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: NotificationBuilder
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
    NotificationBuilder.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_build(this, p_context, p_command, p_message, p_integer, p_pendingIntent) when (is_binary(p_message) or is_nil(p_message)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_notification = JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(Builder.jnew(p_context), :jm_setSmallIcon, [JR.call(p_integer, :jm_intValue, [])]), :jm_setTicker, [p_message]), :jm_setWhen, [:os.system_time(:millisecond)]), :jm_setContentTitle, [JR.call(p_command, :jm_getLabel, [])]), :jm_setContentText, [p_message]), :jm_setContentIntent, [p_pendingIntent]), :jm_build, [])
        throw({:jreturn, l_notification})
    end)
  end

  def jm_build(this, a1, a2, a3, a4, a5), do: JR.scall(NotificationBuilder, :jm_build, [this, a1, a2, a3, a4, a5])
end


