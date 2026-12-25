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

defmodule CategoryData do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CategoryData.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :PARENT, nil)
    JR.put(this, :NAME, nil)
    JR.put(this, :PATH, nil)
    JR.put(this, :LABEL, nil)
    JR.put(this, :VIEW, nil)
    JR.put(this, :LEVEL, nil)
    JR.put(this, :REQUEST, nil)
    JR.put(this, :ROOTCATEGORY, nil)
    JR.put(this, :UNCRYPTED_EXTENSION, nil)
    JR.put(this, :ENCRYPTED_EXTENSION, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :PARENT, "CATEGORY_PARENT")
        JR.rput(this, :NAME, "CATEGORY_NAME")
        JR.rput(this, :PATH, "CATEGORY_PATH")
        JR.rput(this, :LABEL, "CATEGORY_LABEL")
        JR.rput(this, :VIEW, "CATEGORY_VIEW_CATEGORY")
        JR.rput(this, :LEVEL, "CATEGORY_LEVEL")
        JR.rput(this, :REQUEST, "request")
        JR.rput(this, :ROOTCATEGORY, "Category")
        JR.rput(this, :UNCRYPTED_EXTENSION, JR.get(CommonDataFileStrings.jm_getInstance(), :UNCRYPTED_EXTENSION))
        JR.rput(this, :ENCRYPTED_EXTENSION, JR.get(CommonDataFileStrings.jm_getInstance(), :ENCRYPTED_EXTENSION))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    CategoryData.jstatic_instance()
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


