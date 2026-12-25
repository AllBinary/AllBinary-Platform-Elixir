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
# package org.allbinary.input.automation.actions.script.condition

defmodule BasicProfileActionScriptCondition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ProfileActionScriptItem
  def jinterfaces(), do: [ProfileActionScriptConditionInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addProcessorNodes), do: Node
  def jparam_type(:jm_addProcessor), do: ProfileActionScriptProcessorInterface
  def jparam_type(:jm_removeProcessor), do: ProfileActionScriptProcessorInterface
  def jparam_type(:jm_removeCondition), do: ProfileActionScriptNodeInterface
  def jparam_type(:jm_addCondition), do: ProfileActionScriptNodeInterface
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_setProfileActionConditionInterfaceVector), do: BasicArrayList
  def jparam_type(:jm_actionPerformed), do: ActionEvent
  def jparam_type(:jm_setProfileActionProcessorInterfaceVector), do: BasicArrayList
  def jparam_type(:jm_shouldProcess), do: J.Long
  def jparam_type(:jm_process), do: J.Long
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :profileActionProcessorInterfaceVector, nil)
    JR.put(this, :profileActionConditionInterfaceVector, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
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
        ProfileActionScriptItem.jinit(this, p_label, p_node)
        BasicProfileActionScriptCondition.jinitfields(this)
        __MODULE__.jm_init(this)
        l_nodeList = JR.call(p_node, :jm_getChildNodes, [])
        (jloop_n73761 = fn jloop_n73761, l_index ->
          if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
            l_actionItemNode = JR.call(l_nodeList, :jm_item, [l_index])
            if (JR.call(l_actionItemNode, :jm_getNodeType, []) == Node.jstatic_ELEMENT_NODE()) do
                if (JR.call(JR.call(l_actionItemNode, :jm_getNodeName, []), :jm_compareTo, [GenericProfileActionScriptConditionData.jstatic_NAME()]) == 0) do
                    JR.call(this, :jm_addCondition, [ProfileActionScriptConditionFactory.jm_getInstance(l_actionItemNode)])
                else
                    if (JR.call(JR.call(l_actionItemNode, :jm_getNodeName, []), :jm_compareTo, [GenericProfileActionScriptInputData.jstatic_NAME()]) == 0) do
                    JR.call(this, :jm_addProcessor, [ProfileActionScriptInputFactory.jm_getInstance(l_actionItemNode)])
                else
                    if (JR.call(JR.call(l_actionItemNode, :jm_getNodeName, []), :jm_compareTo, [GenericProfileActionScriptOutputData.jstatic_NAME()]) == 0) do
                    JR.call(this, :jm_addProcessor, [ProfileActionScriptOutputFactory.jm_getInstance(l_actionItemNode)])
                end
                end
                end
            end
            jloop_n73761.(jloop_n73761, JR.int32(l_index + 1))
          end
        end
        jloop_n73761.(jloop_n73761, 0))
    end)
  end


  def jm_addProcessorNodes(this, p_node) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_nodeList = JR.call(p_node, :jm_getChildNodes, [])
        (jloop_n74386 = fn jloop_n74386, l_index ->
          if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
            l_processorActionItemNode = JR.call(l_nodeList, :jm_item, [l_index])
            if (JR.call(JR.call(l_processorActionItemNode, :jm_getNodeName, []), :jm_compareTo, [GenericProfileActionScriptInputData.jstatic_NAME()]) == 0) do
                JR.call(this, :jm_addProcessor, [ProfileActionScriptInputFactory.jm_getInstance(l_processorActionItemNode)])
            else
                if (JR.call(JR.call(l_processorActionItemNode, :jm_getNodeName, []), :jm_compareTo, [GenericProfileActionScriptOutputData.jstatic_NAME()]) == 0) do
                JR.call(this, :jm_addProcessor, [ProfileActionScriptOutputFactory.jm_getInstance(l_processorActionItemNode)])
            end
            end
            jloop_n74386.(jloop_n74386, JR.int32(l_index + 1))
          end
        end
        jloop_n74386.(jloop_n74386, 0))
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
        ProfileActionScriptItem.jinit(this, p_label)
        BasicProfileActionScriptCondition.jinitfields(this)
        __MODULE__.jm_init(this)
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setProfileActionProcessorInterfaceVector, [BasicArrayListD.jnew()])
        JR.call(this, :jm_setProfileActionConditionInterfaceVector, [BasicArrayListD.jnew()])
        JR.call(JR.call(this, :jm_getJPopupMenu, []), :jm_add, [__MODULE__.jm_getConditionJPopupMenu(this)])
        JR.call(JR.call(this, :jm_getJPopupMenu, []), :jm_add, [__MODULE__.jm_getInputJPopupMenu(this)])
        JR.call(JR.call(this, :jm_getJPopupMenu, []), :jm_add, [__MODULE__.jm_getOutputJPopupMenu(this)])
    end)
  end


  def jm_getConditionJPopupMenu(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_jMenu = JMenu.jnew(ProfileActionScriptItem.jstatic_NEW_CONDITION())
        l_jMenuItemColorAt = JMenuItem.jnew(ProfileActionScriptItem.jstatic_NEW_COLOR_AT())
        l_jMenuItemAlways = JMenuItem.jnew(ProfileActionScriptItem.jstatic_NEW_ALWAYS())
        l_jMenuItemTimeInterval = JMenuItem.jnew(ProfileActionScriptItem.jstatic_NEW_TIME_INTERVAL())
        JR.call(l_jMenuItemColorAt, :jm_addActionListener, [this])
        JR.call(l_jMenuItemAlways, :jm_addActionListener, [this])
        JR.call(l_jMenuItemTimeInterval, :jm_addActionListener, [this])
        JR.call(l_jMenu, :jm_add, [l_jMenuItemColorAt])
        JR.call(l_jMenu, :jm_add, [l_jMenuItemAlways])
        JR.call(l_jMenu, :jm_add, [l_jMenuItemTimeInterval])
        throw({:jreturn, l_jMenu})
    end)
  end


  def jm_getInputJPopupMenu(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_jMenu = JMenu.jnew(ProfileActionScriptItem.jstatic_NEW_INPUT())
        l_jMenuItemKey = JMenuItem.jnew(ProfileActionScriptItem.jstatic_NEW_KEY_INPUT())
        l_jMenuItemMouse = JMenuItem.jnew(ProfileActionScriptItem.jstatic_NEW_MOUSE_INPUT())
        l_jMenuItemJoystick = JMenuItem.jnew(ProfileActionScriptItem.jstatic_NEW_JOYSTICK_INPUT())
        JR.call(l_jMenuItemKey, :jm_addActionListener, [this])
        JR.call(l_jMenuItemMouse, :jm_addActionListener, [this])
        JR.call(l_jMenuItemJoystick, :jm_addActionListener, [this])
        JR.call(l_jMenu, :jm_add, [l_jMenuItemKey])
        JR.call(l_jMenu, :jm_add, [l_jMenuItemMouse])
        JR.call(l_jMenu, :jm_add, [l_jMenuItemJoystick])
        throw({:jreturn, l_jMenu})
    end)
  end


  def jm_getOutputJPopupMenu(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_jMenu = JMenu.jnew(ProfileActionScriptItem.jstatic_NEW_OUTPUT())
        l_jMenuItemImage = JMenuItem.jnew(ProfileActionScriptItem.jstatic_NEW_IMAGE_OUTPUT())
        JR.call(l_jMenuItemImage, :jm_addActionListener, [this])
        JR.call(l_jMenu, :jm_add, [l_jMenuItemImage])
        throw({:jreturn, l_jMenu})
    end)
  end


  def jm_addProcessor(this, p_profileActionProcessorInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "addInput"])
        JR.call(JR.call(this, :jm_getProfileActionProcessorInterfaceVector, []), :jm_add, [p_profileActionProcessorInterface])
        JR.call(this, :jm_add, [p_profileActionProcessorInterface])
    end)
  end


  def jm_removeProcessor(this, p_profileActionProcessorInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "removeInput"])
        JR.call(JR.call(this, :jm_getProfileActionProcessorInterfaceVector, []), :jm_remove, [p_profileActionProcessorInterface])
        JR.call(this, :jm_remove, [p_profileActionProcessorInterface])
    end)
  end


  def jm_removeCondition(this, p_profileActionScriptNodeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "removeCondition"])
        JR.call(JR.call(this, :jm_getProfileActionConditionInterfaceVector, []), :jm_remove, [p_profileActionScriptNodeInterface])
        JR.call(this, :jm_remove, [p_profileActionScriptNodeInterface])
    end)
  end


  def jm_addCondition(this, p_profileActionScriptNodeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "addCondition"])
        JR.call(JR.call(this, :jm_getProfileActionConditionInterfaceVector, []), :jm_add, [p_profileActionScriptNodeInterface])
        JR.call(this, :jm_add, [p_profileActionScriptNodeInterface])
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(p_document, :jm_createElement, [GenericProfileActionScriptConditionData.jstatic_NAME()])
        l_profileActionConditionInterfaceVector = JR.call(this, :jm_getProfileActionConditionInterfaceVector, [])
        l_size = JR.call(l_profileActionConditionInterfaceVector, :jm_size, [])
        (jloop_n76873 = fn jloop_n76873, l_index ->
          if (l_index < l_size) do
            l_profileActionConditionInterface = JR.call(l_profileActionConditionInterfaceVector, :jm_get, [l_index])
            JR.call(l_node, :jm_appendChild, [JR.call(l_profileActionConditionInterface, :jm_toXmlNode, [p_document])])
            jloop_n76873.(jloop_n76873, JR.int32(l_index + 1))
          end
        end
        jloop_n76873.(jloop_n76873, 0))
        l_profileActionProcessorInterfaceVector = JR.call(this, :jm_getProfileActionProcessorInterfaceVector, [])
        l_size2 = JR.call(l_profileActionProcessorInterfaceVector, :jm_size, [])
        (jloop_n77154 = fn jloop_n77154, l_index ->
          if (l_index < l_size2) do
            l_profileActionProcessorInterface = JR.call(l_profileActionProcessorInterfaceVector, :jm_get, [l_index])
            JR.call(l_node, :jm_appendChild, [JR.call(l_profileActionProcessorInterface, :jm_toXmlNode, [p_document])])
            jloop_n77154.(jloop_n77154, JR.int32(l_index + 1))
          end
        end
        jloop_n77154.(jloop_n77154, 0))
        throw({:jreturn, l_node})
    end)
  end


  def jm_getProfileActionConditionInterfaceVector(this) do
    _ = this
    JR.get(this, :profileActionConditionInterfaceVector)
  end


  def jm_setProfileActionConditionInterfaceVector(this, p_profileActionConditionInterfaceVector) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :profileActionConditionInterfaceVector, p_profileActionConditionInterfaceVector)
    end)
  end


  def jm_actionPerformed(this, p_actionEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.scall(ProfileActionScriptItem, :jm_actionPerformed, [this, p_actionEvent])
            if (JR.call(JR.call(p_actionEvent, :jm_getActionCommand, []), :jm_compareTo, [ProfileActionScriptItem.jstatic_DELETE()]) == 0) do
                if JR.instance_of(JR.call(this, :jm_getParent, []), ProfileActionScriptNodeInterface) do
                    l_profileActionScriptNodeInterface = JR.call(this, :jm_getParent, [])
                    JR.call(l_profileActionScriptNodeInterface, :jm_removeCondition, [this])
                    JR.call(JR.call(JTreeInterfaceFactory.jm_getInstance(), :jm_getJTreeInterface, []), :jm_updateJTree, [])
                end
            else
                if (JR.call(JR.call(p_actionEvent, :jm_getActionCommand, []), :jm_compareTo, [ProfileActionScriptItem.jstatic_NEW_COLOR_AT()]) == 0) do
                JR.call(this, :jm_addCondition, [ColorAtActionScriptCondition.jnew()])
                __MODULE__.jm_updateTree(this)
            else
                if (JR.call(JR.call(p_actionEvent, :jm_getActionCommand, []), :jm_compareTo, [ProfileActionScriptItem.jstatic_NEW_ALWAYS()]) == 0) do
                JR.call(this, :jm_addCondition, [AlwaysActionScriptCondition.jnew()])
                __MODULE__.jm_updateTree(this)
            else
                if (JR.call(JR.call(p_actionEvent, :jm_getActionCommand, []), :jm_compareTo, [ProfileActionScriptItem.jstatic_NEW_TIME_INTERVAL()]) == 0) do
                JR.call(this, :jm_addCondition, [TimeIntervalActionScriptCondition.jnew()])
                __MODULE__.jm_updateTree(this)
            else
                if (JR.call(JR.call(p_actionEvent, :jm_getActionCommand, []), :jm_compareTo, [ProfileActionScriptItem.jstatic_NEW_KEY_INPUT()]) == 0) do
                JR.call(this, :jm_addProcessor, [KeyboardActionScriptInput.jnew()])
                __MODULE__.jm_updateTree(this)
            else
                if (JR.call(JR.call(p_actionEvent, :jm_getActionCommand, []), :jm_compareTo, [ProfileActionScriptItem.jstatic_NEW_MOUSE_INPUT()]) == 0) do
                JR.call(this, :jm_addProcessor, [MouseActionScriptInput.jnew()])
                __MODULE__.jm_updateTree(this)
            else
                if (JR.call(JR.call(p_actionEvent, :jm_getActionCommand, []), :jm_compareTo, [ProfileActionScriptItem.jstatic_NEW_IMAGE_OUTPUT()]) == 0) do
                JR.call(this, :jm_addProcessor, [ImageActionScriptOutput.jnew()])
                __MODULE__.jm_updateTree(this)
            end
            end
            end
            end
            end
            end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, ["Error", this, "actionPerformed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getProfileActionProcessorInterfaceVector(this) do
    _ = this
    JR.get(this, :profileActionProcessorInterfaceVector)
  end


  def jm_setProfileActionProcessorInterfaceVector(this, p_profileActionProcessorInterfaceVector) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :profileActionProcessorInterfaceVector, p_profileActionProcessorInterfaceVector)
    end)
  end


  def jm_updateTree(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JTreeInterfaceFactory.jm_getInstance(), :jm_getJTreeInterface, []), :jm_updateJTree, [])
        l_treePath = TreePath.jnew(this)
        JR.call(JR.call(JR.call(JTreeInterfaceFactory.jm_getInstance(), :jm_getJTreeInterface, []), :jm_getActionScriptJTree, []), :jm_expandPath, [l_treePath])
    end)
  end


  def jm_shouldProcess(this, p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_profileActionConditionInterfaceVector = JR.call(this, :jm_getProfileActionConditionInterfaceVector, [])
        l_size = JR.call(l_profileActionConditionInterfaceVector, :jm_size, [])
        (jloop_n78864 = fn jloop_n78864, l_index ->
          if (l_index < l_size) do
            l_profileActionScriptConditionInterface = JR.call(l_profileActionConditionInterfaceVector, :jm_get, [l_index])
            if !JR.call(l_profileActionScriptConditionInterface, :jm_shouldProcess, [p_frame]) do
                throw({:jreturn, false})
            end
            jloop_n78864.(jloop_n78864, JR.int32(l_index + 1))
          end
        end
        jloop_n78864.(jloop_n78864, 0))
        throw({:jreturn, true})
    end)
  end


  def jm_process(this, p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Start - Processing "]), :jm_appendint, [JR.call(JR.call(this, :jm_getProfileActionProcessorInterfaceVector, []), :jm_size, [])]), :jm_append, [" inputs"]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        l_profileActionProcessorInterfaceVector = JR.call(this, :jm_getProfileActionProcessorInterfaceVector, [])
        l_size = JR.call(l_profileActionProcessorInterfaceVector, :jm_size, [])
        (jloop_n79339 = fn jloop_n79339, l_index ->
          if (l_index < l_size) do
            l_profileActionScriptProcessorInterface = JR.call(l_profileActionProcessorInterfaceVector, :jm_get, [l_index])
            JR.call(l_profileActionScriptProcessorInterface, :jm_process, [p_frame])
            jloop_n79339.(jloop_n79339, JR.int32(l_index + 1))
          end
        end
        jloop_n79339.(jloop_n79339, 0))
    end)
  end
end


