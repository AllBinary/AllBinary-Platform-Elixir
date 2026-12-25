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
# package org.allbinary.logic.visual.dhtml.html.input

defmodule HtmlInputData do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(HtmlInputData.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :TEXT, nil)
    JR.put(this, :RADIO, nil)
    JR.put(this, :CHECKBOX, nil)
    JR.put(this, :HIDDEN, nil)
    JR.put(this, :IMAGE, nil)
    JR.put(this, :PASSWORD, nil)
    JR.put(this, :RESET, nil)
    JR.put(this, :SUBMIT, nil)
    JR.put(this, :TYPES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :TEXT, "text")
        JR.rput(this, :RADIO, "radio")
        JR.rput(this, :CHECKBOX, "checkbox")
        JR.rput(this, :HIDDEN, "hidden")
        JR.rput(this, :IMAGE, "image")
        JR.rput(this, :PASSWORD, "password")
        JR.rput(this, :RESET, "reset")
        JR.rput(this, :SUBMIT, "submit")
        JR.rput(this, :TYPES, JR.afrom([JR.get(this, :TEXT), JR.get(this, :RADIO), JR.get(this, :CHECKBOX), JR.get(this, :HIDDEN), JR.get(this, :IMAGE), JR.get(this, :PASSWORD), JR.get(this, :RADIO), JR.get(this, :RESET), JR.get(this, :SUBMIT)]))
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
    HtmlInputData.jstatic_instance()
  end
end


