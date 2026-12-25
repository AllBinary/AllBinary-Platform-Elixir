# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.data.tree.dom

defmodule URIResolverStrings do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(URIResolverStrings.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :IMPORT_URL, nil)
    JR.put(this, :ATTEMPT, nil)
    JR.put(this, :BASE, nil)
    JR.put(this, :NEW_PATH, nil)
    JR.put(this, :NOTE, nil)
    JR.put(this, :URL_GLOBAL, nil)
    JR.put(this, :REQUIRED_EXTENSION, nil)
    JR.put(this, :RESOLVE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :IMPORT_URL, "/{import url}")
        JR.rput(this, :ATTEMPT, "attempt to use xsl:import: href=")
        JR.rput(this, :BASE, "\nBase= ")
        JR.rput(this, :NEW_PATH, "\nNew path= ")
        JR.rput(this, :NOTE, "\nNote: ")
        JR.rput(this, :URL_GLOBAL, " is a urlglobal")
        JR.rput(this, :REQUIRED_EXTENSION, "\nRequired Extension: ")
        JR.rput(this, :RESOLVE, "resolve")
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
    URIResolverStrings.jstatic_instance()
  end
end


