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

defmodule WebAppUrlGlobals do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: UrlGlobalsInterface
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setWebappPath), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :path, nil)
    JR.put(this, :isWebappPathSet, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.put(this, :isWebappPathSet, false)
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
    JR.call(InitInfo.jm_getInstance(), :jm_isTesting, [])
  end


  def jm_getWebappPath(this) do
    _ = this
    JR.get(this, :path)
  end


  def jm_setWebappPath(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :path, p_path)
        JR.lset(f, :path, JR.lget(f, :path))
        JR.put(this, :isWebappPathSet, true)
    end)
  end

  def jm_setWebappPath(this, a1), do: JR.scall(UrlGlobalsInterface, :jm_setWebappPath, [this, a1])


  def jm_getTestHtmlPath(this) do
    _ = this
    JR.call(InitInfo.jm_getInstance(), :jm_getTestHtmlPath, [])
  end


  def jm_getMainPath(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_mainPath = JR.call(InitInfo.jm_getInstance(), :jm_getMainPath, [])
        if !JR.call(StringValidationUtil.jm_getInstance(), :jm_isEmpty, [l_mainPath]) do
            throw({:jreturn, l_mainPath})
        else
            if JR.get(this, :isWebappPathSet) do
            throw({:jreturn, JR.call(this, :jm_getWebappPath, [])})
        else
            throw({:jexception, JR.exception("Exception", "Webapp Path is not set")})
        end
        end
    end)
  end
end


