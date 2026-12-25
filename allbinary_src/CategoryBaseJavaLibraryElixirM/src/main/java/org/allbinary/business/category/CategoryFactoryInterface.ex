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

defmodule CategoryFactoryInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getRootInstance), do: AbPath
  def jparam_type(:jm_getRootInstanceFromNode), do: Node
  def jparam_type(_), do: nil



  def jm_getRootInstance(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getRootInstance")})
    end)
  end


  def jm_getRootInstance(this, p_categoryPath) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getRootInstance")})
    end)
  end


  def jm_getRootInstanceFromNode(this, p_node) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getRootInstanceFromNode")})
    end)
  end


  def jm_getInstance(this, p_rootCategoryInterface, p_parentCategoryInterface, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getInstance")})
    end)
  end

  def jm_getInstance(this, p_rootCategoryInterface, p_parentCategoryInterface, p_node) do
    cond do
      JR.instance_of(p_node, Node) -> jm_getInstance__LCategoryInterface_2LCategoryInterface_2LNode_2(this, p_rootCategoryInterface, p_parentCategoryInterface, p_node)
      true -> jm_getInstance__LCategoryInterface_2LCategoryInterface_2LHashMap_2(this, p_rootCategoryInterface, p_parentCategoryInterface, p_node)
    end
  end

  # Java overload getInstance(CategoryInterface rootCategoryInterface, CategoryInterface parentCategoryInterface, HashMap categoryPropertiesHashMap) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_getInstance__LCategoryInterface_2LCategoryInterface_2LString_2(this, p_rootCategoryInterface, p_parentCategoryInterface, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getInstance")})
    end)
  end

  def jm_getInstance__LCategoryInterface_2LCategoryInterface_2LNode_2(this, p_rootCategoryInterface, p_parentCategoryInterface, p_node) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getInstance")})
    end)
  end

  def jm_getInstance__LCategoryInterface_2LCategoryInterface_2LHashMap_2(this, p_rootCategoryInterface, p_parentCategoryInterface, p_categoryPropertiesHashMap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getInstance")})
    end)
  end


end


