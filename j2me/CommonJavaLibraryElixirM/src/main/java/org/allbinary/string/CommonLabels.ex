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

defmodule CommonLabels do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CommonLabels.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :WIDTH_LABEL, nil)
    JR.put(this, :HEIGHT_LABEL, nil)
    JR.put(this, :END_LABEL, nil)
    JR.put(this, :TOTAL_LABEL, nil)
    JR.put(this, :INDEX_LABEL, nil)
    JR.put(this, :START_LABEL, nil)
    JR.put(this, :COMMAND_LABEL, nil)
    JR.put(this, :NAME_LABEL, nil)
    JR.put(this, :START, nil)
    JR.put(this, :ELAPSED, nil)
    JR.put(this, :CURRENT, nil)
    JR.put(this, :NEXT, nil)
    JR.put(this, :ITEM_LABEL, nil)
    JR.put(this, :RESULT_, nil)
    JR.put(this, :COLON_SEP, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :WIDTH_LABEL, " Width: ")
        JR.rput(this, :HEIGHT_LABEL, " Height: ")
        JR.rput(this, :END_LABEL, "End: ")
        JR.rput(this, :TOTAL_LABEL, "Total: ")
        JR.rput(this, :INDEX_LABEL, "index: ")
        JR.rput(this, :START_LABEL, "Start: ")
        JR.rput(this, :COMMAND_LABEL, "Command: ")
        JR.rput(this, :NAME_LABEL, "Name: ")
        JR.rput(this, :START, JR.get(this, :START_LABEL))
        JR.rput(this, :ELAPSED, " Elapsed: ")
        JR.rput(this, :CURRENT, " Current: ")
        JR.rput(this, :NEXT, "Next")
        JR.rput(this, :ITEM_LABEL, "Item: ")
        JR.rput(this, :RESULT_, "Result: ")
        JR.rput(this, :COLON_SEP, ": ")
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
    CommonLabels.jstatic_instance()
  end
end


