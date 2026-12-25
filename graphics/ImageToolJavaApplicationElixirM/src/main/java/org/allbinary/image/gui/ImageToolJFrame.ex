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
# package org.allbinary.image.gui

defmodule ImageToolJFrame do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JFrame
  def jinterfaces(), do: [FileJDialogListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_createStripImageJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_okJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_processingJMenuActionPerformed), do: ActionEvent
  def jparam_type(:jm_openImageJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_fileJMenuActionPerformed), do: ActionEvent
  def jparam_type(:jm_analyzeJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_generateRotationSpriteJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_generateSpriteSplitterMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_generateRotationMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_scaleImagesJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_createIconsJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_canvasImagesJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_generateMirrorSpriteMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_mirrorJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_setMaxBlueJTextField), do: JTextField
  def jparam_type(:jm_setMaxGreenJTextField), do: JTextField
  def jparam_type(:jm_setMaxRedJTextField), do: JTextField
  def jparam_type(:jm_setMinBlueJTextField), do: JTextField
  def jparam_type(:jm_setMinGreenJTextField), do: JTextField
  def jparam_type(:jm_setMinRedJTextField), do: JTextField
  def jparam_type(_), do: nil

def jstatic_imageProcessorInputCompositeInterface(), do: JR.static_get(__MODULE__, :imageProcessorInputCompositeInterface, fn -> nil end)
  def jstatic_set_imageProcessorInputCompositeInterface(value), do: JR.static_put(__MODULE__, :imageProcessorInputCompositeInterface, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :fileJDialog, nil)
    JR.put(this, :imageProcessorInput, nil)
    JR.put(this, :analysisActionJDialog, nil)
    JR.put(this, :analyzeJMenuItem, nil)
    JR.put(this, :blueJLabel, nil)
    JR.put(this, :colorRangeJLabel, nil)
    JR.put(this, :createStripImageJMenuItem, nil)
    JR.put(this, :fileJMenu, nil)
    JR.put(this, :generateSpriteSplitterMenuItem, nil)
    JR.put(this, :generateRotationMenuItem, nil)
    JR.put(this, :generateMirrorSpriteMenuItem, nil)
    JR.put(this, :generateRotationSpriteJMenuItem, nil)
    JR.put(this, :greenJLabel, nil)
    JR.put(this, :jPanel1, nil)
    JR.put(this, :mainJMenuBar, nil)
    JR.put(this, :maxBlueJTextField, nil)
    JR.put(this, :maxGreenJTextField, nil)
    JR.put(this, :maxJLabel, nil)
    JR.put(this, :maxRedJTextField, nil)
    JR.put(this, :minBlueJTextField, nil)
    JR.put(this, :minGreenJTextField, nil)
    JR.put(this, :minJLabel, nil)
    JR.put(this, :minRedJTextField, nil)
    JR.put(this, :mirrorJMenuItem, nil)
    JR.put(this, :okJButton, nil)
    JR.put(this, :openImageJMenuItem, nil)
    JR.put(this, :processingJMenu, nil)
    JR.put(this, :redJLabel, nil)
    JR.put(this, :scaleImagesJMenuItem, nil)
    JR.put(this, :canvasImagesJMenuItem, nil)
    JR.put(this, :createIconImagesJMenuItem, nil)
    JR.put(this, :titleJLabel, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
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
        l_commonPhoneStrings = CommonPhoneStrings.jm_getInstance()
        JR.call(this, :jm_setSize, [640, 480])
        JR.call(JR.call(this, :jm_getMaxRedJTextField, []), :jm_setText, ["255"])
        JR.call(JR.call(this, :jm_getMaxGreenJTextField, []), :jm_setText, ["255"])
        JR.call(JR.call(this, :jm_getMaxBlueJTextField, []), :jm_setText, ["255"])
        JR.call(JR.call(this, :jm_getMinRedJTextField, []), :jm_setText, [JR.get(l_commonPhoneStrings, :ZERO)])
        JR.call(JR.call(this, :jm_getMinGreenJTextField, []), :jm_setText, [JR.get(l_commonPhoneStrings, :ZERO)])
        JR.call(JR.call(this, :jm_getMinBlueJTextField, []), :jm_setText, [JR.get(l_commonPhoneStrings, :ZERO)])
        JR.rput(this, :fileJDialog, FileJDialog.jnew())
        JR.call(JR.get(this, :fileJDialog), :jm_addFinishedListener, [this])
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :analysisActionJDialog, JDialog.jnew())
        JR.rput(this, :titleJLabel, JLabel.jnew())
        JR.rput(this, :colorRangeJLabel, JLabel.jnew())
        JR.rput(this, :redJLabel, JLabel.jnew())
        JR.rput(this, :minJLabel, JLabel.jnew())
        JR.rput(this, :maxJLabel, JLabel.jnew())
        JR.rput(this, :greenJLabel, JLabel.jnew())
        JR.rput(this, :blueJLabel, JLabel.jnew())
        JR.rput(this, :minRedJTextField, JTextField.jnew())
        JR.rput(this, :maxRedJTextField, JTextField.jnew())
        JR.rput(this, :maxGreenJTextField, JTextField.jnew())
        JR.rput(this, :minBlueJTextField, JTextField.jnew())
        JR.rput(this, :maxBlueJTextField, JTextField.jnew())
        JR.rput(this, :okJButton, JButton.jnew())
        JR.rput(this, :minGreenJTextField, JTextField.jnew())
        JR.rput(this, :jPanel1, JPanel.jnew())
        JR.rput(this, :mainJMenuBar, JMenuBar.jnew())
        JR.rput(this, :fileJMenu, JMenu.jnew())
        JR.rput(this, :openImageJMenuItem, JMenuItem.jnew())
        JR.rput(this, :processingJMenu, JMenu.jnew())
        JR.rput(this, :analyzeJMenuItem, JMenuItem.jnew())
        JR.rput(this, :generateSpriteSplitterMenuItem, JMenuItem.jnew())
        JR.rput(this, :generateRotationMenuItem, JMenuItem.jnew())
        JR.rput(this, :generateMirrorSpriteMenuItem, JMenuItem.jnew())
        JR.rput(this, :generateRotationSpriteJMenuItem, JMenuItem.jnew())
        JR.rput(this, :createStripImageJMenuItem, JMenuItem.jnew())
        JR.rput(this, :mirrorJMenuItem, JMenuItem.jnew())
        JR.rput(this, :scaleImagesJMenuItem, JMenuItem.jnew())
        JR.rput(this, :canvasImagesJMenuItem, JMenuItem.jnew())
        JR.rput(this, :createIconImagesJMenuItem, JMenuItem.jnew())
        JR.call(JR.get(this, :analysisActionJDialog), :jm_setMinimumSize, [Dimension.jnew(350, 250)])
        JR.call(JR.get(this, :titleJLabel), :jm_setText, ["              Color At Action Options            "])
        JR.call(JR.get(this, :colorRangeJLabel), :jm_setText, ["Color Range"])
        JR.call(JR.get(this, :redJLabel), :jm_setText, ["Red:"])
        JR.call(JR.get(this, :minJLabel), :jm_setText, ["Minimum"])
        JR.call(JR.get(this, :maxJLabel), :jm_setText, ["Maximum"])
        JR.call(JR.get(this, :greenJLabel), :jm_setText, ["Green:"])
        JR.call(JR.get(this, :blueJLabel), :jm_setText, ["Blue:"])
        JR.call(JR.get(this, :okJButton), :jm_setText, ["OK"])
        JR.call(JR.get(this, :okJButton), :jm_addActionListener, [ImageToolJFrame_Anon_initComponents_1.jnew(this)])
        l_analysisActionJDialogLayout = GroupLayout.jnew(JR.call(JR.get(this, :analysisActionJDialog), :jm_getContentPane, []))
        JR.call(JR.call(JR.get(this, :analysisActionJDialog), :jm_getContentPane, []), :jm_setLayout, [l_analysisActionJDialogLayout])
        JR.call(l_analysisActionJDialogLayout, :jm_setHorizontalGroup, [JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createParallelGroup, [GroupLayout.jstatic_LEADING()]), :jm_add, [JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_add, [JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createParallelGroup, [GroupLayout.jstatic_LEADING()]), :jm_add, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createSequentialGroup, []), :jm_add, [JR.call(JR.call(JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createParallelGroup, [GroupLayout.jstatic_LEADING()]), :jm_add, [JR.get(this, :blueJLabel)]), :jm_add, [JR.get(this, :greenJLabel)]), :jm_add, [JR.get(this, :redJLabel)]), :jm_add, [JR.get(this, :colorRangeJLabel)])]), :jm_add, [29, 29, 29]), :jm_add, [JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createParallelGroup, [GroupLayout.jstatic_LEADING()]), :jm_add, [GroupLayout.jstatic_TRAILING(), JR.get(this, :minJLabel), GroupLayout.jstatic_DEFAULT_SIZE(), 58, J.Short.jstatic_MAX_VALUE()]), :jm_add, [JR.call(JR.call(JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createParallelGroup, [GroupLayout.jstatic_TRAILING(), false]), :jm_add, [GroupLayout.jstatic_LEADING(), JR.get(this, :minBlueJTextField)]), :jm_add, [GroupLayout.jstatic_LEADING(), JR.get(this, :minGreenJTextField)]), :jm_add, [GroupLayout.jstatic_LEADING(), JR.get(this, :minRedJTextField), GroupLayout.jstatic_DEFAULT_SIZE(), 42, J.Short.jstatic_MAX_VALUE()]), :jm_add, [GroupLayout.jstatic_LEADING(), JR.get(this, :okJButton)])])]), :jm_addPreferredGap, [LayoutStyle.jstatic_RELATED()]), :jm_add, [JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createParallelGroup, [GroupLayout.jstatic_TRAILING()]), :jm_add, [GroupLayout.jstatic_LEADING(), JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createSequentialGroup, []), :jm_add, [JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createParallelGroup, [GroupLayout.jstatic_TRAILING(), false]), :jm_add, [GroupLayout.jstatic_LEADING(), JR.get(this, :maxRedJTextField)]), :jm_add, [GroupLayout.jstatic_LEADING(), JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createSequentialGroup, []), :jm_add, [1, 1, 1]), :jm_add, [JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createParallelGroup, [GroupLayout.jstatic_LEADING()]), :jm_add, [JR.get(this, :maxBlueJTextField)]), :jm_add, [JR.get(this, :maxGreenJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), 43, GroupLayout.jstatic_PREFERRED_SIZE()])])])]), :jm_addPreferredGap, [LayoutStyle.jstatic_RELATED(), 17, J.Short.jstatic_MAX_VALUE()])]), :jm_add, [GroupLayout.jstatic_LEADING(), JR.get(this, :maxJLabel), GroupLayout.jstatic_DEFAULT_SIZE(), 61, J.Short.jstatic_MAX_VALUE()])]), :jm_addContainerGap, [])]), :jm_add, [GroupLayout.jstatic_TRAILING(), JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createSequentialGroup, []), :jm_add, [JR.get(this, :titleJLabel)]), :jm_add, [25, 25, 25])])])])])
        JR.call(l_analysisActionJDialogLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createParallelGroup, [GroupLayout.jstatic_LEADING()]), :jm_add, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createSequentialGroup, []), :jm_add, [JR.get(this, :titleJLabel)]), :jm_addPreferredGap, [LayoutStyle.jstatic_RELATED()]), :jm_add, [JR.call(JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createParallelGroup, [GroupLayout.jstatic_BASELINE()]), :jm_add, [JR.get(this, :minJLabel)]), :jm_add, [JR.get(this, :colorRangeJLabel)]), :jm_add, [JR.get(this, :maxJLabel)])]), :jm_addPreferredGap, [LayoutStyle.jstatic_RELATED()]), :jm_add, [JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createParallelGroup, [GroupLayout.jstatic_TRAILING()]), :jm_add, [JR.get(this, :redJLabel)]), :jm_add, [JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createParallelGroup, [GroupLayout.jstatic_BASELINE()]), :jm_add, [JR.get(this, :minRedJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_add, [JR.get(this, :maxRedJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])])]), :jm_addPreferredGap, [LayoutStyle.jstatic_RELATED()]), :jm_add, [JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createParallelGroup, [GroupLayout.jstatic_TRAILING()]), :jm_add, [JR.get(this, :greenJLabel)]), :jm_add, [JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createParallelGroup, [GroupLayout.jstatic_BASELINE()]), :jm_add, [JR.get(this, :minGreenJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_add, [JR.get(this, :maxGreenJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])])]), :jm_addPreferredGap, [LayoutStyle.jstatic_RELATED()]), :jm_add, [JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createParallelGroup, [GroupLayout.jstatic_TRAILING()]), :jm_add, [JR.get(this, :blueJLabel)]), :jm_add, [JR.call(JR.call(JR.call(l_analysisActionJDialogLayout, :jm_createParallelGroup, [GroupLayout.jstatic_BASELINE()]), :jm_add, [JR.get(this, :minBlueJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_add, [JR.get(this, :maxBlueJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])])]), :jm_add, [16, 16, 16]), :jm_add, [JR.get(this, :okJButton)]), :jm_addContainerGap, [GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()])])])
        JR.implicit(this, __MODULE__, :jm_setDefaultCloseOperation, [WindowConstants.jstatic_EXIT_ON_CLOSE()])
        JR.call(JR.implicit(this, __MODULE__, :jm_getContentPane, []), :jm_setLayout, [J.GridLayout.jnew(1, 0)])
        JR.call(JR.get(this, :jPanel1), :jm_setLayout, [J.GridLayout.jnew(1, 0)])
        JR.call(JR.implicit(this, __MODULE__, :jm_getContentPane, []), :jm_add, [JR.get(this, :jPanel1)])
        JR.call(JR.get(this, :fileJMenu), :jm_setText, ["File"])
        JR.call(JR.get(this, :fileJMenu), :jm_addActionListener, [ImageToolJFrame_Anon_initComponents_2.jnew(this)])
        JR.call(JR.get(this, :openImageJMenuItem), :jm_setText, ["Open"])
        JR.call(JR.get(this, :openImageJMenuItem), :jm_addActionListener, [ImageToolJFrame_Anon_initComponents_3.jnew(this)])
        JR.call(JR.get(this, :fileJMenu), :jm_add, [JR.get(this, :openImageJMenuItem)])
        JR.call(JR.get(this, :mainJMenuBar), :jm_add, [JR.get(this, :fileJMenu)])
        JR.call(JR.get(this, :processingJMenu), :jm_setText, ["Processing"])
        JR.call(JR.get(this, :processingJMenu), :jm_addActionListener, [ImageToolJFrame_Anon_initComponents_4.jnew(this)])
        JR.call(JR.get(this, :analyzeJMenuItem), :jm_setText, ["Image Analyze"])
        JR.call(JR.get(this, :analyzeJMenuItem), :jm_addActionListener, [ImageToolJFrame_Anon_initComponents_5.jnew(this)])
        JR.call(JR.get(this, :processingJMenu), :jm_add, [JR.get(this, :analyzeJMenuItem)])
        JR.call(JR.get(this, :generateMirrorSpriteMenuItem), :jm_setText, ["Mirror Sprite Generator"])
        JR.call(JR.get(this, :generateMirrorSpriteMenuItem), :jm_addActionListener, [ImageToolJFrame_Anon_initComponents_6.jnew(this)])
        JR.call(JR.get(this, :processingJMenu), :jm_add, [JR.get(this, :generateMirrorSpriteMenuItem)])
        JR.call(JR.get(this, :generateRotationSpriteJMenuItem), :jm_setText, ["Rotation Sprite Generator"])
        JR.call(JR.get(this, :generateRotationSpriteJMenuItem), :jm_addActionListener, [ImageToolJFrame_Anon_initComponents_7.jnew(this)])
        JR.call(JR.get(this, :processingJMenu), :jm_add, [JR.get(this, :generateRotationSpriteJMenuItem)])
        JR.call(JR.get(this, :generateSpriteSplitterMenuItem), :jm_setText, ["Sprite Splitter Generator"])
        JR.call(JR.get(this, :generateSpriteSplitterMenuItem), :jm_addActionListener, [ImageToolJFrame_Anon_initComponents_8.jnew(this)])
        JR.call(JR.get(this, :processingJMenu), :jm_add, [JR.get(this, :generateSpriteSplitterMenuItem)])
        JR.call(JR.get(this, :generateRotationMenuItem), :jm_setText, ["Rotate Image Generator"])
        JR.call(JR.get(this, :generateRotationMenuItem), :jm_addActionListener, [ImageToolJFrame_Anon_initComponents_9.jnew(this)])
        JR.call(JR.get(this, :processingJMenu), :jm_add, [JR.get(this, :generateRotationMenuItem)])
        JR.call(JR.get(this, :createStripImageJMenuItem), :jm_setText, ["Multi Image Unifier"])
        JR.call(JR.get(this, :createStripImageJMenuItem), :jm_addActionListener, [ImageToolJFrame_Anon_initComponents_10.jnew(this)])
        JR.call(JR.get(this, :processingJMenu), :jm_add, [JR.get(this, :createStripImageJMenuItem)])
        JR.call(JR.get(this, :mirrorJMenuItem), :jm_setText, ["Mirror Image(s)"])
        JR.call(JR.get(this, :mirrorJMenuItem), :jm_addActionListener, [ImageToolJFrame_Anon_initComponents_11.jnew(this)])
        JR.call(JR.get(this, :processingJMenu), :jm_add, [JR.get(this, :mirrorJMenuItem)])
        JR.call(JR.get(this, :scaleImagesJMenuItem), :jm_setText, ["Scale Image(s)"])
        JR.call(JR.get(this, :scaleImagesJMenuItem), :jm_addActionListener, [ImageToolJFrame_Anon_initComponents_12.jnew(this)])
        JR.call(JR.get(this, :processingJMenu), :jm_add, [JR.get(this, :scaleImagesJMenuItem)])
        JR.call(JR.get(this, :canvasImagesJMenuItem), :jm_setText, ["Canvas Image(s)"])
        JR.call(JR.get(this, :canvasImagesJMenuItem), :jm_addActionListener, [ImageToolJFrame_Anon_initComponents_13.jnew(this)])
        JR.call(JR.get(this, :processingJMenu), :jm_add, [JR.get(this, :canvasImagesJMenuItem)])
        JR.call(JR.get(this, :createIconImagesJMenuItem), :jm_setText, ["Create Icon Image(s)"])
        JR.call(JR.get(this, :createIconImagesJMenuItem), :jm_addActionListener, [ImageToolJFrame_Anon_initComponents_14.jnew(this)])
        JR.call(JR.get(this, :processingJMenu), :jm_add, [JR.get(this, :createIconImagesJMenuItem)])
        JR.call(JR.get(this, :mainJMenuBar), :jm_add, [JR.get(this, :processingJMenu)])
        JR.implicit(this, __MODULE__, :jm_setJMenuBar, [JR.get(this, :mainJMenuBar)])
        JR.implicit(this, __MODULE__, :jm_pack, [])
    end)
  end


  def jm_createStripImageJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_imageUnifierJPanel = ImageUnifierJPanel.jnew(JR.get(this, :imageProcessorInput))
            JR.call(JR.get(this, :jPanel1), :jm_removeAll, [])
            JR.call(JR.get(this, :jPanel1), :jm_add, [l_imageUnifierJPanel])
            JR.call(JR.get(this, :jPanel1), :jm_updateUI, [])
            ImageToolJFrame.jstatic_set_imageProcessorInputCompositeInterface(l_imageUnifierJPanel)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "createStripImageJMenuItemActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_okJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting", this, "okJButtonActionPerformed"])
            l_imageAnalysisResultsArray = JR.call(ImageAnalysis.jm_getInstance(), :jm_process, [JR.call(JR.get(this, :imageProcessorInput), :jm_getBufferedImageArray, []), __MODULE__.jm_getColorRangeInterface(this)])
            JR.call(JR.get(this, :jPanel1), :jm_removeAll, [])
            JR.call(JR.get(this, :jPanel1), :jm_add, [ImageAnalysisResultsJPanel.jnew(l_imageAnalysisResultsArray)])
            JR.call(JR.get(this, :jPanel1), :jm_updateUI, [])
            JR.call(JR.get(this, :analysisActionJDialog), :jm_setVisible, [false])
            ImageToolJFrame.jstatic_set_imageProcessorInputCompositeInterface(nil)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "okJButtonActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_processingJMenuActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_openImageJMenuItemActionPerformed(this, p_evt) do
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
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "openImageJMenuItemActionPerformed", JR.lget(f, :e)])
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
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Reading " <> JR.str(JR.alength(p_files)) <> " files.", this, "onFiles"])
            Arrays.jm_sort(p_files, ImageToolJFrame_Anon_onFiles_1.jnew())
            l_bufferedImageArray = JR.anew(JR.alength(p_files), nil)
            (jloop_n79765 = fn jloop_n79765, l_index ->
              if (l_index < JR.alength(p_files)) do
                JR.aset(l_bufferedImageArray, l_index, ImageIO.jm_read(JR.aget(p_files, l_index)))
                if (JR.aget(l_bufferedImageArray, l_index) == nil) do
                    throw({:jexception, JR.exception("Exception", "Unable to read file: " <> JR.str(JR.call(JR.aget(p_files, l_index), :jm_getPath, [])))})
                end
                jloop_n79765.(jloop_n79765, JR.int32(l_index + 1))
              end
            end
            jloop_n79765.(jloop_n79765, 0))
            JR.rput(this, :imageProcessorInput, ImageProcessorInput.jnew(p_files, l_bufferedImageArray))
            JR.call(JR.get(this, :fileJDialog), :jm_setVisible, [false])
            if (ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface() != nil) do
                JR.call(ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface(), :jm_setImageProcessorInput, [JR.get(this, :imageProcessorInput)])
            end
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


  def jm_fileJMenuActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_analyzeJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting", this, "analyzeJMenuItemActionPerformed"])
            JR.call(JR.get(this, :analysisActionJDialog), :jm_setVisible, [true])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "analyzeJMenuItemActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_generateRotationSpriteJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting", this, "generateRotationSpriteJMenuItemActionPerformed"])
            l_spriteImageJPanel = RotationSpriteImageJPanel.jnew(JR.get(this, :imageProcessorInput))
            JR.call(JR.get(this, :jPanel1), :jm_removeAll, [])
            JR.call(JR.get(this, :jPanel1), :jm_add, [l_spriteImageJPanel])
            JR.call(JR.get(this, :jPanel1), :jm_updateUI, [])
            ImageToolJFrame.jstatic_set_imageProcessorInputCompositeInterface(l_spriteImageJPanel)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "generateRotationSpriteJMenuItemActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_generateSpriteSplitterMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting", this, "generateRotationSpriteJMenuItemActionPerformed"])
            l_imageJPanel = SpriteSplitterImageJPanel.jnew(JR.get(this, :imageProcessorInput))
            JR.call(JR.get(this, :jPanel1), :jm_removeAll, [])
            JR.call(JR.get(this, :jPanel1), :jm_add, [l_imageJPanel])
            JR.call(JR.get(this, :jPanel1), :jm_updateUI, [])
            ImageToolJFrame.jstatic_set_imageProcessorInputCompositeInterface(l_imageJPanel)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "generateRotationMenuItemActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_generateRotationMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting", this, "generateRotationSpriteJMenuItemActionPerformed"])
            l_rotationImageJPanel = RotationImageJPanel.jnew(JR.get(this, :imageProcessorInput))
            JR.call(JR.get(this, :jPanel1), :jm_removeAll, [])
            JR.call(JR.get(this, :jPanel1), :jm_add, [l_rotationImageJPanel])
            JR.call(JR.get(this, :jPanel1), :jm_updateUI, [])
            ImageToolJFrame.jstatic_set_imageProcessorInputCompositeInterface(l_rotationImageJPanel)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "generateRotationMenuItemActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_scaleImagesJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "scaleImagesJMenuItemActionPerformed"])
            l_resizeImageJPanel = ResizeImageJPanel.jnew(JR.get(this, :imageProcessorInput))
            JR.call(JR.get(this, :jPanel1), :jm_removeAll, [])
            JR.call(JR.get(this, :jPanel1), :jm_add, [l_resizeImageJPanel])
            JR.call(JR.get(this, :jPanel1), :jm_updateUI, [])
            ImageToolJFrame.jstatic_set_imageProcessorInputCompositeInterface(l_resizeImageJPanel)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "scaleImagesJMenuItemActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_createIconsJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "createIconsJMenuItemActionPerformed"])
            l_createIconImagesJPanel = CreateIconImagesJPanel.jnew(JR.get(this, :imageProcessorInput))
            JR.call(JR.get(this, :jPanel1), :jm_removeAll, [])
            JR.call(JR.get(this, :jPanel1), :jm_add, [l_createIconImagesJPanel])
            JR.call(JR.get(this, :jPanel1), :jm_updateUI, [])
            ImageToolJFrame.jstatic_set_imageProcessorInputCompositeInterface(l_createIconImagesJPanel)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "scaleImagesJMenuItemActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_canvasImagesJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "canvasImagesJMenuItemActionPerformed"])
            l_resizeImageJPanel = CanvasImageJPanel.jnew(JR.get(this, :imageProcessorInput))
            JR.call(JR.get(this, :jPanel1), :jm_removeAll, [])
            JR.call(JR.get(this, :jPanel1), :jm_add, [l_resizeImageJPanel])
            JR.call(JR.get(this, :jPanel1), :jm_updateUI, [])
            ImageToolJFrame.jstatic_set_imageProcessorInputCompositeInterface(l_resizeImageJPanel)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "scaleImagesJMenuItemActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_generateMirrorSpriteMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting", this, "generateMirrorSpriteJMenuItemActionPerformed"])
            l_spriteImageJPanel = MirrorSpriteImageJPanel.jnew(JR.get(this, :imageProcessorInput))
            JR.call(JR.get(this, :jPanel1), :jm_removeAll, [])
            JR.call(JR.get(this, :jPanel1), :jm_add, [l_spriteImageJPanel])
            JR.call(JR.get(this, :jPanel1), :jm_updateUI, [])
            ImageToolJFrame.jstatic_set_imageProcessorInputCompositeInterface(l_spriteImageJPanel)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "generateMirrorSpriteJMenuItemActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_mirrorJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting", this, "generateMirrorJMenuItemActionPerformed"])
            l_mirrorImageJPanel = MirrorImageJPanel.jnew(JR.get(this, :imageProcessorInput))
            JR.call(JR.get(this, :jPanel1), :jm_removeAll, [])
            JR.call(JR.get(this, :jPanel1), :jm_add, [l_mirrorImageJPanel])
            JR.call(JR.get(this, :jPanel1), :jm_updateUI, [])
            ImageToolJFrame.jstatic_set_imageProcessorInputCompositeInterface(l_mirrorImageJPanel)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "generateMirrorJMenuItemActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getColorRangeInterface(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_colorRangeInterface = ColorRange.jnew()
        JR.call(l_colorRangeInterface, :jm_setMinRed, [JR.call(JR.call(JR.call(this, :jm_getMinRedJTextField, []), :jm_getText, []), :jm_intValue, [])])
        JR.call(l_colorRangeInterface, :jm_setMaxRed, [JR.call(JR.call(JR.call(this, :jm_getMaxRedJTextField, []), :jm_getText, []), :jm_intValue, [])])
        JR.call(l_colorRangeInterface, :jm_setMinGreen, [JR.call(JR.call(JR.call(this, :jm_getMinGreenJTextField, []), :jm_getText, []), :jm_intValue, [])])
        JR.call(l_colorRangeInterface, :jm_setMaxGreen, [JR.call(JR.call(JR.call(this, :jm_getMaxGreenJTextField, []), :jm_getText, []), :jm_intValue, [])])
        JR.call(l_colorRangeInterface, :jm_setMinBlue, [JR.call(JR.call(JR.call(this, :jm_getMinBlueJTextField, []), :jm_getText, []), :jm_intValue, [])])
        JR.call(l_colorRangeInterface, :jm_setMaxBlue, [JR.call(JR.call(JR.call(this, :jm_getMaxBlueJTextField, []), :jm_getText, []), :jm_intValue, [])])
        throw({:jreturn, l_colorRangeInterface})
    end)
  end


  def jm_getMaxBlueJTextField(this) do
    _ = this
    JR.get(this, :maxBlueJTextField)
  end


  def jm_setMaxBlueJTextField(this, p_maxBlueJTextField) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :maxBlueJTextField, JR.get(this, :maxBlueJTextField))
    end)
  end


  def jm_getMaxGreenJTextField(this) do
    _ = this
    JR.get(this, :maxGreenJTextField)
  end


  def jm_setMaxGreenJTextField(this, p_maxGreenJTextField) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :maxGreenJTextField, JR.get(this, :maxGreenJTextField))
    end)
  end


  def jm_getMaxRedJTextField(this) do
    _ = this
    JR.get(this, :maxRedJTextField)
  end


  def jm_setMaxRedJTextField(this, p_maxRedJTextField) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :maxRedJTextField, JR.get(this, :maxRedJTextField))
    end)
  end


  def jm_getMinBlueJTextField(this) do
    _ = this
    JR.get(this, :minBlueJTextField)
  end


  def jm_setMinBlueJTextField(this, p_minBlueJTextField) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :minBlueJTextField, JR.get(this, :minBlueJTextField))
    end)
  end


  def jm_getMinGreenJTextField(this) do
    _ = this
    JR.get(this, :minGreenJTextField)
  end


  def jm_setMinGreenJTextField(this, p_minGreenJTextField) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :minGreenJTextField, JR.get(this, :minGreenJTextField))
    end)
  end


  def jm_getMinRedJTextField(this) do
    _ = this
    JR.get(this, :minRedJTextField)
  end


  def jm_setMinRedJTextField(this, p_minRedJTextField) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :minRedJTextField, JR.get(this, :minRedJTextField))
    end)
  end
end


