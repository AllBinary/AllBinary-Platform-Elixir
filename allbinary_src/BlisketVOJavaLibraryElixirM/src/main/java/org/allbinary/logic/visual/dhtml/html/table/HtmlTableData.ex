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
# package org.allbinary.logic.visual.dhtml.html.table

defmodule HtmlTableData do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(HtmlTableData.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :LEFT, nil)
    JR.put(this, :RIGHT, nil)
    JR.put(this, :NONE, nil)
    JR.put(this, :TOP, nil)
    JR.put(this, :BOTTOM, nil)
    JR.put(this, :TOPBOT, nil)
    JR.put(this, :SIDES, nil)
    JR.put(this, :ALL, nil)
    JR.put(this, :BORDERED, nil)
    JR.put(this, :BASIC, nil)
    JR.put(this, :ROWS, nil)
    JR.put(this, :FRAMES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :LEFT, JR.get(CommonStrings.jm_getInstance(), :LEFT))
        JR.rput(this, :RIGHT, JR.get(CommonStrings.jm_getInstance(), :RIGHT))
        JR.rput(this, :NONE, "none")
        JR.rput(this, :TOP, "top")
        JR.rput(this, :BOTTOM, "bottom")
        JR.rput(this, :TOPBOT, "topbot")
        JR.rput(this, :SIDES, "sides")
        JR.rput(this, :ALL, "all")
        JR.rput(this, :BORDERED, "border")
        JR.rput(this, :BASIC, "basic")
        JR.rput(this, :ROWS, "rows")
        JR.rput(this, :FRAMES, JR.afrom([JR.get(this, :NONE), JR.get(this, :TOP), JR.get(this, :BOTTOM), JR.get(this, :TOPBOT), JR.get(this, :SIDES), JR.get(this, :ALL), JR.get(this, :BORDERED)]))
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
    HtmlTableData.jstatic_instance()
  end
end


