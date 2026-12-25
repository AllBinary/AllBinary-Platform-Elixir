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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

defmodule ProfileActionScriptOutputFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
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


  def jm_getInstance(p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :profileActionScriptOutputInterface, nil)
        if (DomSearchHelper.jm_getNodeNoThrow(ImageActionScriptOutputData.jstatic_NAME(), JR.call(p_node, :jm_getChildNodes, [])) != nil) do
            JR.lset(f, :profileActionScriptOutputInterface, ImageActionScriptOutput.jnew(p_node))
        else
            throw({:jexception, JR.exception("Exception", "No Such ActionScript Output")})
        end
        throw({:jreturn, JR.lget(f, :profileActionScriptOutputInterface)})
    end)
  end
end


