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
# package org.allbinary.graphics.j2me

defmodule MyFrame do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JFrame
  def jinterfaces(), do: [FileJDialogListenerInterface, HashMapJDialogListenerInterface, J.KeyListener]
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_explodeAllJMenuItemMousePressed), do: J.MouseEvent
  def jparam_type(:jm_autoExplodeJMenuItemMousePressed), do: J.MouseEvent
  def jparam_type(:jm_stopJjButtonMousePressed), do: J.MouseEvent
  def jparam_type(:jm_playJButtonMousePressed), do: J.MouseEvent
  def jparam_type(:jm_autoRotateGenerationJMenuItemMousePressed), do: J.MouseEvent
  def jparam_type(:jm_zoomOutJMenuItemMousePressed), do: J.MouseEvent
  def jparam_type(:jm_zoomInJMenuItemMousePressed), do: J.MouseEvent
  def jparam_type(:jm_openJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_exportJMenuItem1ActionPerformed), do: ActionEvent
  def jparam_type(:jm_saveJMenuItemMousePressed), do: J.MouseEvent
  def jparam_type(:jm_jTabbedPaneStateChanged), do: ChangeEvent
  def jparam_type(:jm_frameJMenuActionPerformed), do: ActionEvent
  def jparam_type(:jm_exitJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_newJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_fileJMenuActionPerformed), do: ActionEvent
  def jparam_type(:jm_exitForm), do: J.WindowEvent
  def jparam_type(:jm_openJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_jButton2ActionPerformed), do: ActionEvent
  def jparam_type(:jm_centerJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_saveJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_jButton1ActionPerformed), do: ActionEvent
  def jparam_type(:jm_jMenuItem1ActionPerformed), do: ActionEvent
  def jparam_type(:jm_onHashMap), do: J.HashMap
  def jparam_type(:jm_add), do: WorkAreaJPanelInterface
  def jparam_type(:jm_keyPressed), do: J.KeyEvent
  def jparam_type(:jm_keyReleased), do: J.KeyEvent
  def jparam_type(:jm_keyTyped), do: J.KeyEvent
  def jparam_type(_), do: nil

def jstatic_MAXWORKAREAS(), do: 10
  def jstatic_set_MAXWORKAREAS(value), do: JR.static_put(__MODULE__, :MAXWORKAREAS, value)
def jstatic_numberOfWorkAreas(), do: JR.static_get(__MODULE__, :numberOfWorkAreas, fn -> 0 end)
  def jstatic_set_numberOfWorkAreas(value), do: JR.static_put(__MODULE__, :numberOfWorkAreas, value)
def jstatic_PATH(), do: "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication"
  def jstatic_set_PATH(value), do: JR.static_put(__MODULE__, :PATH, value)
def jstatic_SAVE_PATH(), do: JR.static_get(__MODULE__, :SAVE_PATH, fn -> nil end)
  def jstatic_set_SAVE_PATH(value), do: JR.static_put(__MODULE__, :SAVE_PATH, value)
def jstatic_TEMPLATE_EXPORT_PATH(), do: JR.static_get(__MODULE__, :TEMPLATE_EXPORT_PATH, fn -> nil end)
  def jstatic_set_TEMPLATE_EXPORT_PATH(value), do: JR.static_put(__MODULE__, :TEMPLATE_EXPORT_PATH, value)
