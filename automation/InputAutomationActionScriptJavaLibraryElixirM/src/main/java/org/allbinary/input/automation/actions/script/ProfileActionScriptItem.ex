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
# package org.allbinary.input.automation.actions.script

defmodule ProfileActionScriptItem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: DefaultMutableTreeNode
  def jinterfaces(), do: [ProfileActionScriptItemInterface, ActionListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: J.Long
  def jparam_type(:jm_actionPerformed), do: ActionEvent
  def jparam_type(:jm_setJPopupMenu), do: JPopupMenu
  def jparam_type(_), do: nil

def jstatic_EDIT(), do: "Edit"
  def jstatic_set_EDIT(value), do: JR.static_put(__MODULE__, :EDIT, value)
def jstatic_DELETE(), do: "Delete"
  def jstatic_set_DELETE(value), do: JR.static_put(__MODULE__, :DELETE, value)
def jstatic_NEW_CONDITION(), do: "New Condition"
  def jstatic_set_NEW_CONDITION(value), do: JR.static_put(__MODULE__, :NEW_CONDITION, value)
def jstatic_NEW_INPUT(), do: "New Input"
  def jstatic_set_NEW_INPUT(value), do: JR.static_put(__MODULE__, :NEW_INPUT, value)
def jstatic_NEW_OUTPUT(), do: "New Output"
  def jstatic_set_NEW_OUTPUT(value), do: JR.static_put(__MODULE__, :NEW_OUTPUT, value)
def jstatic_NEW_COLOR_AT(), do: "Color At"
  def jstatic_set_NEW_COLOR_AT(value), do: JR.static_put(__MODULE__, :NEW_COLOR_AT, value)
def jstatic_NEW_TIME_INTERVAL(), do: "Time Interval"
  def jstatic_set_NEW_TIME_INTERVAL(value), do: JR.static_put(__MODULE__, :NEW_TIME_INTERVAL, value)
def jstatic_NEW_ALWAYS(), do: "Always On/Off"
  def jstatic_set_NEW_ALWAYS(value), do: JR.static_put(__MODULE__, :NEW_ALWAYS, value)
def jstatic_NEW_KEY_INPUT(), do: "Key"
  def jstatic_set_NEW_KEY_INPUT(value), do: JR.static_put(__MODULE__, :NEW_KEY_INPUT, value)
def jstatic_NEW_MOUSE_INPUT(), do: "Mouse"
  def jstatic_set_NEW_MOUSE_INPUT(value), do: JR.static_put(__MODULE__, :NEW_MOUSE_INPUT, value)
def jstatic_NEW_JOYSTICK_INPUT(), do: "Joystick"
  def jstatic_set_NEW_JOYSTICK_INPUT(value), do: JR.static_put(__MODULE__, :NEW_JOYSTICK_INPUT, value)
def jstatic_NEW_IMAGE_OUTPUT(), do: "Image"
  def jstatic_set_NEW_IMAGE_OUTPUT(value), do: JR.static_put(__MODULE__, :NEW_IMAGE_OUTPUT, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :jPopupMenu, nil)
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


  def jnew(p_label, p_node) when (is_binary(p_label) or is_nil(p_label)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label, p_node)
    this
  end

  def jinit(this, p_label, p_node) when (is_binary(p_label) or is_nil(p_label)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        DefaultMutableTreeNode.jinit(this, p_label)
        ProfileActionScriptItem.jinitfields(this)
        __MODULE__.jm_init(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Label: " <> JR.str(p_label), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end


  def jnew(p_label) when (is_binary(p_label) or is_nil(p_label)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label)
    this
  end

  def jinit(this, p_label) when (is_binary(p_label) or is_nil(p_label)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        DefaultMutableTreeNode.jinit(this, p_label)
        ProfileActionScriptItem.jinitfields(this)
        __MODULE__.jm_init(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Label: " <> JR.str(p_label), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setJPopupMenu, [JPopupMenu.jnew()])
        l_jMenuItemEdit = JMenuItem.jnew(ProfileActionScriptItem.jstatic_EDIT())
        l_jMenuItemDelete = JMenuItem.jnew(ProfileActionScriptItem.jstatic_DELETE())
        JR.call(l_jMenuItemEdit, :jm_addActionListener, [this])
        JR.call(l_jMenuItemDelete, :jm_addActionListener, [this])
        JR.call(JR.call(this, :jm_getJPopupMenu, []), :jm_add, [l_jMenuItemEdit])
        JR.call(JR.call(this, :jm_getJPopupMenu, []), :jm_add, [l_jMenuItemDelete])
    end)
  end


  def jm_process(this, p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getJPopupMenu(this) do
    _ = this
    JR.get(this, :jPopupMenu)
  end


  def jm_showDialog(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_actionPerformed(this, p_actionEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.call(p_actionEvent, :jm_getActionCommand, []), :jm_compareTo, [ProfileActionScriptItem.jstatic_EDIT()]) == 0) do
            JR.call(this, :jm_showDialog, [])
        end
    end)
  end


  def jm_setJPopupMenu(this, p_jPopupMenu) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :jPopupMenu, p_jPopupMenu)
    end)
  end
end


