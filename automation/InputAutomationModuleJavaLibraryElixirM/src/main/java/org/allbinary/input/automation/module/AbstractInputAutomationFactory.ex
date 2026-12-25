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
# package org.allbinary.input.automation.module

defmodule AbstractInputAutomationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: InputAutomationModuleFactoryInterface
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :jPanel, nil)
    JR.put(this, :helpSet, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_name, p_jPanel, p_helpSet) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_jPanel, p_helpSet)
    this
  end

  def jinit(this, p_name, p_jPanel, p_helpSet) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      InputAutomationModuleFactoryInterface.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.rput(this, :jPanel, p_jPanel)
        JR.rput(this, :helpSet, p_helpSet)
    end)
  end


  def jnew(p_name, p_jPanel) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_jPanel)
    this
  end

  def jinit(this, p_name, p_jPanel) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      InputAutomationModuleFactoryInterface.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.rput(this, :jPanel, p_jPanel)
        l_url = JR.call(JR.class_name(this), :jm_getResource, ["/help/Help.hs"])
        JR.rput(this, :helpSet, JR.call(JavaHelpUtil.jm_getInstance(), :jm_getHelpSet, [l_url]))
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_getConfigurationJPanel(this) do
    _ = this
    JR.get(this, :jPanel)
  end


  def jm_getHelpSet(this) do
    _ = this
    JR.get(this, :helpSet)
  end
end


