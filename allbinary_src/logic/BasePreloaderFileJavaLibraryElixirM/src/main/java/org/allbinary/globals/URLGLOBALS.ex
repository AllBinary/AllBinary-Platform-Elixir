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
# package org.allbinary.globals

defmodule URLGLOBALS do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_init, 1), do: true
  def jstatic_method?(:jm_isTestingMode, 0), do: true
  def jstatic_method?(:jm_getWebappPath, 0), do: true
  def jstatic_method?(:jm_getTestHtmlPath, 0), do: true
  def jstatic_method?(:jm_getMainPath, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_urlGlobalsInterface(), do: JR.static_get(__MODULE__, :urlGlobalsInterface, fn -> nil end)
  def jstatic_set_urlGlobalsInterface(value), do: JR.static_put(__MODULE__, :urlGlobalsInterface, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :urlGlobalsInterface, fn -> jstatic_set_urlGlobalsInterface(AppUrlGlobals.jstatic_NULL_APP_URL_GLOBALS()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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


  def jm_init(p_urlGlobalsInterface) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        URLGLOBALS.jstatic_set_urlGlobalsInterface(p_urlGlobalsInterface)
    end)
  end


  def jm_isTestingMode() do
    JR.class_init(__MODULE__)
    JR.call(URLGLOBALS.jstatic_urlGlobalsInterface(), :jm_isTestingMode, [])
  end


  def jm_getWebappPath() do
    JR.class_init(__MODULE__)
    JR.call(URLGLOBALS.jstatic_urlGlobalsInterface(), :jm_getWebappPath, [])
  end


  def jm_getTestHtmlPath() do
    JR.class_init(__MODULE__)
    JR.call(URLGLOBALS.jstatic_urlGlobalsInterface(), :jm_getTestHtmlPath, [])
  end


  def jm_getMainPath() do
    JR.class_init(__MODULE__)
    JR.call(URLGLOBALS.jstatic_urlGlobalsInterface(), :jm_getMainPath, [])
  end
end


