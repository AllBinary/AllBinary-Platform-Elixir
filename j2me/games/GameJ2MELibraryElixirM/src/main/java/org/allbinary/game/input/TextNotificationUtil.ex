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

defmodule TextNotificationUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_fireError), do: String
  def jparam_type(:jm_fireNew), do: String
  def jparam_type(:jm_fireSuccess), do: String
  def jparam_type(:jm_fire), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TextNotificationUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :TWO, nil)
    JR.put(this, :FALSE, nil)
    JR.put(this, :gameNotificationEventHandler, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :TWO, JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [2]))
        JR.rput(this, :FALSE, JR.get(BooleanFactory.jm_getInstance(), :FALSE))
        JR.rput(this, :gameNotificationEventHandler, GameNotificationEventHandler.jm_getInstance())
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
    TextNotificationUtil.jstatic_instance()
  end


  def jm_fireError(this, p_message) when (is_binary(p_message) or is_nil(p_message)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(PrimaryPlayerQueueFactory.jm_getInstance(), :jm_add, [ErrorSound.jm_getInstance()])
        JR.call(this, :jm_fire, [p_message])
    end)
  end


  def jm_fireNew(this, p_message) when (is_binary(p_message) or is_nil(p_message)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(PrimaryPlayerQueueFactory.jm_getInstance(), :jm_add, [SelectSound.jm_getInstance()])
        JR.call(this, :jm_fire, [p_message])
    end)
  end


  def jm_fireSuccess(this, p_message) when (is_binary(p_message) or is_nil(p_message)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(PrimaryPlayerQueueFactory.jm_getInstance(), :jm_add, [SelectSound.jm_getInstance()])
        JR.call(this, :jm_fire, [p_message])
    end)
  end


  def jm_fire(this, p_message) when (is_binary(p_message) or is_nil(p_message)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameNotificationEvent = GameNotificationEvent.jnew(this, p_message, JR.get(this, :TWO), JR.get(BasicColorFactory.jm_getInstance(), :RED), JR.get(this, :FALSE))
        JR.call(JR.get(this, :gameNotificationEventHandler), :jm_fireEvent, [l_gameNotificationEvent])
    end)
  end
end


