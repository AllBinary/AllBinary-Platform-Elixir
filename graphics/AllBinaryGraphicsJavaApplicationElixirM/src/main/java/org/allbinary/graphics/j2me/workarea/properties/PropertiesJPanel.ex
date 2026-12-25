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
# package org.allbinary.graphics.j2me.workarea.properties

defmodule PropertiesJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_set), do: JPanel
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :rotateJButton, nil)
    JR.put(this, :copyVerticalJButton, nil)
    JR.put(this, :leftJButton, nil)
    JR.put(this, :rotateJPanel, nil)
    JR.put(this, :angleJTextField, nil)
    JR.put(this, :workAreaPropertiesJPanel, nil)
    JR.put(this, :modifierJPanel, nil)
    JR.put(this, :upJButton, nil)
    JR.put(this, :jPanel8, nil)
    JR.put(this, :downJButton, nil)
    JR.put(this, :jPanel7, nil)
    JR.put(this, :rightJButton, nil)
    JR.put(this, :copyHorizontalJButton, nil)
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
      JPanel.jinit(this)
      jinitfields(this)
        __MODULE__.jm_initComponents(this)
    end)
  end


  def jm_set(this, p_panel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :workAreaPropertiesJPanel), :jm_add, [p_panel])
        JR.call(this, :jm_repaint, [])
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :workAreaPropertiesJPanel, JPanel.jnew())
        JR.rput(this, :modifierJPanel, JPanel.jnew())
        JR.rput(this, :copyVerticalJButton, JButton.jnew())
        JR.rput(this, :copyHorizontalJButton, JButton.jnew())
        JR.rput(this, :rotateJPanel, JPanel.jnew())
        JR.rput(this, :rotateJButton, JButton.jnew())
        JR.rput(this, :angleJTextField, JTextField.jnew())
        JR.rput(this, :jPanel7, JPanel.jnew())
        JR.rput(this, :upJButton, JButton.jnew())
        JR.rput(this, :downJButton, JButton.jnew())
        JR.rput(this, :jPanel8, JPanel.jnew())
        JR.rput(this, :leftJButton, JButton.jnew())
        JR.rput(this, :rightJButton, JButton.jnew())
        JR.implicit(this, __MODULE__, :jm_setLayout, [J.GridLayout.jnew(2, 1)])
        JR.call(JR.get(this, :workAreaPropertiesJPanel), :jm_setLayout, [J.GridLayout.jnew()])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :workAreaPropertiesJPanel)])
        JR.call(JR.get(this, :modifierJPanel), :jm_setLayout, [J.GridLayout.jnew(6, 0)])
        JR.call(JR.get(this, :copyVerticalJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :copyVerticalJButton), :jm_setText, ["Copy Vertical"])
        JR.call(JR.get(this, :modifierJPanel), :jm_add, [JR.get(this, :copyVerticalJButton)])
        JR.call(JR.get(this, :copyHorizontalJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :copyHorizontalJButton), :jm_setText, ["Copy Horizontal"])
        JR.call(JR.get(this, :modifierJPanel), :jm_add, [JR.get(this, :copyHorizontalJButton)])
        JR.call(JR.get(this, :rotateJPanel), :jm_setLayout, [J.GridLayout.jnew(1, 2)])
        JR.call(JR.get(this, :rotateJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :rotateJButton), :jm_setText, ["Rotate"])
        JR.call(JR.get(this, :rotateJPanel), :jm_add, [JR.get(this, :rotateJButton)])
        JR.call(JR.get(this, :angleJTextField), :jm_setText, ["Angle"])
        JR.call(JR.get(this, :rotateJPanel), :jm_add, [JR.get(this, :angleJTextField)])
        JR.call(JR.get(this, :modifierJPanel), :jm_add, [JR.get(this, :rotateJPanel)])
        JR.call(JR.get(this, :jPanel7), :jm_setLayout, [J.GridLayout.jnew(1, 2)])
        JR.call(JR.get(this, :upJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :upJButton), :jm_setText, ["Up"])
        JR.call(JR.get(this, :jPanel7), :jm_add, [JR.get(this, :upJButton)])
        JR.call(JR.get(this, :downJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :downJButton), :jm_setText, ["Down"])
        JR.call(JR.get(this, :jPanel7), :jm_add, [JR.get(this, :downJButton)])
        JR.call(JR.get(this, :modifierJPanel), :jm_add, [JR.get(this, :jPanel7)])
        JR.call(JR.get(this, :jPanel8), :jm_setLayout, [J.GridLayout.jnew(1, 2)])
        JR.call(JR.get(this, :leftJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :leftJButton), :jm_setText, ["Left"])
        JR.call(JR.get(this, :jPanel8), :jm_add, [JR.get(this, :leftJButton)])
        JR.call(JR.get(this, :rightJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :rightJButton), :jm_setText, ["Right"])
        JR.call(JR.get(this, :jPanel8), :jm_add, [JR.get(this, :rightJButton)])
        JR.call(JR.get(this, :modifierJPanel), :jm_add, [JR.get(this, :jPanel8)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :modifierJPanel)])
    end)
  end
end


