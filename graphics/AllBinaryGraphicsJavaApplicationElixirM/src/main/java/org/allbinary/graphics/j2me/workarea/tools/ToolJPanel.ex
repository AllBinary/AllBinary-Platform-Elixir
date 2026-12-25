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
# package org.allbinary.graphics.j2me.workarea.tools

defmodule ToolJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_dottedFillRountRectJButtonMousePressed), do: J.MouseEvent
  def jparam_type(:jm_dottedFillArcJButtonMousePressed), do: J.MouseEvent
  def jparam_type(:jm_dottedFillRectJButtonMousePressed), do: J.MouseEvent
  def jparam_type(:jm_dottedArcJButtonMousePressed), do: J.MouseEvent
  def jparam_type(:jm_dottedRectButtonMousePressed), do: J.MouseEvent
  def jparam_type(:jm_dottedLineJButtonMousePressed), do: J.MouseEvent
  def jparam_type(:jm_fillRoundRectJButtonMousePressed), do: J.MouseEvent
  def jparam_type(:jm_fillRectJButtonMousePressed), do: J.MouseEvent
  def jparam_type(:jm_fillArcJButtonMousePressed), do: J.MouseEvent
  def jparam_type(:jm_imageJButtonMousePressed), do: J.MouseEvent
  def jparam_type(:jm_roundRectJButtonMousePressed), do: J.MouseEvent
  def jparam_type(:jm_charJButtonMousePressed), do: J.MouseEvent
  def jparam_type(:jm_stringJButtonMousePressed), do: J.MouseEvent
  def jparam_type(:jm_arcJButtonMousePressed), do: J.MouseEvent
  def jparam_type(:jm_rectJButtonMouseClicked), do: J.MouseEvent
  def jparam_type(:jm_lineJButtonMouseClicked), do: J.MouseEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :arcJButton, nil)
    JR.put(this, :charJButton, nil)
    JR.put(this, :colorJList, nil)
    JR.put(this, :colorJPanel, nil)
    JR.put(this, :dottedArcJButton, nil)
    JR.put(this, :dottedFillArcJButton, nil)
    JR.put(this, :dottedFillRectJButton, nil)
    JR.put(this, :dottedFillRountRectJButton, nil)
    JR.put(this, :dottedLineJButton, nil)
    JR.put(this, :dottedRectButton, nil)
    JR.put(this, :fillArcJButton, nil)
    JR.put(this, :fillRectJButton, nil)
    JR.put(this, :fillRoundRectJButton, nil)
    JR.put(this, :imageJButton, nil)
    JR.put(this, :lineJButton, nil)
    JR.put(this, :rectJButton, nil)
    JR.put(this, :roundRectJButton, nil)
    JR.put(this, :stringJButton, nil)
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


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :lineJButton, JButton.jnew())
        JR.rput(this, :rectJButton, JButton.jnew())
        JR.rput(this, :arcJButton, JButton.jnew())
        JR.rput(this, :stringJButton, JButton.jnew())
        JR.rput(this, :charJButton, JButton.jnew())
        JR.rput(this, :roundRectJButton, JButton.jnew())
        JR.rput(this, :imageJButton, JButton.jnew())
        JR.rput(this, :fillArcJButton, JButton.jnew())
        JR.rput(this, :fillRectJButton, JButton.jnew())
        JR.rput(this, :fillRoundRectJButton, JButton.jnew())
        JR.rput(this, :dottedLineJButton, JButton.jnew())
        JR.rput(this, :dottedRectButton, JButton.jnew())
        JR.rput(this, :dottedArcJButton, JButton.jnew())
        JR.rput(this, :dottedFillRectJButton, JButton.jnew())
        JR.rput(this, :dottedFillArcJButton, JButton.jnew())
        JR.rput(this, :dottedFillRountRectJButton, JButton.jnew())
        JR.rput(this, :colorJPanel, JPanel.jnew())
        JR.rput(this, :colorJList, JList.jnew())
        JR.call(this, :jm_setLayout, [J.GridLayout.jnew(17, 1)])
        JR.call(JR.get(this, :lineJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :lineJButton), :jm_setText, [LinesGraphicItem.jm_getStaticName()])
        JR.call(JR.get(this, :lineJButton), :jm_addMouseListener, [ToolJPanel_Anon_initComponents_1.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :lineJButton)])
        JR.call(JR.get(this, :rectJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :rectJButton), :jm_setText, ["Rect"])
        JR.call(JR.get(this, :rectJButton), :jm_addMouseListener, [ToolJPanel_Anon_initComponents_2.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :rectJButton)])
        JR.call(JR.get(this, :arcJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :arcJButton), :jm_setText, ["Arc"])
        JR.call(JR.get(this, :arcJButton), :jm_addMouseListener, [ToolJPanel_Anon_initComponents_3.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :arcJButton)])
        JR.call(JR.get(this, :stringJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :stringJButton), :jm_setText, ["String"])
        JR.call(JR.get(this, :stringJButton), :jm_addMouseListener, [ToolJPanel_Anon_initComponents_4.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :stringJButton)])
        JR.call(JR.get(this, :charJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :charJButton), :jm_setText, ["Char"])
        JR.call(JR.get(this, :charJButton), :jm_addMouseListener, [ToolJPanel_Anon_initComponents_5.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :charJButton)])
        JR.call(JR.get(this, :roundRectJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :roundRectJButton), :jm_setText, ["Round Rect"])
        JR.call(JR.get(this, :roundRectJButton), :jm_addMouseListener, [ToolJPanel_Anon_initComponents_6.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :roundRectJButton)])
        JR.call(JR.get(this, :imageJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :imageJButton), :jm_setText, ["Image"])
        JR.call(JR.get(this, :imageJButton), :jm_addMouseListener, [ToolJPanel_Anon_initComponents_7.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :imageJButton)])
        JR.call(JR.get(this, :fillArcJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :fillArcJButton), :jm_setText, ["Fill Arc"])
        JR.call(JR.get(this, :fillArcJButton), :jm_addMouseListener, [ToolJPanel_Anon_initComponents_8.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :fillArcJButton)])
        JR.call(JR.get(this, :fillRectJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :fillRectJButton), :jm_setText, ["Fill Rect"])
        JR.call(JR.get(this, :fillRectJButton), :jm_addMouseListener, [ToolJPanel_Anon_initComponents_9.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :fillRectJButton)])
        JR.call(JR.get(this, :fillRoundRectJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :fillRoundRectJButton), :jm_setText, ["Fill Rnd Rect"])
        JR.call(JR.get(this, :fillRoundRectJButton), :jm_addMouseListener, [ToolJPanel_Anon_initComponents_10.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :fillRoundRectJButton)])
        JR.call(JR.get(this, :dottedLineJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :dottedLineJButton), :jm_setText, ["Dot Line"])
        JR.call(JR.get(this, :dottedLineJButton), :jm_addMouseListener, [ToolJPanel_Anon_initComponents_11.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :dottedLineJButton)])
        JR.call(JR.get(this, :dottedRectButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :dottedRectButton), :jm_setText, ["Dot Rect"])
        JR.call(JR.get(this, :dottedRectButton), :jm_addMouseListener, [ToolJPanel_Anon_initComponents_12.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :dottedRectButton)])
        JR.call(JR.get(this, :dottedArcJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :dottedArcJButton), :jm_setText, ["Dot Arc"])
        JR.call(JR.get(this, :dottedArcJButton), :jm_addMouseListener, [ToolJPanel_Anon_initComponents_13.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :dottedArcJButton)])
        JR.call(JR.get(this, :dottedFillRectJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :dottedFillRectJButton), :jm_setText, ["Dot Fill Rect"])
        JR.call(JR.get(this, :dottedFillRectJButton), :jm_addMouseListener, [ToolJPanel_Anon_initComponents_14.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :dottedFillRectJButton)])
        JR.call(JR.get(this, :dottedFillArcJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :dottedFillArcJButton), :jm_setText, ["Dot Fill Arc"])
        JR.call(JR.get(this, :dottedFillArcJButton), :jm_addMouseListener, [ToolJPanel_Anon_initComponents_15.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :dottedFillArcJButton)])
        JR.call(JR.get(this, :dottedFillRountRectJButton), :jm_setFont, [J.Font.jnew("Dialog", 0, 10)])
        JR.call(JR.get(this, :dottedFillRountRectJButton), :jm_setText, ["Dot Fill Rnd Rect"])
        JR.call(JR.get(this, :dottedFillRountRectJButton), :jm_addMouseListener, [ToolJPanel_Anon_initComponents_16.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :dottedFillRountRectJButton)])
        JR.call(JR.get(this, :colorJPanel), :jm_setLayout, [J.GridLayout.jnew(1, 1)])
        JR.call(JR.get(this, :colorJPanel), :jm_add, [JR.get(this, :colorJList)])
        JR.implicit(this, __MODULE__, :jm_add, [JR.get(this, :colorJPanel)])
    end)
  end


  def jm_dottedFillRountRectJButtonMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ToolFactory.jm_getInstance(), :jm_setSelectedTool, [JR.call(JR.get(this, :dottedFillRountRectJButton), :jm_getText, [])])
    end)
  end


  def jm_dottedFillArcJButtonMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ToolFactory.jm_getInstance(), :jm_setSelectedTool, [JR.call(JR.get(this, :dottedFillArcJButton), :jm_getText, [])])
    end)
  end


  def jm_dottedFillRectJButtonMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ToolFactory.jm_getInstance(), :jm_setSelectedTool, [JR.call(JR.get(this, :dottedFillRectJButton), :jm_getText, [])])
    end)
  end


  def jm_dottedArcJButtonMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ToolFactory.jm_getInstance(), :jm_setSelectedTool, [JR.call(JR.get(this, :dottedArcJButton), :jm_getText, [])])
    end)
  end


  def jm_dottedRectButtonMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ToolFactory.jm_getInstance(), :jm_setSelectedTool, [JR.call(JR.get(this, :dottedRectButton), :jm_getText, [])])
    end)
  end


  def jm_dottedLineJButtonMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ToolFactory.jm_getInstance(), :jm_setSelectedTool, [JR.call(JR.get(this, :dottedLineJButton), :jm_getText, [])])
    end)
  end


  def jm_fillRoundRectJButtonMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ToolFactory.jm_getInstance(), :jm_setSelectedTool, [JR.call(JR.get(this, :fillRoundRectJButton), :jm_getText, [])])
    end)
  end


  def jm_fillRectJButtonMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ToolFactory.jm_getInstance(), :jm_setSelectedTool, [JR.call(JR.get(this, :fillRectJButton), :jm_getText, [])])
    end)
  end


  def jm_fillArcJButtonMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ToolFactory.jm_getInstance(), :jm_setSelectedTool, [JR.call(JR.get(this, :fillArcJButton), :jm_getText, [])])
    end)
  end


  def jm_imageJButtonMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ToolFactory.jm_getInstance(), :jm_setSelectedTool, [JR.call(JR.get(this, :imageJButton), :jm_getText, [])])
    end)
  end


  def jm_roundRectJButtonMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ToolFactory.jm_getInstance(), :jm_setSelectedTool, [JR.call(JR.get(this, :roundRectJButton), :jm_getText, [])])
    end)
  end


  def jm_charJButtonMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ToolFactory.jm_getInstance(), :jm_setSelectedTool, [JR.call(JR.get(this, :charJButton), :jm_getText, [])])
    end)
  end


  def jm_stringJButtonMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ToolFactory.jm_getInstance(), :jm_setSelectedTool, [JR.call(JR.get(this, :stringJButton), :jm_getText, [])])
    end)
  end


  def jm_arcJButtonMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ToolFactory.jm_getInstance(), :jm_setSelectedTool, [JR.call(JR.get(this, :arcJButton), :jm_getText, [])])
    end)
  end


  def jm_rectJButtonMouseClicked(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ToolFactory.jm_getInstance(), :jm_setSelectedTool, [JR.call(JR.get(this, :rectJButton), :jm_getText, [])])
    end)
  end


  def jm_lineJButtonMouseClicked(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(ToolFactory.jm_getInstance(), :jm_setSelectedTool, [JR.call(JR.get(this, :lineJButton), :jm_getText, [])])
    end)
  end
end


