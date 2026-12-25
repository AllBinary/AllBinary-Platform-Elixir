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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

defmodule RemoveActionScriptItemJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Panel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_removeJButtonActionPerformed), do: ActionEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :genericProfileActionJPanel, nil)
    JR.put(this, :profileActionScriptConditionInterface, nil)
    JR.put(this, :removeJButton, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_genericProfileActionJPanel, p_profileActionScriptConditionInterface) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_genericProfileActionJPanel, p_profileActionScriptConditionInterface)
    this
  end

  def jinit(this, p_genericProfileActionJPanel, p_profileActionScriptConditionInterface) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Panel.jinit(this)
      jinitfields(this)
        __MODULE__.jm_initComponents(this)
        JR.rput(this, :genericProfileActionJPanel, p_genericProfileActionJPanel)
        JR.rput(this, :profileActionScriptConditionInterface, p_profileActionScriptConditionInterface)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :removeJButton, JButton.jnew())
        JR.implicit(this, __MODULE__, :jm_setLayout, [J.GridLayout.jnew()])
        JR.call(JR.get(this, :removeJButton), :jm_setText, ["Remove"])
        JR.call(JR.get(this, :removeJButton), :jm_addActionListener, [RemoveActionScriptItemJPanel_Anon_initComponents_1.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :removeJButton)])
    end)
  end


  def jm_removeJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_genericProfileAction = JR.call(JR.get(this, :genericProfileActionJPanel), :jm_getGenericProfileAction, [])
        if (l_genericProfileAction == nil) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["GenericProfileAction was null", this, "removeJButtonActionPerformed"])
            throw({:jreturn, nil})
        end
        JR.call(JR.call(l_genericProfileAction, :jm_getGenericProfileActionScript, []), :jm_removeCondition, [JR.get(this, :profileActionScriptConditionInterface)])
        JR.call(JR.get(this, :genericProfileActionJPanel), :jm_updateProfileActionUI, [])
    end)
  end
end


