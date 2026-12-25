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
# package org.allbinary.graphics.j2me.dialog

defmodule RotateJDialog do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JDialog
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_jButton1ActionPerformed), do: ActionEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :hashMap, nil)
    JR.put(this, :angleIncrementJTextField, nil)
    JR.put(this, :jButton1, nil)
    JR.put(this, :jLabel1, nil)
    JR.put(this, :jLabel2, nil)
    JR.put(this, :jPanel1, nil)
    JR.put(this, :totalRotationJTextField, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :hashMap, JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, []))
        
        
        
        
        
        
    nil
  end


  def jnew(p_parent, p_modal) when is_boolean(p_modal) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_parent, p_modal)
    this
  end

  def jinit(this, p_parent, p_modal) when is_boolean(p_modal) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JDialog.jinit(this, p_parent, p_modal)
        RotateJDialog.jinitfields(this)
        __MODULE__.jm_initComponents(this)
    end)
  end


  def jm_initComponents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :angleIncrementJTextField, JTextField.jnew())
        JR.rput(this, :jLabel1, JLabel.jnew())
        JR.rput(this, :totalRotationJTextField, JTextField.jnew())
        JR.rput(this, :jLabel2, JLabel.jnew())
        JR.rput(this, :jPanel1, JPanel.jnew())
        JR.rput(this, :jButton1, JButton.jnew())
        JR.implicit(this, __MODULE__, :jm_setDefaultCloseOperation, [WindowConstants.jstatic_DISPOSE_ON_CLOSE()])
        JR.call(JR.get(this, :angleIncrementJTextField), :jm_setText, ["36"])
        JR.call(JR.get(this, :jLabel1), :jm_setText, ["Angle Increment:"])
        JR.call(JR.get(this, :totalRotationJTextField), :jm_setText, ["360"])
        JR.call(JR.get(this, :jLabel2), :jm_setText, ["Total Angular Rotation:"])
        JR.call(JR.get(this, :jButton1), :jm_setText, ["OK"])
        JR.call(JR.get(this, :jButton1), :jm_addActionListener, [RotateJDialog_Anon_initComponents_1.jnew(this)])
        l_jPanel1Layout = GroupLayout.jnew(JR.get(this, :jPanel1))
        JR.call(JR.get(this, :jPanel1), :jm_setLayout, [l_jPanel1Layout])
        JR.call(l_jPanel1Layout, :jm_setHorizontalGroup, [JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(l_jPanel1Layout, :jm_createSequentialGroup, []), :jm_addGap, [62, 62, 62]), :jm_addComponent, [JR.get(this, :jButton1)]), :jm_addContainerGap, [62, J.Short.jstatic_MAX_VALUE()])])])
        JR.call(l_jPanel1Layout, :jm_setVerticalGroup, [JR.call(JR.call(l_jPanel1Layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :jButton1)])])
        l_layout = GroupLayout.jnew(JR.implicit(this, __MODULE__, :jm_getContentPane, []))
        JR.call(JR.implicit(this, __MODULE__, :jm_getContentPane, []), :jm_setLayout, [l_layout])
        JR.call(l_layout, :jm_setHorizontalGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :TRAILING)]), :jm_addComponent, [JR.get(this, :jLabel1)]), :jm_addComponent, [JR.get(this, :jLabel2)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :UNRELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addComponent, [JR.get(this, :totalRotationJTextField), JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), GroupLayout.jstatic_DEFAULT_SIZE(), 31, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :angleIncrementJTextField), JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), GroupLayout.jstatic_PREFERRED_SIZE(), 31, GroupLayout.jstatic_PREFERRED_SIZE()])]), :jm_addContainerGap, [])]), :jm_addComponent, [JR.get(this, :jPanel1), JR.get(GroupLayout.jstatic_Alignment(), :TRAILING), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), J.Short.jstatic_MAX_VALUE()])])
        JR.call(l_layout, :jm_setVerticalGroup, [JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :LEADING)]), :jm_addGroup, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_layout, :jm_createSequentialGroup, []), :jm_addContainerGap, []), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :angleIncrementJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :jLabel1)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED)]), :jm_addGroup, [JR.call(JR.call(JR.call(l_layout, :jm_createParallelGroup, [JR.get(GroupLayout.jstatic_Alignment(), :BASELINE)]), :jm_addComponent, [JR.get(this, :totalRotationJTextField), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addComponent, [JR.get(this, :jLabel2)])]), :jm_addPreferredGap, [JR.get(LayoutStyle.jstatic_ComponentPlacement(), :RELATED), 16, J.Short.jstatic_MAX_VALUE()]), :jm_addComponent, [JR.get(this, :jPanel1), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()]), :jm_addContainerGap, [])])])
        JR.implicit(this, __MODULE__, :jm_pack, [])
    end)
  end


  def jm_jButton1ActionPerformed(this, p_evt) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :hashMap), :jm_put, [0, JR.box_integer(JR.call(JR.get(this, :angleIncrementJTextField), :jm_getText, []), 32)])
            JR.call(JR.get(this, :hashMap), :jm_put, [1, JR.box_integer(JR.call(JR.get(this, :totalRotationJTextField), :jm_getText, []), 32)])
            JR.call((JR.call(this, :jm_getParent, [])), :jm_onHashMap, [JR.get(this, :hashMap)])
            JR.call(this, :jm_setVisible, [false])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :EXCEPTION), this, "jButton1ActionPerformed"])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      _ = nil
        EventQueue.jm_invokeLater(RotateJDialog_Anon_main_1.jnew())
    end)
  end
end


