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
# package org.allbinary.business.category

defmodule CategoryInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [TableMappingInterface, ValidationInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addChildProperty), do: CategoryPropertiesInterface
  def jparam_type(:jm_addChild), do: CategoryInterface
  def jparam_type(:jm_removeChild), do: CategoryInterface
  def jparam_type(:jm_setProperties), do: CategoryPropertiesInterface
  def jparam_type(:jm_setHierarchy), do: CategoryHierarchyInterface
  def jparam_type(_), do: nil



  def jm_getChildNodes(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getChildNodes")})
    end)
  end


  def jm_addChildProperty(this, p_categoryPropertiesInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "addChildProperty")})
    end)
  end


  def jm_addChild(this, p_categoryInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "addChild")})
    end)
  end


  def jm_removeChild(this, p_categoryInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "removeChild")})
    end)
  end


  def jm_isLeaf(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "isLeaf")})
    end)
  end


  def jm_getProperties(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getProperties")})
    end)
  end


  def jm_setProperties(this, p_categoryPropertiesInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setProperties")})
    end)
  end


  def jm_getHierarchy(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getHierarchy")})
    end)
  end


  def jm_setHierarchy(this, p_categoryHierarchyInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "setHierarchy")})
    end)
  end


  def jm_getPath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getPath")})
    end)
  end


  def jm_getFilePath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getFilePath")})
    end)
  end


  def jm_getWebAppPath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getWebAppPath")})
    end)
  end


  def jm_getRootFilePath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getRootFilePath")})
    end)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "log")})
    end)
  end
end


