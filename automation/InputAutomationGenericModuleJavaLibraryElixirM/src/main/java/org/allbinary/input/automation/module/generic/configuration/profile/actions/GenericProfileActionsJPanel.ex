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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

defmodule GenericProfileActionsJPanel do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JPanel
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_saveJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_updateProfileActionUI), do: String
  def jparam_type(:jm_genericProfileActionsJListValueChanged), do: ListSelectionEvent
  def jparam_type(:jm_okNewProfileActionJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_deleteActionJButtonActionPerformed), do: ActionEvent
  def jparam_type(:jm_setGenericProfileActionJPanel), do: GenericProfileActionJPanel
  def jparam_type(:jm_setGenericProfileActions), do: GenericProfileActions
  def jparam_type(:jm_newActionJButtonActionPerformed), do: ActionEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :genericProfileActions, nil)
    JR.put(this, :genericProfileActionJPanel, nil)
    JR.put(this, :blankGenericProfileActionJPanel, nil)
    JR.put(this, :deleteActionJButton, nil)
    JR.put(this, :genericProfileActionsJList, nil)
    JR.put(this, :genericProfileActionsJPanel, nil)
    JR.put(this, :genericProfileActionsJScrollPane, nil)
    JR.put(this, :newActionJButton, nil)
    JR.put(this, :newProfileActionJDialog, nil)
    JR.put(this, :newProfileActionJLabel, nil)
    JR.put(this, :newProfileActionJTextField, nil)
    JR.put(this, :okNewProfileActionJButton, nil)
    JR.put(this, :saveJButton, nil)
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
      JPanel.jinit(this)
      jinitfields(this)
        __MODULE__.jm_initComponents(this)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :newProfileActionJDialog, JDialog.jnew())
        JR.rput(this, :newProfileActionJLabel, JLabel.jnew())
        JR.rput(this, :okNewProfileActionJButton, JButton.jnew())
        JR.rput(this, :newProfileActionJTextField, JTextField.jnew())
        JR.rput(this, :genericProfileActionsJPanel, JPanel.jnew())
        JR.rput(this, :genericProfileActionsJScrollPane, JScrollPane.jnew())
        JR.rput(this, :genericProfileActionsJList, JList.jnew())
        JR.rput(this, :newActionJButton, JButton.jnew())
        JR.rput(this, :deleteActionJButton, JButton.jnew())
        JR.rput(this, :saveJButton, JButton.jnew())
        JR.rput(this, :blankGenericProfileActionJPanel, JPanel.jnew())
        JR.call(JR.get(this, :newProfileActionJDialog), :jm_setMinimumSize, [Dimension.jnew(250, 150)])
        JR.call(JR.get(this, :newProfileActionJDialog), :jm_setResizable, [false])
        JR.call(JR.get(this, :newProfileActionJLabel), :jm_setText, ["New Action Name"])
        JR.call(JR.get(this, :okNewProfileActionJButton), :jm_setText, ["Ok"])
        JR.call(JR.get(this, :okNewProfileActionJButton), :jm_addActionListener, [GenericProfileActionsJPanel_Anon_initComponents_1.jnew(this)])
        l_newProfileActionJDialogLayout = GroupLayout.jnew(JR.call(JR.get(this, :newProfileActionJDialog), :jm_getContentPane, []))
        JR.call(JR.call(JR.get(this, :newProfileActionJDialog), :jm_getContentPane, []), :jm_setLayout, [l_newProfileActionJDialogLayout])
        JR.call(l_newProfileActionJDialogLayout, :jm_setHorizontalGroup, [JR.call(JR.call(l_newProfileActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_newProfileActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_newProfileActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_newProfileActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGap, [93, 93, 93]), :jm_addComponent, [JR.get(this, :okNewProfileActionJButton)])]), :jm_addGroup, [JR.call(JR.call(JR.call(l_newProfileActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGap, [75, 75, 75]), :jm_addComponent, [JR.get(this, :newProfileActionJLabel)])]), :jm_addGroup, [JR.call(JR.call(JR.call(l_newProfileActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addGap, [29, 29, 29]), :jm_addComponent, [JR.get(this, :newProfileActionJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), 178, GroupLayout.jstatic_PREFERRED_SIZE()])])]), :jm_addContainerGap, [34, J.Short.jstatic_MAX_VALUE()])])])
        JR.call(l_newProfileActionJDialogLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_newProfileActionJDialogLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_newProfileActionJDialogLayout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addComponent, [JR.get(this, :newProfileActionJLabel)]), :jm_addGap, [21, 21, 21]), :jm_addComponent, [JR.get(this, :newProfileActionJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), 20, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :okNewProfileActionJButton)]), :jm_addContainerGap, [])])])
        JR.call(JR.get(this, :genericProfileActionsJPanel), :jm_setPreferredSize, [Dimension.jnew(10000, 10000)])
        JR.call(JR.get(this, :genericProfileActionsJList), :jm_addListSelectionListener, [GenericProfileActionsJPanel_Anon_initComponents_2.jnew(this)])
        JR.call(JR.get(this, :genericProfileActionsJScrollPane), :jm_setViewportView, [JR.get(this, :genericProfileActionsJList)])
        JR.call(JR.get(this, :newActionJButton), :jm_setText, ["New"])
        JR.call(JR.get(this, :newActionJButton), :jm_addActionListener, [GenericProfileActionsJPanel_Anon_initComponents_3.jnew(this)])
        JR.call(JR.get(this, :deleteActionJButton), :jm_setText, ["Delete"])
        JR.call(JR.get(this, :deleteActionJButton), :jm_addActionListener, [GenericProfileActionsJPanel_Anon_initComponents_4.jnew(this)])
        JR.call(JR.get(this, :saveJButton), :jm_setText, ["Save"])
        JR.call(JR.get(this, :saveJButton), :jm_addActionListener, [GenericProfileActionsJPanel_Anon_initComponents_5.jnew(this)])
        JR.call(JR.get(this, :blankGenericProfileActionJPanel), :jm_setMinimumSize, [Dimension.jnew(500, 300)])
        l_blankGenericProfileActionJPanelLayout = GroupLayout.jnew(JR.get(this, :blankGenericProfileActionJPanel))
        JR.call(JR.get(this, :blankGenericProfileActionJPanel), :jm_setLayout, [l_blankGenericProfileActionJPanelLayout])
        JR.call(l_blankGenericProfileActionJPanelLayout, :jm_setHorizontalGroup, [JR.call(JR.call(l_blankGenericProfileActionJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 500, J.Short.jstatic_MAX_VALUE()])])
        JR.call(l_blankGenericProfileActionJPanelLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_blankGenericProfileActionJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 296, J.Short.jstatic_MAX_VALUE()])])
        l_genericProfileActionsJPanelLayout = GroupLayout.jnew(JR.get(this, :genericProfileActionsJPanel))
        JR.call(JR.get(this, :genericProfileActionsJPanel), :jm_setLayout, [l_genericProfileActionsJPanelLayout])
        JR.call(l_genericProfileActionsJPanelLayout, :jm_setHorizontalGroup, [JR.call(JR.call(JR.call(l_genericProfileActionsJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_genericProfileActionsJPanelLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :genericProfileActionsJScrollPane), GroupLayout.jstatic_PREFERRED_SIZE(), 95, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :blankGenericProfileActionJPanel), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()])]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_genericProfileActionsJPanelLayout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :newActionJButton)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :deleteActionJButton)]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addComponent, [JR.get(this, :saveJButton)]), :jm_addContainerGap, [])])])
        JR.call(l_genericProfileActionsJPanelLayout, :jm_setVerticalGroup, [JR.call(JR.call(l_genericProfileActionsJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(l_genericProfileActionsJPanelLayout, :jm_createSequentialGroup, []), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_genericProfileActionsJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :newActionJButton)]), :jm_addComponent, [JR.get(this, :deleteActionJButton)]), :jm_addComponent, [JR.get(this, :saveJButton)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_genericProfileActionsJPanelLayout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING), false]), :jm_addComponent, [JR.get(this, :blankGenericProfileActionJPanel), 0, 296, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :genericProfileActionsJScrollPane), GroupLayout.jstatic_DEFAULT_SIZE(), 296, J.Short.jstatic_MAX_VALUE()])]), :jm_addContainerGap, [GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()])])])
        l_layout = GroupLayout.jnew(this)
        JR.call(this, :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addComponent, [JR.get(this, :genericProfileActionsJPanel), GroupLayout.jstatic_PREFERRED_SIZE(), 596, GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addContainerGap, [GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()])])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :genericProfileActionsJPanel), GroupLayout.jstatic_PREFERRED_SIZE(), 336, GroupLayout.jstatic_PREFERRED_SIZE()])])
    end)
  end


  def jm_setModel(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_defaultListModelHelper = JR.call(JR.call(this, :jm_getGenericProfileActions, []), :jm_getDefaultListModelHelper, [])
        if (JR.call(JR.call(l_defaultListModelHelper, :jm_getListModel, []), :jm_getSize, []) > 0) do
            JR.call(JR.get(this, :genericProfileActionsJList), :jm_setModel, [JR.call(l_defaultListModelHelper, :jm_getListModel, [])])
        end
    end)
  end


  def jm_saveJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.call(this, :jm_getGenericProfileActions, []), :jm_save, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "saveJButtonActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_updateProfileActionUI(this, p_profileActionNameString) when (is_binary(p_profileActionNameString) or is_nil(p_profileActionNameString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :blankGenericProfileActionJPanel), :jm_removeAll, [])
        if (p_profileActionNameString != nil) do
            l_genericProfileAction = JR.call(JR.call(this, :jm_getGenericProfileActions, []), :jm_getAction, [p_profileActionNameString])
            JR.call(this, :jm_setGenericProfileActionJPanel, [GenericProfileActionJPanel.jnew()])
            JR.call(JR.call(this, :jm_getGenericProfileActionJPanel, []), :jm_setGenericProfileAction, [l_genericProfileAction])
            JR.call(JR.call(this, :jm_getGenericProfileActionJPanel, []), :jm_updateProfileActionUI, [])
            l_layout = JR.call(JR.get(this, :blankGenericProfileActionJPanel), :jm_getLayout, [])
            JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 395, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.call(this, :jm_getGenericProfileActionJPanel, []), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])])
            JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGap, [0, 256, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.call(this, :jm_getGenericProfileActionJPanel, []), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()])])
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Setting Configuration Profile Actions JPanel", this, "genericProfileActionsJListValueChanged"])
        end
    end)
  end

  def jm_updateProfileActionUI(this, a1), do: JR.scall(JPanel, :jm_updateProfileActionUI, [this, a1])


  def jm_genericProfileActionsJListValueChanged(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_profileActionNameString = JR.call(JR.get(this, :genericProfileActionsJList), :jm_getSelectedValue, [])
            __MODULE__.jm_updateProfileActionUI(this, l_profileActionNameString)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "genericProfileActionsJListValueChanged", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_okNewProfileActionJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_newActionName = JR.call(JR.get(this, :newProfileActionJTextField), :jm_getText, [])
            JR.call(JR.call(this, :jm_getGenericProfileActions, []), :jm_add, [l_newActionName])
            JR.call(this, :jm_setModel, [])
            JR.call(JR.get(this, :genericProfileActionsJList), :jm_setSelectedValue, [l_newActionName, true])
            JR.call(JR.get(this, :newProfileActionJDialog), :jm_setVisible, [false])
            __MODULE__.jm_updateProfileActionUI(this, l_newActionName)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "okNewProfileActionJButtonActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_deleteActionJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_anyType = JR.call(JR.get(this, :genericProfileActionsJList), :jm_getSelectedValues, [])
            (jloop_n75755 = fn jloop_n75755, l_index ->
              if (l_index < JR.alength(l_anyType)) do
                l_nextSelectedValueString = JR.aget(l_anyType, l_index)
                JR.call(JR.call(this, :jm_getGenericProfileActions, []), :jm_remove, [l_nextSelectedValueString])
                jloop_n75755.(jloop_n75755, JR.int32(l_index + 1))
              end
            end
            jloop_n75755.(jloop_n75755, 0))
            JR.call(this, :jm_selectFirstElement, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "deleteActionJButtonActionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_selectFirstElement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setModel, [])
        if (JR.call(JR.call(JR.get(this, :genericProfileActionsJList), :jm_getModel, []), :jm_getSize, []) > 0) do
            JR.call(JR.get(this, :genericProfileActionsJList), :jm_setSelectedValue, [JR.call(JR.call(JR.get(this, :genericProfileActionsJList), :jm_getModel, []), :jm_getElementAt, [0]), true])
            __MODULE__.jm_updateProfileActionUI(this, JR.call(JR.call(JR.get(this, :genericProfileActionsJList), :jm_getModel, []), :jm_getElementAt, [0]))
        else
            JR.call(JR.get(this, :blankGenericProfileActionJPanel), :jm_removeAll, [])
            JR.call(JR.get(this, :blankGenericProfileActionJPanel), :jm_repaint, [])
        end
    end)
  end


  def jm_getGenericProfileActionJPanel(this) do
    _ = this
    JR.get(this, :genericProfileActionJPanel)
  end


  def jm_setGenericProfileActionJPanel(this, p_genericProfileActionJPanel) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :genericProfileActionJPanel, p_genericProfileActionJPanel)
    end)
  end


  def jm_getGenericProfileActions(this) do
    _ = this
    JR.get(this, :genericProfileActions)
  end


  def jm_setGenericProfileActions(this, p_genericProfileActions) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :genericProfileActions, p_genericProfileActions)
    end)
  end


  def jm_newActionJButtonActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :newProfileActionJDialog), :jm_setVisible, [true])
    end)
  end
end


