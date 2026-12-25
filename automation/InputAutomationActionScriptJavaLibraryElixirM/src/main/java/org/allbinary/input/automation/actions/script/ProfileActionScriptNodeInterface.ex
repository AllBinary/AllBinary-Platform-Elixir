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
# package org.allbinary.input.automation.actions.script

defmodule ProfileActionScriptNodeInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [DomNodeInterface, MutableTreeNode]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addCondition), do: ProfileActionScriptNodeInterface
  def jparam_type(:jm_removeCondition), do: ProfileActionScriptNodeInterface
  def jparam_type(_), do: nil



  def jm_addCondition(this, p_profileActionConditionInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "addCondition")})
    end)
  end


  def jm_removeCondition(this, p_profileActionConditionInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "removeCondition")})
    end)
  end
end


