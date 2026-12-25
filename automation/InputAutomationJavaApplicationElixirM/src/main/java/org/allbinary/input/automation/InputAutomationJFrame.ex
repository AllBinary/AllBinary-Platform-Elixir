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
# package org.allbinary.input.automation

defmodule InputAutomationJFrame do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JFrame
  def jinterfaces(), do: [InputAutomationConfigurationModuleChangeListener, InputAutomationRobotChangeListener, HelpSetListener]
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_destroy, 0), do: true
  def jstatic_method?(:jm_create, 1), do: true
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_helpSetAdded), do: HelpSetEvent
  def jparam_type(:jm_helpSetRemoved), do: HelpSetEvent
  def jparam_type(:jm_subscriptionJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_updatesJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_aboutJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_modulesJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_helpJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_stopOnFocusJCheckBoxMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_optionsJMenuActionPerformed), do: ActionEvent
  def jparam_type(:jm_formWindowLostFocus), do: J.WindowEvent
  def jparam_type(:jm_formWindowGainedFocus), do: J.WindowEvent
  def jparam_type(:jm_formFocusLost), do: J.FocusEvent
  def jparam_type(:jm_formFocusGained), do: J.FocusEvent
  def jparam_type(:jm_inputAutomationModuleJListValueChanged), do: ListSelectionEvent
  def jparam_type(:jm_stopJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_startJMenuItemActionPerformed), do: ActionEvent
  def jparam_type(:jm_setAutomationModuleConfigurationJPanel), do: JPanel
  def jparam_type(_), do: nil

