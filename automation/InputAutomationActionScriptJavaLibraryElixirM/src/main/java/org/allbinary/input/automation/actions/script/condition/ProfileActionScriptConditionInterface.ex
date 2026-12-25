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
# package org.allbinary.input.automation.actions.script.condition

defmodule ProfileActionScriptConditionInterface do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ProfileActionScriptNodeInterface, CustomTreeNodeInterface, ProfileActionScriptItemInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addProcessor), do: ProfileActionScriptProcessorInterface
  def jparam_type(:jm_removeProcessor), do: ProfileActionScriptProcessorInterface
  def jparam_type(:jm_shouldProcess), do: J.Long
  def jparam_type(_), do: nil



  def jm_addProcessor(this, p_profileActionProcessorInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "addProcessor")})
    end)
  end


  def jm_removeProcessor(this, p_profileActionProcessorInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "removeProcessor")})
    end)
  end


  def jm_shouldProcess(this, p_frame) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "shouldProcess")})
    end)
  end
end