def jstatic_statusJLabel(), do: JR.static_get(__MODULE__, :statusJLabel, fn -> nil end)
  def jstatic_set_statusJLabel(value), do: JR.static_put(__MODULE__, :statusJLabel, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SAVE_PATH, fn -> jstatic_set_SAVE_PATH(JR.str(MyFrame.jstatic_PATH()) <> "/save") end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :TEMPLATE_EXPORT_PATH, fn -> jstatic_set_TEMPLATE_EXPORT_PATH(JR.str(MyFrame.jstatic_PATH()) <> "/templates/export") end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :guiLog, nil)
    JR.put(this, :xslHelper, nil)
    JR.put(this, :JAVA_TEMPLATE, nil)
    JR.put(this, :SAVEEXTENSION, nil)
    JR.put(this, :JAVAEXTENSION, nil)
    JR.put(this, :fileJDialog, nil)
    JR.put(this, :rotateJDialog, nil)
    JR.put(this, :animateJButton, nil)
    JR.put(this, :autoDamageJMenuItem, nil)
    JR.put(this, :autoExplodeJMenuItem, nil)
    JR.put(this, :autoGrowJMenuItem, nil)
    JR.put(this, :autoRotateGenerationJMenuItem, nil)
    JR.put(this, :autoSheildMenuItem, nil)
    JR.put(this, :autoShrinkJMenuItem, nil)
    JR.put(this, :centerJMenuItem, nil)
    JR.put(this, :copyJMenuItem1, nil)
    JR.put(this, :exitJMenuItem, nil)
    JR.put(this, :explodeAllJMenuItem, nil)
    JR.put(this, :exportJMenuItem1, nil)
    JR.put(this, :fileJMenu, nil)
    JR.put(this, :frameJMenu, nil)
    JR.put(this, :generateJMenu, nil)
    JR.put(this, :insertAfterJMenuItem, nil)
    JR.put(this, :insertBeforeJMenuItem, nil)
    JR.put(this, :jButton1, nil)
    JR.put(this, :jButton2, nil)
    JR.put(this, :jButton3, nil)
    JR.put(this, :jButton4, nil)
    JR.put(this, :jButton41, nil)
    JR.put(this, :jButton5, nil)
    JR.put(this, :jMenu1, nil)
    JR.put(this, :jMenuItem1, nil)
    JR.put(this, :jPanel1, nil)
    JR.put(this, :jTabbedPane, nil)
    JR.put(this, :jToolBar1, nil)
    JR.put(this, :mainJPanel, nil)
    JR.put(this, :menuJMenuBar, nil)
    JR.put(this, :newJMenuItem, nil)
    JR.put(this, :nextFrameJMenuItem, nil)
    JR.put(this, :objectJMenu, nil)
    JR.put(this, :openJButton, nil)
    JR.put(this, :openJMenuItem, nil)
    JR.put(this, :playJButton, nil)
    JR.put(this, :previousFrameJMenuItem, nil)
    JR.put(this, :removeJMenuItem, nil)
    JR.put(this, :saveAsJMenuItem, nil)
    JR.put(this, :saveJButton, nil)
    JR.put(this, :saveJMenuItem, nil)
    JR.put(this, :statusJPanel, nil)
    JR.put(this, :stopJjButton, nil)
    JR.put(this, :viewJMenu, nil)
    JR.put(this, :zoomInJMenuItem, nil)
    JR.put(this, :zoomOutJMenuItem, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :guiLog, GuiLog.jm_getInstance())
        JR.rput(this, :xslHelper, XslHelper.jm_getInstance())
        JR.rput(this, :JAVA_TEMPLATE, "svgExport.xsl")
        JR.rput(this, :SAVEEXTENSION, ".gxml")
        JR.rput(this, :JAVAEXTENSION, ".javax")
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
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
      JFrame.jinit(this)
      jinitfields(this)
        __MODULE__.jm_initComponents(this)
        JR.call(this, :jm_setSize, [Dimension.jnew(550, 400)])
        JR.call(JR.get(this, :mainJPanel), :jm_setSize, [Dimension.jnew(550, 400)])
        JR.call(JR.get(this, :jTabbedPane), :jm_setSize, [Dimension.jnew(550, 400)])
        JR.rput(this, :fileJDialog, FileJDialog.jnew())
        JR.call(JR.get(this, :fileJDialog), :jm_addFinishedListener, [this])
        JR.rput(this, :rotateJDialog, RotateJDialog.jnew(this, false))
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :jToolBar1, JToolBar.jnew())
        JR.rput(this, :jButton2, JButton.jnew())
        JR.rput(this, :saveJButton, JButton.jnew())
        JR.rput(this, :jButton1, JButton.jnew())
        JR.rput(this, :openJButton, JButton.jnew())
        JR.rput(this, :jButton3, JButton.jnew())
        JR.rput(this, :jButton4, JButton.jnew())
        JR.rput(this, :jButton41, JButton.jnew())
        JR.rput(this, :jButton5, JButton.jnew())
        JR.rput(this, :animateJButton, JButton.jnew())
        JR.rput(this, :playJButton, JButton.jnew())
        JR.rput(this, :stopJjButton, JButton.jnew())
        JR.rput(this, :jPanel1, JPanel.jnew())
        JR.rput(this, :mainJPanel, JPanel.jnew())
        JR.rput(this, :jTabbedPane, JTabbedPane.jnew())
        JR.rput(this, :statusJPanel, JPanel.jnew())
        MyFrame.jstatic_set_statusJLabel(JLabel.jnew())
        JR.rput(this, :menuJMenuBar, JMenuBar.jnew())
        JR.rput(this, :fileJMenu, JMenu.jnew())
        JR.rput(this, :newJMenuItem, JMenuItem.jnew())
        JR.rput(this, :openJMenuItem, JMenuItem.jnew())
        JR.rput(this, :saveJMenuItem, JMenuItem.jnew())
        JR.rput(this, :saveAsJMenuItem, JMenuItem.jnew())
        JR.rput(this, :exportJMenuItem1, JMenuItem.jnew())
        JR.rput(this, :exitJMenuItem, JMenuItem.jnew())
        JR.rput(this, :viewJMenu, JMenu.jnew())
        JR.rput(this, :zoomInJMenuItem, JMenuItem.jnew())
        JR.rput(this, :zoomOutJMenuItem, JMenuItem.jnew())
        JR.rput(this, :objectJMenu, JMenu.jnew())
        JR.rput(this, :explodeAllJMenuItem, JMenuItem.jnew())
        JR.rput(this, :frameJMenu, JMenu.jnew())
        JR.rput(this, :previousFrameJMenuItem, JMenuItem.jnew())
        JR.rput(this, :nextFrameJMenuItem, JMenuItem.jnew())
        JR.rput(this, :removeJMenuItem, JMenuItem.jnew())
        JR.rput(this, :copyJMenuItem1, JMenuItem.jnew())
        JR.rput(this, :insertAfterJMenuItem, JMenuItem.jnew())
        JR.rput(this, :insertBeforeJMenuItem, JMenuItem.jnew())
        JR.rput(this, :generateJMenu, JMenu.jnew())
        JR.rput(this, :centerJMenuItem, JMenuItem.jnew())
        JR.rput(this, :autoDamageJMenuItem, JMenuItem.jnew())
        JR.rput(this, :autoExplodeJMenuItem, JMenuItem.jnew())
        JR.rput(this, :autoGrowJMenuItem, JMenuItem.jnew())
        JR.rput(this, :jMenuItem1, JMenuItem.jnew())
        JR.rput(this, :autoRotateGenerationJMenuItem, JMenuItem.jnew())
        JR.rput(this, :autoSheildMenuItem, JMenuItem.jnew())
        JR.rput(this, :autoShrinkJMenuItem, JMenuItem.jnew())
        JR.rput(this, :jMenu1, JMenu.jnew())
        JR.implicit(this, __MODULE__, :jm_addWindowListener, [MyFrame_Anon_initComponents_1.jnew(this)])
        JR.call(JR.get(this, :jButton2), :jm_setText, ["New"])
        JR.call(JR.get(this, :jButton2), :jm_addActionListener, [MyFrame_Anon_initComponents_2.jnew(this)])
        JR.call(JR.get(this, :jToolBar1), :jm_add, [JR.get(this, :jButton2)])
        JR.call(JR.get(this, :saveJButton), :jm_setText, ["Save"])
        JR.call(JR.get(this, :saveJButton), :jm_addActionListener, [MyFrame_Anon_initComponents_3.jnew(this)])
        JR.call(JR.get(this, :jToolBar1), :jm_add, [JR.get(this, :saveJButton)])
        JR.call(JR.get(this, :jButton1), :jm_setText, ["Export"])
        JR.call(JR.get(this, :jButton1), :jm_addActionListener, [MyFrame_Anon_initComponents_4.jnew(this)])
        JR.call(JR.get(this, :jToolBar1), :jm_add, [JR.get(this, :jButton1)])
        JR.call(JR.get(this, :openJButton), :jm_setText, ["Open"])
        JR.call(JR.get(this, :openJButton), :jm_addActionListener, [MyFrame_Anon_initComponents_5.jnew(this)])
        JR.call(JR.get(this, :jToolBar1), :jm_add, [JR.get(this, :openJButton)])
        JR.call(JR.get(this, :jButton3), :jm_setText, ["Copy"])
        JR.call(JR.get(this, :jToolBar1), :jm_add, [JR.get(this, :jButton3)])
        JR.call(JR.get(this, :jButton4), :jm_setText, ["Insert Before"])
        JR.call(JR.get(this, :jToolBar1), :jm_add, [JR.get(this, :jButton4)])
        JR.call(JR.get(this, :jButton41), :jm_setText, ["Insert After"])
        JR.call(JR.get(this, :jToolBar1), :jm_add, [JR.get(this, :jButton41)])
        JR.call(JR.get(this, :jButton5), :jm_setText, ["Delete"])
        JR.call(JR.get(this, :jToolBar1), :jm_add, [JR.get(this, :jButton5)])
        JR.call(JR.get(this, :animateJButton), :jm_setText, ["AnimateEdit"])
        JR.call(JR.get(this, :jToolBar1), :jm_add, [JR.get(this, :animateJButton)])
        JR.call(JR.get(this, :playJButton), :jm_setText, ["Play"])
        JR.call(JR.get(this, :playJButton), :jm_addMouseListener, [MyFrame_Anon_initComponents_6.jnew(this)])
        JR.call(JR.get(this, :jToolBar1), :jm_add, [JR.get(this, :playJButton)])
        JR.call(JR.get(this, :stopJjButton), :jm_setText, ["Stop"])
        JR.call(JR.get(this, :stopJjButton), :jm_addMouseListener, [MyFrame_Anon_initComponents_7.jnew(this)])
        JR.call(JR.get(this, :jToolBar1), :jm_add, [JR.get(this, :stopJjButton)])
        JR.call(JR.implicit(this, __MODULE__, :jm_getContentPane, []), :jm_add, [JR.get(this, :jToolBar1), BorderLayout.jstatic_NORTH()])
        JR.call(JR.get(this, :jPanel1), :jm_setLayout, [J.GridLayout.jnew(1, 0)])
        JR.call(JR.get(this, :mainJPanel), :jm_setLayout, [J.GridLayout.jnew(1, 0)])
        JR.call(JR.get(this, :jTabbedPane), :jm_setMinimumSize, [Dimension.jnew(550, 400)])
        JR.call(JR.get(this, :jTabbedPane), :jm_addChangeListener, [MyFrame_Anon_initComponents_8.jnew(this)])
        JR.call(JR.get(this, :mainJPanel), :jm_add, [JR.get(this, :jTabbedPane)])
        JR.call(JR.get(this, :jPanel1), :jm_add, [JR.get(this, :mainJPanel)])
        JR.call(JR.implicit(this, __MODULE__, :jm_getContentPane, []), :jm_add, [JR.get(this, :jPanel1), BorderLayout.jstatic_CENTER()])
        JR.call(JR.get(this, :statusJPanel), :jm_setLayout, [J.GridLayout.jnew(1, 0)])
        JR.call(MyFrame.jstatic_statusJLabel(), :jm_setText, ["Status Bar"])
        JR.call(JR.get(this, :statusJPanel), :jm_add, [MyFrame.jstatic_statusJLabel()])
        JR.call(JR.implicit(this, __MODULE__, :jm_getContentPane, []), :jm_add, [JR.get(this, :statusJPanel), BorderLayout.jstatic_SOUTH()])
        JR.call(JR.get(this, :fileJMenu), :jm_setText, ["File"])
        JR.call(JR.get(this, :fileJMenu), :jm_addActionListener, [MyFrame_Anon_initComponents_9.jnew(this)])
        JR.call(JR.get(this, :newJMenuItem), :jm_setText, ["New"])
        JR.call(JR.get(this, :newJMenuItem), :jm_addActionListener, [MyFrame_Anon_initComponents_10.jnew(this)])
        JR.call(JR.get(this, :fileJMenu), :jm_add, [JR.get(this, :newJMenuItem)])
        JR.call(JR.get(this, :openJMenuItem), :jm_setText, ["Open"])
        JR.call(JR.get(this, :openJMenuItem), :jm_addActionListener, [MyFrame_Anon_initComponents_11.jnew(this)])
        JR.call(JR.get(this, :fileJMenu), :jm_add, [JR.get(this, :openJMenuItem)])
        JR.call(JR.get(this, :saveJMenuItem), :jm_setText, ["Save"])
        JR.call(JR.get(this, :saveJMenuItem), :jm_addMouseListener, [MyFrame_Anon_initComponents_12.jnew(this)])
        JR.call(JR.get(this, :fileJMenu), :jm_add, [JR.get(this, :saveJMenuItem)])
        JR.call(JR.get(this, :saveAsJMenuItem), :jm_setText, ["SaveAs"])
        JR.call(JR.get(this, :fileJMenu), :jm_add, [JR.get(this, :saveAsJMenuItem)])
        JR.call(JR.get(this, :exportJMenuItem1), :jm_setText, ["Export"])
        JR.call(JR.get(this, :exportJMenuItem1), :jm_addActionListener, [MyFrame_Anon_initComponents_13.jnew(this)])
        JR.call(JR.get(this, :fileJMenu), :jm_add, [JR.get(this, :exportJMenuItem1)])
        JR.call(JR.get(this, :exitJMenuItem), :jm_setText, ["Exit"])
        JR.call(JR.get(this, :exitJMenuItem), :jm_addActionListener, [MyFrame_Anon_initComponents_14.jnew(this)])
        JR.call(JR.get(this, :fileJMenu), :jm_add, [JR.get(this, :exitJMenuItem)])
        JR.call(JR.get(this, :menuJMenuBar), :jm_add, [JR.get(this, :fileJMenu)])
        JR.call(JR.get(this, :viewJMenu), :jm_setText, ["View"])
        JR.call(JR.get(this, :zoomInJMenuItem), :jm_setText, ["Zoom In"])
        JR.call(JR.get(this, :zoomInJMenuItem), :jm_addMouseListener, [MyFrame_Anon_initComponents_15.jnew(this)])
        JR.call(JR.get(this, :viewJMenu), :jm_add, [JR.get(this, :zoomInJMenuItem)])
        JR.call(JR.get(this, :zoomOutJMenuItem), :jm_setText, ["Zoom Out"])
        JR.call(JR.get(this, :zoomOutJMenuItem), :jm_addMouseListener, [MyFrame_Anon_initComponents_16.jnew(this)])
        JR.call(JR.get(this, :viewJMenu), :jm_add, [JR.get(this, :zoomOutJMenuItem)])
        JR.call(JR.get(this, :menuJMenuBar), :jm_add, [JR.get(this, :viewJMenu)])
        JR.call(JR.get(this, :objectJMenu), :jm_setText, ["Objects"])
        JR.call(JR.get(this, :explodeAllJMenuItem), :jm_setText, ["Explode All"])
        JR.call(JR.get(this, :explodeAllJMenuItem), :jm_addMouseListener, [MyFrame_Anon_initComponents_17.jnew(this)])
        JR.call(JR.get(this, :objectJMenu), :jm_add, [JR.get(this, :explodeAllJMenuItem)])
        JR.call(JR.get(this, :menuJMenuBar), :jm_add, [JR.get(this, :objectJMenu)])
        JR.call(JR.get(this, :frameJMenu), :jm_setText, ["Frame"])
        JR.call(JR.get(this, :frameJMenu), :jm_addActionListener, [MyFrame_Anon_initComponents_18.jnew(this)])
        JR.call(JR.get(this, :previousFrameJMenuItem), :jm_setText, ["Previous"])
        JR.call(JR.get(this, :frameJMenu), :jm_add, [JR.get(this, :previousFrameJMenuItem)])
        JR.call(JR.get(this, :nextFrameJMenuItem), :jm_setText, [JR.get(CommonLabels.jm_getInstance(), :NEXT)])
        JR.call(JR.get(this, :frameJMenu), :jm_add, [JR.get(this, :nextFrameJMenuItem)])
        JR.call(JR.get(this, :removeJMenuItem), :jm_setText, ["Remove"])
        JR.call(JR.get(this, :frameJMenu), :jm_add, [JR.get(this, :removeJMenuItem)])
        JR.call(JR.get(this, :copyJMenuItem1), :jm_setText, ["Copy"])
        JR.call(JR.get(this, :frameJMenu), :jm_add, [JR.get(this, :copyJMenuItem1)])
        JR.call(JR.get(this, :insertAfterJMenuItem), :jm_setText, ["Ins After"])
        JR.call(JR.get(this, :frameJMenu), :jm_add, [JR.get(this, :insertAfterJMenuItem)])
        JR.call(JR.get(this, :insertBeforeJMenuItem), :jm_setText, ["Ins Before"])
        JR.call(JR.get(this, :frameJMenu), :jm_add, [JR.get(this, :insertBeforeJMenuItem)])
        JR.call(JR.get(this, :menuJMenuBar), :jm_add, [JR.get(this, :frameJMenu)])
        JR.call(JR.get(this, :generateJMenu), :jm_setText, ["Generate"])
        JR.call(JR.get(this, :centerJMenuItem), :jm_setText, ["Center"])
        JR.call(JR.get(this, :centerJMenuItem), :jm_addActionListener, [MyFrame_Anon_initComponents_19.jnew(this)])
        JR.call(JR.get(this, :generateJMenu), :jm_add, [JR.get(this, :centerJMenuItem)])
        JR.call(JR.get(this, :autoDamageJMenuItem), :jm_setText, ["Damage"])
        JR.call(JR.get(this, :generateJMenu), :jm_add, [JR.get(this, :autoDamageJMenuItem)])
        JR.call(JR.get(this, :autoExplodeJMenuItem), :jm_setText, ["Explode"])
        JR.call(JR.get(this, :autoExplodeJMenuItem), :jm_addMouseListener, [MyFrame_Anon_initComponents_20.jnew(this)])
        JR.call(JR.get(this, :generateJMenu), :jm_add, [JR.get(this, :autoExplodeJMenuItem)])
        JR.call(JR.get(this, :autoGrowJMenuItem), :jm_setText, ["Grow"])
        JR.call(JR.get(this, :generateJMenu), :jm_add, [JR.get(this, :autoGrowJMenuItem)])
        JR.call(JR.get(this, :jMenuItem1), :jm_setText, ["Mirror"])
        JR.call(JR.get(this, :jMenuItem1), :jm_addActionListener, [MyFrame_Anon_initComponents_21.jnew(this)])
        JR.call(JR.get(this, :generateJMenu), :jm_add, [JR.get(this, :jMenuItem1)])
        JR.call(JR.get(this, :autoRotateGenerationJMenuItem), :jm_setText, ["Rotate"])
        JR.call(JR.get(this, :autoRotateGenerationJMenuItem), :jm_addMouseListener, [MyFrame_Anon_initComponents_22.jnew(this)])
        JR.call(JR.get(this, :generateJMenu), :jm_add, [JR.get(this, :autoRotateGenerationJMenuItem)])
        JR.call(JR.get(this, :autoSheildMenuItem), :jm_setText, ["Shield"])
        JR.call(JR.get(this, :generateJMenu), :jm_add, [JR.get(this, :autoSheildMenuItem)])
        JR.call(JR.get(this, :autoShrinkJMenuItem), :jm_setText, ["Shrink"])
        JR.call(JR.get(this, :generateJMenu), :jm_add, [JR.get(this, :autoShrinkJMenuItem)])
        JR.call(JR.get(this, :menuJMenuBar), :jm_add, [JR.get(this, :generateJMenu)])
        JR.call(JR.get(this, :jMenu1), :jm_setText, ["Help"])
        JR.call(JR.get(this, :menuJMenuBar), :jm_add, [JR.get(this, :jMenu1)])
        JR.implicit(this, __MODULE__, :jm_setJMenuBar, [JR.get(this, :menuJMenuBar)])
        JR.implicit(this, __MODULE__, :jm_pack, [])
    end)
  end


  def jm_explodeAllJMenuItemMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            MyCanvasEventService.jm_fire(MyCanvasEvent.jnew(MyCanvasEventSource.jnew(MyCanvasEventService.jstatic_EXPLODE(), nil)))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "explodeAllJMenuItemMousePressed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_autoExplodeJMenuItemMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            MyCanvasEventService.jm_fire(MyCanvasEvent.jnew(MyCanvasEventSource.jnew(MyCanvasEventService.jstatic_AUTOEXPLODE(), nil)))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "autoExplodeJMenuItemMousePressed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_stopJjButtonMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(__MODULE__.jm_getSelectedWorkArea(this), :jm_stop, [])
    end)
  end


  def jm_playJButtonMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(__MODULE__.jm_getSelectedWorkArea(this), :jm_play, [])
    end)
  end


  def jm_autoRotateGenerationJMenuItemMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :rotateJDialog), :jm_setVisible, [true])
    end)
  end


  def jm_zoomOutJMenuItemMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(__MODULE__.jm_getSelectedWorkArea(this), :jm_changeZoom, [-1])
    end)
  end


  def jm_zoomInJMenuItemMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(__MODULE__.jm_getSelectedWorkArea(this), :jm_changeZoom, [1])
    end)
  end


  def jm_openJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_openGraphics(this)
    end)
  end


  def jm_exportJMenuItem1ActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_export(this)
    end)
  end


  def jm_saveJMenuItemMousePressed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_save(this)
    end)
  end


  def jm_jTabbedPaneStateChanged(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_updateSelectedWorkArea, [])
    end)
  end


  def jm_frameJMenuActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_exitJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        J.System.jm_exit(0)
    end)
  end


  def jm_newJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_newGraphics(this)
    end)
  end


  def jm_fileJMenuActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_exitForm(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        J.System.jm_exit(0)
    end)
  end


  def jm_openJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_openGraphics(this)
    end)
  end


  def jm_jButton2ActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_newGraphics(this)
    end)
  end


  def jm_centerJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            MyCanvasEventService.jm_fire(MyCanvasEvent.jnew(MyCanvasEventSource.jnew(MyCanvasEventService.jstatic_CENTER(), nil)))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "centerJMenuItemActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_saveJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_save(this)
    end)
  end


  def jm_jButton1ActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_export(this)
    end)
  end


  def jm_jMenuItem1ActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(__MODULE__.jm_getSelectedWorkArea(this), :jm_autoMirror, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "centerJMenuItemActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_onFiles(this, p_files) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Reading: " <> JR.str(p_files), this, "onFiles"])
            (jloop_n91635 = fn jloop_n91635, l_index ->
              if (l_index < JR.alength(p_files)) do
                l_document = JR.call(DomHelper.jm_getInstance(), :jm_createDocument, [JR.aget(p_files, l_index)])
                l_workAreaJPanel = WorkAreaJPanel.jnew(WorkAreaDom.jnew(l_document), JR.call(this, :jm_getSize, []))
                JR.call(l_workAreaJPanel, :jm_setLayout, [J.GridLayout.jnew(1, 1)])
                JR.call(this, :jm_add, [l_workAreaJPanel])
                jloop_n91635.(jloop_n91635, JR.int32(l_index + 1))
              end
            end
            jloop_n91635.(jloop_n91635, 0))
            JR.call(JR.get(this, :fileJDialog), :jm_setVisible, [false])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "onFiles", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_newGraphics(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_newName = "graphic" <> JR.str(MyFrame.jstatic_numberOfWorkAreas())
            l_dim = JR.call(this, :jm_getSize, [])
            l_newDialog = NewWorkAreaJDialog.jnew(this, false, l_dim, l_newName)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if LOGGING.jm_contains(LOGGING.jstatic_MENUEVENT()) do
                JR.call(JR.get(this, :guiLog), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "newJMenuItemActionPerformed", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_openGraphics(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting", this, "openImageJMenuItemActionPerformed"])
            JR.call(JR.get(this, :fileJDialog), :jm_setVisible, [true])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if LOGGING.jm_contains(LOGGING.jstatic_MENUEVENT()) do
                JR.call(JR.get(this, :guiLog), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "open", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_export(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_workAreaJPanel = JR.call(JR.get(this, :jTabbedPane), :jm_getSelectedComponent, [])
            l_file = J.File.jnew(JR.str(MyFrame.jstatic_SAVE_PATH()) <> "/" <> JR.str(JR.call(l_workAreaJPanel, :jm_getName, [])) <> JR.str(JR.get(this, :JAVAEXTENSION)))
            l_document = JR.call(l_workAreaJPanel, :jm_toDocument, [])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Export: " <> JR.str(JR.call(DomHelper.jm_getInstance(), :jm_toString, [l_document])), this, "exportJMenuItem1ActionPerformed"])
            JR.call(JR.get(this, :xslHelper), :jm_export, [l_file, JR.str(MyFrame.jstatic_TEMPLATE_EXPORT_PATH()) <> "/" <> JR.str(JR.get(this, :JAVA_TEMPLATE)), l_document])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if LOGGING.jm_contains(LOGGING.jstatic_MENUEVENT()) do
                JR.call(JR.get(this, :guiLog), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "export", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_save(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_workAreaJPanel = JR.call(JR.get(this, :jTabbedPane), :jm_getSelectedComponent, [])
            JR.call(DomHelper.jm_getInstance(), :jm_save, [J.File.jnew(JR.str(MyFrame.jstatic_SAVE_PATH()) <> "/" <> JR.str(JR.call(l_workAreaJPanel, :jm_getName, [])) <> JR.str(JR.get(this, :SAVEEXTENSION))), JR.call(l_workAreaJPanel, :jm_toDocument, [])])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if LOGGING.jm_contains(LOGGING.jstatic_MENUEVENT()) do
                JR.call(JR.get(this, :guiLog), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :SAVE), JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_onHashMap(this, p_hashMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_angleIncrementInteger = JR.call(p_hashMap, :jm_get, [0])
        l_totalRotationInteger = JR.call(p_hashMap, :jm_get, [1])
        JR.call(__MODULE__.jm_getSelectedWorkArea(this), :jm_autoRotate, [JR.call(l_angleIncrementInteger, :jm_intValue, []), JR.call(l_totalRotationInteger, :jm_intValue, [])])
    end)
  end


  def jm_getSelectedWorkArea(this) do
    _ = this
    JR.call(JR.get(this, :jTabbedPane), :jm_getSelectedComponent, [])
  end


  def jm_updateSelectedWorkArea(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_numberOfTabs = JR.call(JR.get(this, :jTabbedPane), :jm_getTabCount, [])
        (jloop_n93978 = fn jloop_n93978, l_index ->
          if (l_index < l_numberOfTabs) do
            JR.lset(f, :workAreaJPanel, JR.call(JR.get(this, :jTabbedPane), :jm_getComponentAt, [l_index]))
            JR.call(JR.lget(f, :workAreaJPanel), :jm_deselect, [])
            jloop_n93978.(jloop_n93978, JR.int32(l_index + 1))
          end
        end
        jloop_n93978.(jloop_n93978, 0))
        JR.lset(f, :workAreaJPanel, JR.call(JR.get(this, :jTabbedPane), :jm_getSelectedComponent, []))
        if (JR.lget(f, :workAreaJPanel) != nil) do
            JR.call(JR.lget(f, :workAreaJPanel), :jm_select, [])
        end
    end)
  end


  def jm_add(this, p_newCanvasInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.postinc(this, :numberOfWorkAreas, 1, :int32)
            if (MyFrame.jstatic_numberOfWorkAreas() == MyFrame.jstatic_MAXWORKAREAS()) do
                throw({:jexception, JR.exception("Exception", "")})
            end
            JR.call(JR.get(this, :jTabbedPane), :jm_addTab, [JR.call(p_newCanvasInterface, :jm_getName, []), p_newCanvasInterface])
            JR.call(JR.get(this, :jTabbedPane), :jm_setSelectedComponent, [p_newCanvasInterface])
            l_animationThread = J.Thread.jnew(p_newCanvasInterface)
            JR.call(l_animationThread, :jm_start, [])
            JR.call(this, :jm_updateSelectedWorkArea, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            if LOGGING.jm_contains(LOGGING.jstatic_GRAPHICSCREATION()) do
                JR.call(JR.get(this, :guiLog), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "addNewCanvas", JR.lget(f, :e)])
            end
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_keyPressed(this, p_keyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(__MODULE__.jm_getSelectedWorkArea(this), :jm_keyPressed, [p_keyEvent])
    end)
  end


  def jm_keyReleased(this, p_keyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_keyTyped(this, p_keyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        try do
            AngleFactory.jm_getInstance()
            JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_init, [])
            JR.call(MyFrame.jnew(), :jm_show, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_logUtil = LogUtil.jm_getInstance()
            JR.call(l_logUtil, :jm_put, [JR.get(CommonStrings.jm_getInstance(), :EXCEPTION), nil, "main", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