def jstatic_INPUTAUTOMATION_JFRAME(), do: JR.static_get(__MODULE__, :INPUTAUTOMATION_JFRAME, fn -> nil end)
  def jstatic_set_INPUTAUTOMATION_JFRAME(value), do: JR.static_put(__MODULE__, :INPUTAUTOMATION_JFRAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :inputAutomationModuleConfigurations, nil)
    JR.put(this, :inputAutomationModuleFactory, nil)
    JR.put(this, :inputAutomationModuleInterface, nil)
    JR.put(this, :runnableInterface, nil)
    JR.put(this, :thread, nil)
    JR.put(this, :helpSet, nil)
    JR.put(this, :uri, nil)
    JR.put(this, :aboutJMenuItem, nil)
    JR.put(this, :automationModuleConfigurationJPanel, nil)
    JR.put(this, :gameRobotJTabbedPane, nil)
    JR.put(this, :helpJMenuItem, nil)
    JR.put(this, :inputAutomationModuleJList, nil)
    JR.put(this, :inputAutomationModuleJPanel, nil)
    JR.put(this, :jScrollPane1, nil)
    JR.put(this, :mainJMenuBar, nil)
    JR.put(this, :modulesJMenuItem, nil)
    JR.put(this, :noModuleSelectedJDialog, nil)
    JR.put(this, :noModuleSelectedJLabel, nil)
    JR.put(this, :optionsJMenu, nil)
    JR.put(this, :processingJMenu, nil)
    JR.put(this, :startJMenuItem, nil)
    JR.put(this, :stopJMenuItem, nil)
    JR.put(this, :stopOnFocusJCheckBoxMenuItem, nil)
    JR.put(this, :subscriptionJMenuItem, nil)
    JR.put(this, :toolsJMenu, nil)
    JR.put(this, :updatesJMenuItem, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :inputAutomationModuleConfigurations, InputAutomationModuleConfigurations.jnew())
        
        
        
        
        
        JR.rput(this, :uri, URI.jnew("http://geocities.com/allbinary/"))
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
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
        JR.lset(f, :url, JR.call(JR.class_name(this), :jm_getResource, ["/help/Help.hs"]))
        JR.call(JR.get(this, :logUtil), :jm_putF, ["URL: " <> JR.str(JR.lget(f, :url)), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.rput(this, :helpSet, JR.call(JavaHelpUtil.jm_getInstance(), :jm_getHelpSet, [JR.lget(f, :url)]))
        JR.lset(f, :url, JR.call(JR.class_name(this), :jm_getResource, ["/resources/allbinaryicon8bit.jpg"]))
        l_imageIcon = ImageIcon.jnew(JR.lget(f, :url))
        JR.call(this, :jm_setIconImage, [JR.call(l_imageIcon, :jm_getImage, [])])
        __MODULE__.jm_init(this)
    end)
  end


  def jm_helpSetAdded(this, p_helpSetEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :helpSet), :jm_add, [JR.call(p_helpSetEvent, :jm_getHelpSet, [])])
    end)
  end


  def jm_helpSetRemoved(this, p_helpSetEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :helpSet), :jm_remove, [JR.call(p_helpSetEvent, :jm_getHelpSet, [])])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_inputAutomationConfigurationFactory = InputAutomationConfigurationFactory.jm_getInstance()
        JR.call(l_inputAutomationConfigurationFactory, :jm_init, [InputAutomationClientInformationFactory.jm_getInstance()])
        l_inputAutomationModuleConfigurationList = JR.call(JR.get(l_inputAutomationConfigurationFactory, :inputAutomationConfiguration), :jm_getInputAutomationModuleConfigurationList, [])
        if (l_inputAutomationModuleConfigurationList == nil) do
            nil
        else
            JR.rput(this, :inputAutomationModuleConfigurations, InputAutomationModuleConfigurations.jnew(l_inputAutomationModuleConfigurationList))
        end
        JR.rput(this, :inputAutomationModuleFactory, InputAutomationModuleFactoryFactory.jnew(JR.get(this, :inputAutomationModuleConfigurations), this))
        JR.call((JListSwingWorker.jnew(JR.get(this, :inputAutomationModuleJList), JR.call(JR.get(this, :inputAutomationModuleFactory), :jm_getListModel, []))), :jm_execute, [])
        JR.call(JR.get(this, :gameRobotJTabbedPane), :jm_setEnabledAt, [1, false])
        JR.call(JR.get(this, :gameRobotJTabbedPane), :jm_setSelectedIndex, [0])
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :noModuleSelectedJDialog, JDialog.jnew())
        JR.rput(this, :noModuleSelectedJLabel, JLabel.jnew())
        JR.rput(this, :gameRobotJTabbedPane, JTabbedPane.jnew())
        JR.rput(this, :inputAutomationModuleJPanel, JPanel.jnew())
        JR.rput(this, :jScrollPane1, JScrollPane.jnew())
        JR.rput(this, :inputAutomationModuleJList, JList.jnew())
        JR.rput(this, :automationModuleConfigurationJPanel, JPanel.jnew())
        JR.rput(this, :mainJMenuBar, JMenuBar.jnew())
        JR.rput(this, :processingJMenu, JMenu.jnew())
        JR.rput(this, :startJMenuItem, JMenuItem.jnew())
        JR.rput(this, :stopJMenuItem, JMenuItem.jnew())
        JR.rput(this, :optionsJMenu, JMenu.jnew())
        JR.rput(this, :stopOnFocusJCheckBoxMenuItem, JCheckBoxMenuItem.jnew())
        JR.rput(this, :toolsJMenu, JMenu.jnew())
        JR.rput(this, :helpJMenuItem, JMenuItem.jnew())
        JR.rput(this, :updatesJMenuItem, JMenuItem.jnew())
        JR.rput(this, :subscriptionJMenuItem, JMenuItem.jnew())
        JR.rput(this, :modulesJMenuItem, JMenuItem.jnew())
        JR.rput(this, :aboutJMenuItem, JMenuItem.jnew())
        JR.call(JR.get(this, :noModuleSelectedJDialog), :jm_setMinimumSize, [Dimension.jnew(200, 100)])
        JR.call(JR.get(this, :noModuleSelectedJLabel), :jm_setText, ["Please Select A Module"])
        l_noModuleSelectedJDialogLayout = GroupLayout.jnew(JR.call(JR.get(this, :noModuleSelectedJDialog), :jm_getContentPane, []))
        JR.call(JR.call(JR.get(this, :noModuleSelectedJDialog), :jm_getContentPane, []), :jm_setLayout, [l_noModuleSelectedJDialogLayout])
        JR.call(l_noModuleSelectedJDialogLayout, :jm_setHorizontalGroup, [JR.call(JR.call(l_noModuleSelectedJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_noModuleSelectedJDialogLayout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addComponent, [JR.get(this, :noModuleSelectedJLabel)]), :jm_addContainerGap, [GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()])])])
        JR.call(l_noModuleSelectedJDialogLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_noModuleSelectedJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :noModuleSelectedJLabel), JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), GroupLayout.jstatic_DEFAULT_SIZE(), 48, J.Short.jstatic_MAX_VALUE()])])
        JR.implicit(this, __MODULE__, :jm_setDefaultCloseOperation, [WindowConstants.jstatic_EXIT_ON_CLOSE()])
        JR.call(this, :jm_setMinimumSize, [Dimension.jnew(325, 215)])
        JR.implicit(this, __MODULE__, :jm_setResizable, [false])
        JR.implicit(this, __MODULE__, :jm_addWindowFocusListener, [InputAutomationJFrame_Anon_initComponents_1.jnew(this)])
        JR.implicit(this, __MODULE__, :jm_addFocusListener, [InputAutomationJFrame_Anon_initComponents_2.jnew(this)])
        JR.call(JR.get(this, :gameRobotJTabbedPane), :jm_setMinimumSize, [Dimension.jnew(320, 200)])
        JR.call(JR.get(this, :inputAutomationModuleJList), :jm_setMinimumSize, [Dimension.jnew(200, 0)])
        JR.call(JR.get(this, :inputAutomationModuleJList), :jm_addListSelectionListener, [InputAutomationJFrame_Anon_initComponents_3.jnew(this)])
        JR.call(JR.get(this, :jScrollPane1), :jm_setViewportView, [JR.get(this, :inputAutomationModuleJList)])
        l_inputAutomationModuleJPanelLayout = GroupLayout.jnew(JR.get(this, :inputAutomationModuleJPanel))
        JR.call(JR.get(this, :inputAutomationModuleJPanel), :jm_setLayout, [l_inputAutomationModuleJPanelLayout])
        JR.call(l_inputAutomationModuleJPanelLayout, :jm_setHorizontalGroup, [JR.call(JR.call(l_inputAutomationModuleJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_inputAutomationModuleJPanelLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jScrollPane1), GroupLayout.jstatic_PREFERRED_SIZE(), 199, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addContainerGap, [367, J.Short.jstatic_MAX_VALUE()])])])
        JR.call(l_inputAutomationModuleJPanelLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_inputAutomationModuleJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_inputAutomationModuleJPanelLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :jScrollPane1), GroupLayout.jstatic_PREFERRED_SIZE(), 330, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addContainerGap, [GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()])])])
        JR.call(JR.get(this, :gameRobotJTabbedPane), :jm_addTab, ["Modules", JR.get(this, :inputAutomationModuleJPanel)])
        l_automationModuleConfigurationJPanelLayout = GroupLayout.jnew(JR.get(this, :automationModuleConfigurationJPanel))
        JR.call(JR.get(this, :automationModuleConfigurationJPanel), :jm_setLayout, [l_automationModuleConfigurationJPanelLayout])
        JR.call(l_automationModuleConfigurationJPanelLayout, :jm_setHorizontalGroup, [JR.call(JR.call(l_automationModuleConfigurationJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 566, J.Short.jstatic_MAX_VALUE()])])
        JR.call(l_automationModuleConfigurationJPanelLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_automationModuleConfigurationJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 334, J.Short.jstatic_MAX_VALUE()])])
        JR.call(JR.get(this, :gameRobotJTabbedPane), :jm_addTab, ["Configuration", JR.get(this, :automationModuleConfigurationJPanel)])
        JR.call(JR.get(this, :processingJMenu), :jm_setText, ["Processing"])
        JR.call(JR.get(this, :processingJMenu), :jm_setToolTipText, ["Set module processing state"])
        JR.call(JR.get(this, :startJMenuItem), :jm_setText, [JR.get(JR.get(this, :commonStrings), :START)])
        JR.call(JR.get(this, :startJMenuItem), :jm_addActionListener, [InputAutomationJFrame_Anon_initComponents_4.jnew(this)])
        JR.call(JR.get(this, :processingJMenu), :jm_add, [JR.get(this, :startJMenuItem)])
        JR.call(JR.get(this, :stopJMenuItem), :jm_setText, ["Stop"])
        JR.call(JR.get(this, :stopJMenuItem), :jm_addActionListener, [InputAutomationJFrame_Anon_initComponents_5.jnew(this)])
        JR.call(JR.get(this, :processingJMenu), :jm_add, [JR.get(this, :stopJMenuItem)])
        JR.call(JR.get(this, :mainJMenuBar), :jm_add, [JR.get(this, :processingJMenu)])
        JR.call(JR.get(this, :optionsJMenu), :jm_setText, ["Options"])
        JR.call(JR.get(this, :optionsJMenu), :jm_addActionListener, [InputAutomationJFrame_Anon_initComponents_6.jnew(this)])
        JR.call(JR.get(this, :stopOnFocusJCheckBoxMenuItem), :jm_setSelected, [true])
        JR.call(JR.get(this, :stopOnFocusJCheckBoxMenuItem), :jm_setEnabled, [false])
        JR.call(JR.get(this, :stopOnFocusJCheckBoxMenuItem), :jm_setLabel, ["Stop Module On Focus"])
        JR.call(JR.get(this, :stopOnFocusJCheckBoxMenuItem), :jm_addActionListener, [InputAutomationJFrame_Anon_initComponents_7.jnew(this)])
        JR.call(JR.get(this, :optionsJMenu), :jm_add, [JR.get(this, :stopOnFocusJCheckBoxMenuItem)])
        JR.call(JR.get(this, :mainJMenuBar), :jm_add, [JR.get(this, :optionsJMenu)])
        JR.call(JR.get(this, :toolsJMenu), :jm_setText, ["Help"])
        JR.call(JR.get(this, :helpJMenuItem), :jm_setText, ["Help"])
        JR.call(JR.get(this, :helpJMenuItem), :jm_addActionListener, [InputAutomationJFrame_Anon_initComponents_8.jnew(this)])
        JR.call(JR.get(this, :toolsJMenu), :jm_add, [JR.get(this, :helpJMenuItem)])
        JR.call(JR.get(this, :updatesJMenuItem), :jm_setText, ["Updates"])
        JR.call(JR.get(this, :updatesJMenuItem), :jm_addActionListener, [InputAutomationJFrame_Anon_initComponents_9.jnew(this)])
        JR.call(JR.get(this, :toolsJMenu), :jm_add, [JR.get(this, :updatesJMenuItem)])
        JR.call(JR.get(this, :subscriptionJMenuItem), :jm_setText, ["Subscription"])
        JR.call(JR.get(this, :subscriptionJMenuItem), :jm_addActionListener, [InputAutomationJFrame_Anon_initComponents_10.jnew(this)])
        JR.call(JR.get(this, :toolsJMenu), :jm_add, [JR.get(this, :subscriptionJMenuItem)])
        JR.call(JR.get(this, :modulesJMenuItem), :jm_setText, ["Module Manager"])
        JR.call(JR.get(this, :modulesJMenuItem), :jm_addActionListener, [InputAutomationJFrame_Anon_initComponents_11.jnew(this)])
        JR.call(JR.get(this, :toolsJMenu), :jm_add, [JR.get(this, :modulesJMenuItem)])
        JR.call(JR.get(this, :aboutJMenuItem), :jm_setText, ["About"])
        JR.call(JR.get(this, :aboutJMenuItem), :jm_addActionListener, [InputAutomationJFrame_Anon_initComponents_12.jnew(this)])
        JR.call(JR.get(this, :toolsJMenu), :jm_add, [JR.get(this, :aboutJMenuItem)])
        JR.call(JR.get(this, :mainJMenuBar), :jm_add, [JR.get(this, :toolsJMenu)])
        JR.implicit(this, __MODULE__, :jm_setJMenuBar, [JR.get(this, :mainJMenuBar)])
        l_layout = GroupLayout.jnew(JR.implicit(this, __MODULE__, :jm_getContentPane, []))
        JR.call(JR.implicit(this, __MODULE__, :jm_getContentPane, []), :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :gameRobotJTabbedPane), JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), GroupLayout.jstatic_DEFAULT_SIZE(), 571, J.Short.jstatic_MAX_VALUE()])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :gameRobotJTabbedPane), JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), GroupLayout.jstatic_DEFAULT_SIZE(), 359, J.Short.jstatic_MAX_VALUE()])])
        JR.implicit(this, __MODULE__, :jm_pack, [])
    end)
  end


  def jm_subscriptionJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(Desktop.jm_getDesktop(), :jm_browse, [JR.get(this, :uri)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "subscriptionJMenuItemActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_updatesJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(Desktop.jm_getDesktop(), :jm_browse, [JR.get(this, :uri)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "updatesJMenuItemActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_aboutJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_textJDialog = BasicTextJDialog.jnew("Copyright (c) 2002-2007 AllBinary")
        JR.call(l_textJDialog, :jm_setVisible, [true])
        JR.call(l_textJDialog, :jm_setLocationRelativeTo, [this])
    end)
  end


  def jm_modulesJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(DesktopBundle.jnew(), :jm_start, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "modulesJMenuItemActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_helpJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JavaHelpUtil.jm_getInstance(), :jm_show, [JR.get(this, :helpSet)])
    end)
  end


  def jm_stopOnFocusJCheckBoxMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_optionsJMenuActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_formWindowLostFocus(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Nothing", this, "focusLost"])
    end)
  end


  def jm_formWindowGainedFocus(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :stopOnFocusJCheckBoxMenuItem), :jm_isSelected, []) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Stopping", this, "focusGained"])
            if (JR.get(this, :runnableInterface) != nil) do
                JR.call(JR.get(this, :runnableInterface), :jm_setRunning, [false])
            end
        end
    end)
  end


  def jm_formFocusLost(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_formFocusGained(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_inputAutomationModuleJListValueChanged(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_gameAutomationRobotModuleNameString = JR.call(JR.get(this, :inputAutomationModuleJList), :jm_getSelectedValue, [])
            if (l_gameAutomationRobotModuleNameString != nil) do
                JR.rput(this, :inputAutomationModuleInterface, JR.call(JR.get(this, :inputAutomationModuleFactory), :jm_getInstance, [l_gameAutomationRobotModuleNameString]))
                JR.call(JR.call(this, :jm_getAutomationModuleConfigurationJPanel, []), :jm_removeAll, [])
                l_layout = JR.call(JR.call(this, :jm_getAutomationModuleConfigurationJPanel, []), :jm_getLayout, [])
                JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 395, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.call(JR.get(this, :inputAutomationModuleInterface), :jm_getConfigurationJPanel, []), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])])
                JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 256, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.call(JR.get(this, :inputAutomationModuleInterface), :jm_getConfigurationJPanel, []), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])])
                JR.call(JR.get(this, :gameRobotJTabbedPane), :jm_setEnabledAt, [1, true])
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Setting Module: " <> JR.str(l_gameAutomationRobotModuleNameString) <> " and Configuration JPanel", this, "gameAutomationRobotModuleJListValueChanged"])
            else
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Module name was null", this, "gameAutomationRobotModuleJListValueChanged"])
                JR.call(JR.get(this, :gameRobotJTabbedPane), :jm_setEnabledAt, [1, false])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "gameAutomationRobotModuleJListValueChanged", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_stopJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :runnableInterface) != nil) do
            JR.call(JR.get(this, :runnableInterface), :jm_setRunning, [false])
        else
            JR.call(JR.get(this, :noModuleSelectedJDialog), :jm_setVisible, [true])
            JR.call(JR.get(this, :noModuleSelectedJDialog), :jm_setLocationRelativeTo, [this])
        end
    end)
  end


  def jm_startJMenuItemActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting", this, "startJMenuItemActionPerformed"])
            if (JR.get(this, :inputAutomationModuleInterface) != nil) do
                JR.rput(this, :runnableInterface, JR.call(JR.get(this, :inputAutomationModuleInterface), :jm_getInstance, []))
                if (JR.get(this, :runnableInterface) != nil) do
                    JR.rput(this, :thread, J.Thread.jnew(JR.get(this, :runnableInterface)))
                    JR.call(JR.get(this, :thread), :jm_setPriority, [JR.int32(J.Thread.jstatic_MIN_PRIORITY() + 1)])
                    JR.call(JR.get(this, :thread), :jm_start, [])
                else
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Runnnable was null", this, "startJMenuItemActionPerformed"])
                    JR.call(JR.get(this, :noModuleSelectedJDialog), :jm_setVisible, [true])
                    JR.call(JR.get(this, :noModuleSelectedJDialog), :jm_setLocationRelativeTo, [this])
                end
            else
                JR.call(JR.get(this, :logUtil), :jm_putF, ["InputAutomationModuleInterface was null", this, "startJMenuItemActionPerformed"])
                JR.call(JR.get(this, :noModuleSelectedJDialog), :jm_setVisible, [true])
                JR.call(JR.get(this, :noModuleSelectedJDialog), :jm_setLocationRelativeTo, [this])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "startJMenuItemActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getInstance() do
    InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME()
  end


  def jm_destroy() do
    JR.method(fn ->
      _ = nil
        JR.call(InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME(), :jm_setVisible, [false])
    end)
  end


  def jm_create(p_inputAutomationBundleActivatorListenerInterface) do
    JR.method(fn ->
      _ = nil
        LogConfigTypeFactory.jm_getInstance()
        l_appUrlGlobals = AppUrlGlobals.jnew()
        JR.call(l_appUrlGlobals, :jm_setWebappPath, ["G:/mnt/bc/mydev/work_automation/automation/run/"])
        URLGLOBALS.jm_init(l_appUrlGlobals)
        WebappClassLoaderInfo.jm_setLoader(JR.call(JR.class_name(l_appUrlGlobals), :jm_getClassLoader, []))
        EventQueue.jm_invokeLater(InputAutomationJFrame_Anon_create_1.jnew(p_inputAutomationBundleActivatorListenerInterface))
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      _ = nil
        InputAutomationJFrame.jm_create(nil)
    end)
  end


  def jm_getAutomationModuleConfigurationJPanel(this) do
    _ = this
    JR.get(this, :automationModuleConfigurationJPanel)
  end


  def jm_setAutomationModuleConfigurationJPanel(this, p_automationModuleConfigurationJPanel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :automationModuleConfigurationJPanel, p_automationModuleConfigurationJPanel)
    end)
  end


  def jm_onAdd(this, p_inputAutomationRobotChangeEvent) do
    cond do
      JR.instance_of(p_inputAutomationRobotChangeEvent, InputAutomationRobotChangeEvent) -> jm_onAdd__LInputAutomationRobotChangeEvent_2(this, p_inputAutomationRobotChangeEvent)
      true -> jm_onAdd__LInputAutomationConfigurationModuleChangeEvent_2(this, p_inputAutomationRobotChangeEvent)
    end
  end

  # Java overload onAdd(InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationChangeEvent) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_onAdd__LInputAutomationRobotChangeEvent_2(this, p_inputAutomationRobotChangeEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "onAdd"])
            JR.call(InputRobotFactory.jm_getInstance(), :jm_add, [JR.call(JR.call(p_inputAutomationRobotChangeEvent, :jm_getInputAutomationRobotInterfaceWrapper, []), :jm_getInputRobotInterface, [])])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "onAdd", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_onAdd__LInputAutomationConfigurationModuleChangeEvent_2(this, p_inputAutomationConfigurationChangeEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "onAdd"])
            JR.call(JR.get(this, :inputAutomationModuleConfigurations), :jm_add, [JR.call(p_inputAutomationConfigurationChangeEvent, :jm_getInputAutomationModuleConfiguration, [])])
            __MODULE__.jm_init(this)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "onAdd", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_onRemove(this, p_inputAutomationRobotChangeEvent) do
    cond do
      JR.instance_of(p_inputAutomationRobotChangeEvent, InputAutomationRobotChangeEvent) -> jm_onRemove__LInputAutomationRobotChangeEvent_2(this, p_inputAutomationRobotChangeEvent)
      true -> jm_onRemove__LInputAutomationConfigurationModuleChangeEvent_2(this, p_inputAutomationRobotChangeEvent)
    end
  end

  # Java overload onRemove(InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationChangeEvent) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_onRemove__LInputAutomationRobotChangeEvent_2(this, p_inputAutomationRobotChangeEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "onRemove"])
            JR.call(InputRobotFactory.jm_getInstance(), :jm_add, [JR.call(JR.call(p_inputAutomationRobotChangeEvent, :jm_getInputAutomationRobotInterfaceWrapper, []), :jm_getInputRobotInterface, [])])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "onRemove", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_onRemove__LInputAutomationConfigurationModuleChangeEvent_2(this, p_inputAutomationConfigurationChangeEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "onRemove"])
            l_inputAutomationConfiguration = JR.get(InputAutomationConfigurationFactory.jm_getInstance(), :inputAutomationConfiguration)
            l_inputAutomationModuleConfigurationList = JR.call(l_inputAutomationConfiguration, :jm_getInputAutomationModuleConfigurationList, [])
            if (l_inputAutomationModuleConfigurationList == nil) do
                l_logUtil = LogUtil.jm_getInstance()
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(l_logUtil, :jm_putF, ["inputAutomationModuleConfigurationList: " <> JR.str(l_inputAutomationModuleConfigurationList), this, JR.get(l_commonStrings, :INIT)])
                throw({:jexception, JR.exception("Exception", "")})
            end
            l_inputAutomationModuleConfigurations = InputAutomationModuleConfigurations.jnew(JR.call(l_inputAutomationConfiguration, :jm_getInputAutomationModuleConfigurationList, []))
            JR.call(l_inputAutomationModuleConfigurations, :jm_remove, [JR.call(p_inputAutomationConfigurationChangeEvent, :jm_getInputAutomationModuleConfiguration, [])])
            __MODULE__.jm_init(this)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "onRemove", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


end


