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
# package org.allbinary.media.image.search

defmodule ImageComparisonSearchResultsEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryEventObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setImageComparisonSearch), do: ImageComparisonSearch
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :imageComparisonSearch, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_anyType, p_imageComparisonSearch) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_anyType, p_imageComparisonSearch)
    this
  end

  def jinit(this, p_anyType, p_imageComparisonSearch) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryEventObject.jinit(this, p_anyType)
        ImageComparisonSearchResultsEvent.jinitfields(this)
        __MODULE__.jm_setImageComparisonSearch(this, p_imageComparisonSearch)
    end)
  end


  def jm_getImageComparisonSearch(this) do
    _ = this
    JR.get(this, :imageComparisonSearch)
  end


  def jm_setImageComparisonSearch(this, p_imageComparisonSearch) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :imageComparisonSearch, p_imageComparisonSearch)
    end)
  end
end


