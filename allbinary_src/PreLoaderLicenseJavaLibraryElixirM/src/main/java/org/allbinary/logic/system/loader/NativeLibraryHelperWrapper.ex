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
# package org.allbinary.logic.system.loader

defmodule NativeLibraryHelperWrapper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setLibraryName), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :libraryName, nil)
    JR.put(this, :loader, nil)
    JR.put(this, :anyType, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_libraryName) when (is_binary(p_libraryName) or is_nil(p_libraryName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_libraryName)
    this
  end

  def jinit(this, p_libraryName) when (is_binary(p_libraryName) or is_nil(p_libraryName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setLibraryName, [p_libraryName])
    end)
  end


  def jm_load(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_params = JR.anew(1, nil)
        JR.aset(l_params, 0, JR.call(this, :jm_getLibraryName, []))
        l_classes = JR.anew(1, nil)
        JR.aset(l_classes, 0, JR.class_name(JR.call(this, :jm_getLibraryName, [])))
        JR.rput(this, :loader, NativeLibraryClassLoader.jnew(JR.call(JR.class_name(this), :jm_getClassLoader, [])))
        l_myClass = JR.call(JR.get(this, :loader), :jm_loadClass, ["dynamic.NativeLibraryHelper"])
        l_constructor = JR.call(l_myClass, :jm_getConstructor, [l_classes])
        JR.rput(this, :anyType, JR.call(l_constructor, :jm_newInstance, [l_params]))
        l_commonStrings = CommonStrings.jm_getInstance()
        l_method = JR.call(JR.class_name(JR.get(this, :anyType)), :jm_getMethod, [JR.get(l_commonStrings, :LOAD), nil])
        JR.call(l_method, :jm_invoke, [JR.get(this, :anyType), nil])
    end)
  end


  def jm_unload(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :anyType, nil)
        JR.rput(this, :loader, nil)
        J.System.jm_gc()
        J.System.jm_gc()
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, "Library: " <> JR.str(JR.call(this, :jm_getLibraryName, []))})
    end)
  end


  def jm_getLibraryName(this) do
    _ = this
    JR.get(this, :libraryName)
  end


  def jm_setLibraryName(this, p_libraryName) when (is_binary(p_libraryName) or is_nil(p_libraryName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :libraryName, p_libraryName)
    end)
  end
end


