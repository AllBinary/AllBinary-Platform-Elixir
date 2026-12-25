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

defmodule BasicProfileActionScriptOutput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicProfileActionScriptProcessor
  def jinterfaces(), do: [ProfileActionScriptOutputInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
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


  def jnew(p_label, p_node) when (is_binary(p_label) or is_nil(p_label)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label, p_node)
    this
  end

  def jinit(this, p_label, p_node) when (is_binary(p_label) or is_nil(p_label)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicProfileActionScriptProcessor.jinit(this, p_label, p_node)
        BasicProfileActionScriptOutput.jinitfields(this)
    end)
  end


  def jnew(p_label) when (is_binary(p_label) or is_nil(p_label)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label)
    this
  end

  def jinit(this, p_label) when (is_binary(p_label) or is_nil(p_label)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicProfileActionScriptProcessor.jinit(this, p_label)
        BasicProfileActionScriptOutput.jinitfields(this)
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(p_document, :jm_createElement, [GenericProfileActionScriptOutputData.jstatic_NAME()])
        throw({:jreturn, l_node})
    end)
  end
end


