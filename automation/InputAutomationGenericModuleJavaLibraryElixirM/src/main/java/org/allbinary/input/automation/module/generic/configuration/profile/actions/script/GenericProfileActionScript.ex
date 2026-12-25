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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

defmodule GenericProfileActionScript do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: DefaultMutableTreeNode
  def jinterfaces(), do: [ProfileActionScriptNodeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addCondition), do: ProfileActionScriptNodeInterface
  def jparam_type(:jm_removeCondition), do: ProfileActionScriptNodeInterface
  def jparam_type(:jm_setProfileActionConditionInterfaceVector), do: BasicArrayList
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "Root"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :genericProfileActionJPanel, nil)
    JR.put(this, :profileActionConditionInterfaceVector, nil)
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


  def jnew(p_genericProfileActionJPanel, p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_genericProfileActionJPanel, p_node)
    this
  end

  def jinit(this, p_genericProfileActionJPanel, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        DefaultMutableTreeNode.jinit(this, GenericProfileActionScript.jstatic_NAME())
        GenericProfileActionScript.jinitfields(this)
        JR.rput(this, :genericProfileActionJPanel, p_genericProfileActionJPanel)
        JR.call(this, :jm_setProfileActionConditionInterfaceVector, [BasicArrayListD.jnew()])
        l_actionScriptNode = DomSearchHelper.jm_getNode(GenericProfileActionData.jstatic_SCRIPT(), JR.call(p_node, :jm_getChildNodes, []))
        if (l_actionScriptNode != nil) do
            l_nodeList = JR.call(l_actionScriptNode, :jm_getChildNodes, [])
            (jloop_n71789 = fn jloop_n71789, l_index ->
              if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
                l_actionConditionNode = JR.call(l_nodeList, :jm_item, [l_index])
                if (JR.call(l_actionConditionNode, :jm_getNodeType, []) == Node.jstatic_ELEMENT_NODE()) do
                    JR.call(this, :jm_addCondition, [ProfileActionScriptConditionFactory.jm_getInstance(l_actionConditionNode)])
                end
                jloop_n71789.(jloop_n71789, JR.int32(l_index + 1))
              end
            end
            jloop_n71789.(jloop_n71789, 0))
        else
            throw({:jexception, JR.exception("Exception", "Profile Action Script Node Null")})
        end
    end)
  end


  def jnew(p_genericProfileActionJPanel) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_genericProfileActionJPanel)
    this
  end

  def jinit(this, p_genericProfileActionJPanel) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      DefaultMutableTreeNode.jinit(this)
      jinitfields(this)
        JR.rput(this, :genericProfileActionJPanel, p_genericProfileActionJPanel)
        JR.call(this, :jm_setProfileActionConditionInterfaceVector, [BasicArrayListD.jnew()])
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


  def jm_removeCondition(this, p_profileActionScriptNodeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "removeCondition"])
        JR.call(JR.call(this, :jm_getProfileActionConditionInterfaceVector, []), :jm_remove, [p_profileActionScriptNodeInterface])
        JR.call(this, :jm_remove, [p_profileActionScriptNodeInterface])
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["HashMap: " <> JR.str(JR.call(l_hashMap, :jm_toString, [])), this, "toHashMap()"])
        throw({:jreturn, l_hashMap})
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


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.call(p_document, :jm_createElement, [GenericProfileActionData.jstatic_SCRIPT()])
        l_vector = JR.call(this, :jm_getProfileActionConditionInterfaceVector, [])
        l_size = JR.call(l_vector, :jm_size, [])
        (jloop_n72938 = fn jloop_n72938, l_index ->
          if (l_index < l_size) do
            l_profileActionConditionInterface = JR.call(l_vector, :jm_get, [l_index])
            JR.call(l_node, :jm_appendChild, [JR.call(l_profileActionConditionInterface, :jm_toXmlNode, [p_document])])
            jloop_n72938.(jloop_n72938, JR.int32(l_index + 1))
          end
        end
        jloop_n72938.(jloop_n72938, 0))
        throw({:jreturn, l_node})
    end)
  end
end


