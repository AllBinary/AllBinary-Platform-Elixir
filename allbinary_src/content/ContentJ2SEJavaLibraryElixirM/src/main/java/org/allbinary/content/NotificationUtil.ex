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

defmodule NotificationUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(NotificationUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :notificationManager, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :notificationManager, JR.call(JR.call(ResourceUtil.jm_getInstance(), :jm_getContext, []), :jm_getSystemService, [Context.jstatic_NOTIFICATION_SERVICE()]))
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    NotificationUtil.jstatic_SINGLETON()
  end


  def jm_notify(this, p_command, p_resource, p_message) when (is_binary(p_resource) or is_nil(p_resource)) and (is_binary(p_message) or is_nil(p_message)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_context = JR.call(ResourceUtil.jm_getInstance(), :jm_getContext, [])
        l_intent = JR.call(CommandUriAction.jm_getInstance(), :jm_getIntent, [p_command])
        l_integer = JR.call(ResourceUtil.jm_getInstance(), :jm_getResourceId, [p_resource])
        l_notification = Notification.jnew(JR.call(l_integer, :jm_intValue, []), p_message, :os.system_time(:millisecond))
        l_pendingIntent = PendingIntent.jm_getActivity(l_context, 0, l_intent, 0)
        JR.call(l_notification, :jm_setLatestEventInfo, [l_context, JR.call(p_command, :jm_getLabel, []), p_message, l_pendingIntent])
        JR.call(JR.get(this, :notificationManager), :jm_notify, [JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [p_command]), l_notification])
    end)
  end
end


