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
# package org.allbinary.logic.system.security.licensing

defmodule LockedFeatureNotificationUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_fireWithColor), do: BasicColor
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LockedFeatureNotificationUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :gameNotificationEvent, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gameNotificationEvent, GameNotificationEvent.jnew(this, JR.get(LicenseStrings.jm_getInstance(), :LOCKED), JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [3]), JR.get(BasicColorFactory.jm_getInstance(), :RED), JR.get(BooleanFactory.jm_getInstance(), :FALSE)))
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
    LockedFeatureNotificationUtil.jstatic_instance()
  end


  def jm_fire(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(PrimaryPlayerQueueFactory.jm_getInstance(), :jm_add, [ErrorSound.jm_getInstance()])
        JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :gameNotificationEvent)])
    end)
  end


  def jm_fireWithColor(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(PrimaryPlayerQueueFactory.jm_getInstance(), :jm_add, [ErrorSound.jm_getInstance()])
        JR.call(JR.get(this, :gameNotificationEvent), :jm_setBasicColorP, [p_basicColor])
        JR.call(GameNotificationEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :gameNotificationEvent)])
    end)
  end
end


