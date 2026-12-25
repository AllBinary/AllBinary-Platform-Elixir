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
# package org.allbinary.string

defmodule CommonStateStrings do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CommonStateStrings.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :CONTEXT, nil)
    JR.put(this, :FINISH, nil)
    JR.put(this, :CREATE, nil)
    JR.put(this, :START, nil)
    JR.put(this, :RESTART, nil)
    JR.put(this, :RESUME, nil)
    JR.put(this, :PAUSE, nil)
    JR.put(this, :STOP, nil)
    JR.put(this, :DESTROY, nil)
    JR.put(this, :BIND, nil)
    JR.put(this, :ON_SAVE_INSTANCE_STATE, nil)
    JR.put(this, :ON_START_COMMAND, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :CONTEXT, "Context: ")
        JR.rput(this, :FINISH, "finish")
        JR.rput(this, :CREATE, "onCreate")
        JR.rput(this, :START, "onStart")
        JR.rput(this, :RESTART, "onRestart")
        JR.rput(this, :RESUME, "onResume")
        JR.rput(this, :PAUSE, "onPause")
        JR.rput(this, :STOP, "onStop")
        JR.rput(this, :DESTROY, "onDestroy")
        JR.rput(this, :BIND, "onBind")
        JR.rput(this, :ON_SAVE_INSTANCE_STATE, "onSaveInstanceState")
        JR.rput(this, :ON_START_COMMAND, "onStartCommand")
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
    CommonStateStrings.jstatic_instance()
  end
end


