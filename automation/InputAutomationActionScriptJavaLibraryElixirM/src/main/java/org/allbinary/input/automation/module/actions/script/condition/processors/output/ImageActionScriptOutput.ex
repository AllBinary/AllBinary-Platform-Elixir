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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

defmodule ImageActionScriptOutput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicProfileActionScriptOutput
  def jinterfaces(), do: [ImageActionScriptOutputInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_process), do: J.Long
  def jparam_type(:jm_setImageTypes), do: ImageTypes
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "Captures"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :saved, false)
    JR.put(this, :display, false)
    JR.put(this, :imageTypes, nil)
    JR.put(this, :actionScriptOutputJPanel, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :saved, false)
        JR.put(this, :display, false)
        
        
    nil
  end


  def jnew(p_node) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_node)
    this
  end

  def jinit(this, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicProfileActionScriptOutput.jinit(this, ImageActionScriptOutput.jstatic_NAME(), p_node)
        ImageActionScriptOutput.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        l_actionNode = DomSearchHelper.jm_getNode(ImageActionScriptOutputData.jstatic_NAME(), JR.call(p_node, :jm_getChildNodes, []))
        if (l_actionNode != nil) do
            l_nodeList = JR.call(l_actionNode, :jm_getChildNodes, [])
            (jloop_n72160 = fn jloop_n72160, l_index ->
              if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
                l_childNode = JR.call(l_nodeList, :jm_item, [l_index])
                if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [ImageActionScriptOutputData.jstatic_SAVE()]) == 0) do
                    JR.lset(f, :booleanString, DomNodeHelper.jm_getTextNodeValue(l_childNode))
                    JR.call(this, :jm_setSaved, [JR.call(JR.lget(f, :booleanString), :jm_booleanValue, [])])
                else
                    if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [ImageActionScriptOutputData.jstatic_DISPLAY()]) == 0) do
                    JR.lset(f, :booleanString, DomNodeHelper.jm_getTextNodeValue(l_childNode))
                    JR.call(this, :jm_setSaved, [JR.call(JR.lget(f, :booleanString), :jm_booleanValue, [])])
                else
                    if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [ImageActionScriptOutputData.jstatic_TYPES()]) == 0) do
                    JR.call(this, :jm_setImageTypes, [ImageTypes.jnew(l_childNode)])
                else
                    throw({:jexception, JR.exception("Exception", "Action Script Output Unknown Node")})
                end
                end
                end
                jloop_n72160.(jloop_n72160, JR.int32(l_index + 1))
              end
            end
            jloop_n72160.(jloop_n72160, 0))
        else
            throw({:jexception, JR.exception("Exception", "Action Script Output Node Null")})
        end
        JR.call(this, :jm_setAllowsChildren, [false])
        JR.rput(this, :actionScriptOutputJPanel, ImageActionScriptOutputJPanel.jnew(this))
    end)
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
        BasicProfileActionScriptOutput.jinit(this, ImageActionScriptOutput.jstatic_NAME())
        ImageActionScriptOutput.jinitfields(this)
        JR.call(this, :jm_setImageTypes, [ImageTypes.jnew()])
        JR.call(this, :jm_setAllowsChildren, [false])
        JR.rput(this, :actionScriptOutputJPanel, ImageActionScriptOutputJPanel.jnew(this))
    end)
  end


  def jm_getActionScriptOutputJPanel(this) do
    _ = this
    JR.get(this, :actionScriptOutputJPanel)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [ImageActionScriptOutputData.jstatic_DISPLAY(), JR.str(JR.call(this, :jm_isDisplay, []))])
        JR.call(l_hashMap, :jm_put, [ImageActionScriptOutputData.jstatic_SAVE(), JR.str(JR.call(this, :jm_isSaved, []))])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["HashMap: " <> JR.str(JR.call(l_hashMap, :jm_toString, [])), this, "toHashMap()"])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.scall(BasicProfileActionScriptOutput, :jm_toXmlNode, [this, p_document])
        l_newNode = ModDomHelper.jm_createNodeWithValueNodes(p_document, ImageActionScriptOutputData.jstatic_NAME(), JR.call(this, :jm_toHashMap, []))
        JR.call(l_newNode, :jm_appendChild, [JR.call(JR.call(this, :jm_getImageTypes, []), :jm_toXmlNode, [p_document])])
        JR.call(l_node, :jm_appendChild, [l_newNode])
        throw({:jreturn, l_node})
    end)
  end


  def jm_process(this, p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        ImageActionScriptOutputProcessor.jm_process(this, p_frame)
    end)
  end


  def jm_showDialog(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :actionScriptOutputJPanel), :jm_getCapturedImageActionJDialog, []), :jm_setVisible, [true])
    end)
  end


  def jm_isSaved(this) do
    _ = this
    JR.get(this, :saved)
  end


  def jm_setSaved(this, p_saved) when is_boolean(p_saved) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :saved, p_saved)
    end)
  end

  def jm_setSaved(this, a1), do: JR.scall(BasicProfileActionScriptOutput, :jm_setSaved, [this, a1])


  def jm_isDisplay(this) do
    _ = this
    JR.get(this, :display)
  end


  def jm_setDisplay(this, p_display) when is_boolean(p_display) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :display, p_display)
    end)
  end

  def jm_setDisplay(this, a1), do: JR.scall(BasicProfileActionScriptOutput, :jm_setDisplay, [this, a1])


  def jm_future_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [" Is Save: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isSaved, [])])
        JR.call(l_stringBuffer, :jm_append, [" Is Display: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isDisplay, [])])
        JR.call(l_stringBuffer, :jm_append, [" "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(this, :jm_getImageTypes, []), :jm_toString, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(this, :jm_future_toString, []), this, "log"])
    end)
  end


  def jm_getImageTypes(this) do
    _ = this
    JR.get(this, :imageTypes)
  end


  def jm_setImageTypes(this, p_imageTypes) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :imageTypes, p_imageTypes)
    end)
  end
end


