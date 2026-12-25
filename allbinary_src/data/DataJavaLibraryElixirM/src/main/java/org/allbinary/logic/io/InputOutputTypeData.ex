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
# package org.allbinary.logic.io

defmodule InputOutputTypeData do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(InputOutputTypeData.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NAME, nil)
    JR.put(this, :FILE, nil)
    JR.put(this, :RESPONSE, nil)
    JR.put(this, :DB, nil)
    JR.put(this, :JSP, nil)
    JR.put(this, :JSP_FRAGMENT, nil)
    JR.put(this, :PHP, nil)
    JR.put(this, :ASP, nil)
    JR.put(this, :PL, nil)
    JR.put(this, :DEFAULT, nil)
    JR.put(this, :DEFAULT_FRAGMENT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NAME, "INPUT_OUTPUT_TYPE_NAME")
        JR.rput(this, :FILE, "INPUT_OUTPUT_TYPE_FILE")
        JR.rput(this, :RESPONSE, "INPUT_OUTPUT_TYPE_RESPONSE")
        JR.rput(this, :DB, "INPUT_OUTPUT_TYPE_DB")
        JR.rput(this, :JSP, "jsp")
        JR.rput(this, :JSP_FRAGMENT, "jspf")
        JR.rput(this, :PHP, "php")
        JR.rput(this, :ASP, "asp")
        JR.rput(this, :PL, "pl")
        JR.rput(this, :DEFAULT, JR.get(this, :JSP))
        JR.rput(this, :DEFAULT_FRAGMENT, JR.get(this, :JSP_FRAGMENT))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    InputOutputTypeData.jstatic_instance()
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
        nil
    end)
  end
end


