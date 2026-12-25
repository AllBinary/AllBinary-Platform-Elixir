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
# package org.allbinary.graphics.j2me.workarea.WorkAreaJPanel

defmodule WorkAreaJPanel_Anon_initComponents_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: J.KeyAdapter
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_keyTyped), do: J.KeyEvent
  def jparam_type(:jm_keyPressed), do: J.KeyEvent
  def jparam_type(:jm_keyReleased), do: J.KeyEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        J.KeyAdapter.jinit(this)
        WorkAreaJPanel_Anon_initComponents_1.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_keyTyped(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :jouter), :jm_innerJPanelKeyTyped, [p_evt])
    end)
  end


  def jm_keyPressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :jouter), :jm_innerJPanelKeyPressed, [p_evt])
    end)
  end


  def jm_keyReleased(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :jouter), :jm_innerJPanelKeyReleased, [p_evt])
    end)
  end
end


