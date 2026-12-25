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
# package org.allbinary.logic.control.contraints.display.browser

defmodule DisplayInBrowserContraints do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DisplayInBrowserContraintsInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setMountedLink), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :frameable, false)
    JR.put(this, :mountable, false)
    JR.put(this, :quickFrameable, false)
    JR.put(this, :mountedLink, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_node)
    this
  end

  def jinit(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_isMountable(this) do
    _ = this
    JR.get(this, :mountable)
  end


  def jm_setMountable(this, p_mountable) when is_boolean(p_mountable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :mountable, p_mountable)
    end)
  end


  def jm_isFrameable(this) do
    _ = this
    JR.get(this, :frameable)
  end


  def jm_setFrameable(this, p_frameable) when is_boolean(p_frameable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :frameable, p_frameable)
    end)
  end


  def jm_isQuickFrameable(this) do
    _ = this
    JR.get(this, :quickFrameable)
  end


  def jm_setQuickFrameable(this, p_quickFrameable) when is_boolean(p_quickFrameable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :quickFrameable, p_quickFrameable)
    end)
  end


  def jm_getMountedLink(this) do
    _ = this
    JR.get(this, :mountedLink)
  end


  def jm_setMountedLink(this, p_mountedLink) when (is_binary(p_mountedLink) or is_nil(p_mountedLink)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :mountedLink, p_mountedLink)
    end)
  end
end


