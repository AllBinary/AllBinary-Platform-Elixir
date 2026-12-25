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
# package org.allbinary.input.automation.actions.script.condition.processors

defmodule BasicProfileActionScriptProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ProfileActionScriptItem
  def jinterfaces(), do: [ProfileActionScriptProcessorInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_actionPerformed), do: ActionEvent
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
        ProfileActionScriptItem.jinit(this, p_label, p_node)
        BasicProfileActionScriptProcessor.jinitfields(this)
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
        ProfileActionScriptItem.jinit(this, p_label)
        BasicProfileActionScriptProcessor.jinitfields(this)
    end)
  end


  def jm_actionPerformed(this, p_actionEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ProfileActionScriptItem, :jm_actionPerformed, [this, p_actionEvent])
        if (JR.call(JR.call(p_actionEvent, :jm_getActionCommand, []), :jm_compareTo, [ProfileActionScriptItem.jstatic_DELETE()]) == 0) do
            if JR.instance_of(JR.call(this, :jm_getParent, []), ProfileActionScriptConditionInterface) do
                l_profileActionScriptConditionInterface = JR.call(this, :jm_getParent, [])
                JR.call(l_profileActionScriptConditionInterface, :jm_removeProcessor, [this])
                JR.call(JR.call(JTreeInterfaceFactory.jm_getInstance(), :jm_getJTreeInterface, []), :jm_updateJTree, [])
            end
        end
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(p_document, :jm_createElement, [GenericProfileActionScriptProcessorData.jstatic_NAME()])
        throw({:jreturn, l_node})
    end)
  end
end


