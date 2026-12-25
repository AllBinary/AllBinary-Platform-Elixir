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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel

defmodule ImageActionScriptOutputJPanel_Anon_initComponents_3 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AbstractListModel
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :strings, nil)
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
        AbstractListModel.jinit(this)
        ImageActionScriptOutputJPanel_Anon_initComponents_3.jinitfields(this)
        JR.rput(this, :strings, JR.afrom(["Item 1", "Item 2", "Item 3", "Item 4", "Item 5"]))
    end)
  end


  def jm_getSize(this) do
    _ = this
    JR.alength(JR.get(this, :strings))
  end


  def jm_getElementAt(this, p_i) when is_integer(p_i) do
    _ = this
    JR.aget(JR.get(this, :strings), p_i)
  end

  def jm_getElementAt(this, a1), do: JR.scall(AbstractListModel, :jm_getElementAt, [this, a1])
end


