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

defmodule CommonStrings do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CommonStrings.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :EMPTY, nil)
    JR.put(this, :CREATE_IMAGE, nil)
    JR.put(this, :PLEASE_WAIT, nil)
    JR.put(this, :PLEASE_WAIT_FOR_SERVER, nil)
    JR.put(this, :PERIODS, nil)
    JR.put(this, :LOADING, nil)
    JR.put(this, :CONSTRUCTOR, nil)
    JR.put(this, :START, nil)
    JR.put(this, :END, nil)
    JR.put(this, :EXCEPTION, nil)
    JR.put(this, :EXCEPTION_LABEL, nil)
    JR.put(this, :CLEANUP, nil)
    JR.put(this, :INIT, nil)
    JR.put(this, :CLOSE, nil)
    JR.put(this, :UP, nil)
    JR.put(this, :DOWN, nil)
    JR.put(this, :LEFT, nil)
    JR.put(this, :RIGHT, nil)
    JR.put(this, :DIRECTION_NAME, nil)
    JR.put(this, :CREATE, nil)
    JR.put(this, :REMOVE, nil)
    JR.put(this, :UPDATE, nil)
    JR.put(this, :DELETE, nil)
    JR.put(this, :delete, nil)
    JR.put(this, :LOAD, nil)
    JR.put(this, :SAVE, nil)
    JR.put(this, :ADD, nil)
    JR.put(this, :DROP, nil)
    JR.put(this, :INSERT, nil)
    JR.put(this, :VISIT, nil)
    JR.put(this, :START_METHOD_NAME, nil)
    JR.put(this, :END_METHOD_NAME, nil)
    JR.put(this, :GET, nil)
    JR.put(this, :PROCESS, nil)
    JR.put(this, :GET_INSTANCE, nil)
    JR.put(this, :GET_LIST, nil)
    JR.put(this, :RUN, nil)
    JR.put(this, :START_RUNNABLE, nil)
    JR.put(this, :RUNNING, nil)
    JR.put(this, :END_RUNNABLE, nil)
    JR.put(this, :DISABLE, nil)
    JR.put(this, :ENABLE, nil)
    JR.put(this, :SUCCESS, nil)
    JR.put(this, :FAILURE, nil)
    JR.put(this, :NOT_IMPLEMENTED, nil)
    JR.put(this, :UNKNOWN, nil)
    JR.put(this, :ON_EVENT, nil)
    JR.put(this, :IS_VALID, nil)
    JR.put(this, :TOSTRING, nil)
    JR.put(this, :ADD_LISTENER, nil)
    JR.put(this, :REMOVE_LISTENER, nil)
    JR.put(this, :SIZE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :EMPTY, "Empty")
        JR.rput(this, :CREATE_IMAGE, "createImage")
        JR.rput(this, :PLEASE_WAIT, "Please Wait")
        JR.rput(this, :PLEASE_WAIT_FOR_SERVER, "Please Wait Getting Data From Server...")
        JR.rput(this, :PERIODS, "...")
        JR.rput(this, :LOADING, "Loading...")
        JR.rput(this, :CONSTRUCTOR, "Constructor")
        JR.rput(this, :START, "Start")
        JR.rput(this, :END, "End")
        JR.rput(this, :EXCEPTION, "Exception")
        JR.rput(this, :EXCEPTION_LABEL, "Exception: ")
        JR.rput(this, :CLEANUP, "cleanup")
        JR.rput(this, :INIT, "init")
        JR.rput(this, :CLOSE, "close")
        JR.rput(this, :UP, "up")
        JR.rput(this, :DOWN, "down")
        JR.rput(this, :LEFT, "left")
        JR.rput(this, :RIGHT, "right")
        JR.rput(this, :DIRECTION_NAME, JR.afrom([JR.get(this, :DOWN), JR.get(this, :LEFT), JR.get(this, :RIGHT), JR.get(this, :UP)]))
        JR.rput(this, :CREATE, "Create")
        JR.rput(this, :REMOVE, "Remove")
        JR.rput(this, :UPDATE, "Update")
        JR.rput(this, :DELETE, "Delete")
        JR.rput(this, :delete, "delete")
        JR.rput(this, :LOAD, "load")
        JR.rput(this, :SAVE, "save")
        JR.rput(this, :ADD, "Add")
        JR.rput(this, :DROP, "Drop")
        JR.rput(this, :INSERT, "Insert")
        JR.rput(this, :VISIT, "visit")
        JR.rput(this, :START_METHOD_NAME, JR.get(this, :START))
        JR.rput(this, :END_METHOD_NAME, "end")
        JR.rput(this, :GET, "get")
        JR.rput(this, :PROCESS, "process")
        JR.rput(this, :GET_INSTANCE, "getInstance")
        JR.rput(this, :GET_LIST, "getList")
        JR.rput(this, :RUN, "run")
        JR.rput(this, :START_RUNNABLE, "Start Runnable")
        JR.rput(this, :RUNNING, "Running")
        JR.rput(this, :END_RUNNABLE, "End Runnable")
        JR.rput(this, :DISABLE, "disable")
        JR.rput(this, :ENABLE, "enable")
        JR.rput(this, :SUCCESS, "Command Success")
        JR.rput(this, :FAILURE, "Command Failed")
        JR.rput(this, :NOT_IMPLEMENTED, "Not Implemented")
        JR.rput(this, :UNKNOWN, "Unknown")
        JR.rput(this, :ON_EVENT, "onEvent")
        JR.rput(this, :IS_VALID, "isValid")
        JR.rput(this, :TOSTRING, "toString")
        JR.rput(this, :ADD_LISTENER, "addListener")
        JR.rput(this, :REMOVE_LISTENER, "removeListener")
        JR.rput(this, :SIZE, "size")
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
    CommonStrings.jstatic_instance()
  end
end


