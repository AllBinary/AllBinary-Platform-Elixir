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

#implements
defmodule AppUrlGlobals do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: UrlGlobalsInterface
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setWebappPath), do: String
  def jparam_type(_), do: nil

def jstatic_NULL_APP_URL_GLOBALS(), do: JR.static_get(__MODULE__, :NULL_APP_URL_GLOBALS, fn -> nil end)
  def jstatic_set_NULL_APP_URL_GLOBALS(value), do: JR.static_put(__MODULE__, :NULL_APP_URL_GLOBALS, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_APP_URL_GLOBALS, fn -> jstatic_set_NULL_APP_URL_GLOBALS(AppUrlGlobals.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :path, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, SynchObject.jnew())
        JR.rput(this, :path, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
    nil
  end

  def jinit(this) do
    UrlGlobalsInterface.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_isTestingMode(this) do
    _ = this
    false
  end


  def jm_getWebappPath(this) do
    _ = this
    JR.get(this, :path)
  end


  def jm_setWebappPath(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.rput(this, :path, p_path)
            if !((String.ends_with?(JR.get(this, :path), "\\") || String.ends_with?(JR.get(this, :path), "/"))) do
                JR.rput(this, :path, JR.str(JR.get(this, :path)) <> "\\")
            end
        end)
    end)
  end

  def jm_setWebappPath(this, a1), do: JR.scall(UrlGlobalsInterface, :jm_setWebappPath, [this, a1])


  def jm_getTestHtmlPath(this) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end


  def jm_getMainPath(this) do
    _ = this
    JR.get(this, :path)
  end
end


