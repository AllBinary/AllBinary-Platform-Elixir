# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.input

defmodule BuildMenuCompositeInterface do
  def jsuper(), do: JObject


  def jm_getCurrentScrollSelectionForm(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getCurrentScrollSelectionForm")})
    end)
  end


  def jm_setCurrentScrollSelectionForm(this, p_currentScrollSelectionForm) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :currentScrollSelectionForm, p_currentScrollSelectionForm)
      throw({:jexception, JR.exception("AbstractMethodError", "setCurrentScrollSelectionForm")})
    end)
  end


  def jm_getBuildingScrollSelectionForm(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "getBuildingScrollSelectionForm")})
    end)
  end
end


