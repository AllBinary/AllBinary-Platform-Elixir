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
# package org.allbinary.input.automation.actions.script.condition.processors.input

defmodule MouseActionScriptInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicProfileActionScriptInput
  def jinterfaces(), do: [MouseActionScriptInputInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setPoint), do: J.Point
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_process), do: J.Long
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "Mouse"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :point, nil)
    JR.put(this, :buttons, 0)
    JR.put(this, :mouseActionScriptInputJPanel, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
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
        BasicProfileActionScriptInput.jinit(this, MouseActionScriptInput.jstatic_NAME(), p_node)
        MouseActionScriptInput.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.rput(this, :point, J.Point.jnew())
        l_actionNode = DomSearchHelper.jm_getNode(MouseActionScriptInputData.jstatic_NAME(), JR.call(p_node, :jm_getChildNodes, []))
        if (l_actionNode != nil) do
            l_nodeList = JR.call(l_actionNode, :jm_getChildNodes, [])
            (jloop_n72549 = fn jloop_n72549, l_index ->
              if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
                l_childNode = JR.call(l_nodeList, :jm_item, [l_index])
                if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [MouseActionScriptInputData.jstatic_BUTTONS()]) == 0) do
                    l_buttons = DomNodeHelper.jm_getTextNodeValue(l_childNode)
                    JR.call(this, :jm_setButtonClicks, [JR.call(l_buttons, :jm_intValue, [])])
                else
                    if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [MouseActionScriptInputData.jstatic_MOVE()]) == 0) do
                    l_mouseXNode = DomSearchHelper.jm_getNode(MouseActionScriptInputData.jstatic_MOVE_X(), JR.call(l_childNode, :jm_getChildNodes, []))
                    l_mouseXString = DomNodeHelper.jm_getTextNodeValue(l_mouseXNode)
                    l_mouseXInteger = l_mouseXString
                    l_mouseYNode = DomSearchHelper.jm_getNode(MouseActionScriptInputData.jstatic_MOVE_Y(), JR.call(l_childNode, :jm_getChildNodes, []))
                    l_mouseYString = DomNodeHelper.jm_getTextNodeValue(l_mouseYNode)
                    l_mouseYInteger = l_mouseYString
                    l_newPoint = J.Point.jnew(JR.call(l_mouseXInteger, :jm_intValue, []), JR.call(l_mouseYInteger, :jm_intValue, []))
                    JR.call(this, :jm_setPoint, [l_newPoint])
                else
                    throw({:jexception, JR.exception("Exception", "Action Script Input Unknown Node")})
                end
                end
                jloop_n72549.(jloop_n72549, JR.int32(l_index + 1))
              end
            end
            jloop_n72549.(jloop_n72549, 0))
        else
            throw({:jexception, JR.exception("Exception", "Action Script Input Node Null")})
        end
        JR.call(this, :jm_setAllowsChildren, [false])
        JR.rput(this, :mouseActionScriptInputJPanel, MouseActionScriptInputJPanel.jnew(this))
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
        BasicProfileActionScriptInput.jinit(this, MouseActionScriptInput.jstatic_NAME())
        MouseActionScriptInput.jinitfields(this)
        JR.rput(this, :point, J.Point.jnew())
        JR.call(this, :jm_setAllowsChildren, [false])
        JR.rput(this, :mouseActionScriptInputJPanel, MouseActionScriptInputJPanel.jnew(this))
    end)
  end


  def jm_setPoint(this, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :point, p_point)
    end)
  end


  def jm_getPoint(this) do
    _ = this
    JR.get(this, :point)
  end


  def jm_getButtonClicks(this) do
    _ = this
    JR.get(this, :buttons)
  end


  def jm_setButtonClicks(this, p_buttons) when is_integer(p_buttons) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :buttons, p_buttons)
    end)
  end

  def jm_setButtonClicks(this, a1), do: JR.scall(BasicProfileActionScriptInput, :jm_setButtonClicks, [this, a1])


  def jm_showDialog(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :mouseActionScriptInputJPanel), :jm_getMouseActionJDialog, []), :jm_setVisible, [true])
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [MouseActionScriptInputData.jstatic_BUTTONS(), JR.str(JR.call(this, :jm_getButtonClicks, []))])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["HashMap: " <> JR.str(JR.call(l_hashMap, :jm_toString, [])), this, "toHashMap()"])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.scall(BasicProfileActionScriptInput, :jm_toXmlNode, [this, p_document])
        l_mouseNode = ModDomHelper.jm_createNodeWithValueNodes(p_document, MouseActionScriptInputData.jstatic_NAME(), JR.call(this, :jm_toHashMap, []))
        JR.call(l_node, :jm_appendChild, [l_mouseNode])
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [MouseActionScriptInputData.jstatic_MOVE_X(), JR.str(JR.get(JR.call(this, :jm_getPoint, []), :x))])
        JR.call(l_hashMap, :jm_put, [MouseActionScriptInputData.jstatic_MOVE_Y(), JR.str(JR.get(JR.call(this, :jm_getPoint, []), :y))])
        JR.call(l_mouseNode, :jm_appendChild, [ModDomHelper.jm_createNodeWithValueNodes(p_document, MouseActionScriptInputData.jstatic_MOVE(), l_hashMap)])
        throw({:jreturn, l_node})
    end)
  end


  def jm_process(this, p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        MouseInputAutomationProcessor.jm_process(this)
    end)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_buttonStringBuffer = StringMaker.jnew()
        JR.call(l_buttonStringBuffer, :jm_append, ["1: "])
        l_booleanFactory = BooleanFactory.jm_getInstance()
        if ((JR.bit_and(JR.call(this, :jm_getButtonClicks, []), InputEvent.jstatic_BUTTON1_MASK())) != 0) do
            JR.call(l_buttonStringBuffer, :jm_append, [JR.get(l_booleanFactory, :TRUE_STRING)])
        else
            JR.call(l_buttonStringBuffer, :jm_append, [JR.get(l_booleanFactory, :FALSE_STRING)])
        end
        JR.call(l_buttonStringBuffer, :jm_append, [" 2: "])
        if ((JR.bit_and(JR.call(this, :jm_getButtonClicks, []), InputEvent.jstatic_BUTTON2_MASK())) != 0) do
            JR.call(l_buttonStringBuffer, :jm_append, [JR.get(l_booleanFactory, :TRUE_STRING)])
        else
            JR.call(l_buttonStringBuffer, :jm_append, [JR.get(l_booleanFactory, :FALSE_STRING)])
        end
        JR.call(l_buttonStringBuffer, :jm_append, [" 3: "])
        if ((JR.bit_and(JR.call(this, :jm_getButtonClicks, []), InputEvent.jstatic_BUTTON3_MASK())) != 0) do
            JR.call(l_buttonStringBuffer, :jm_append, [JR.get(l_booleanFactory, :TRUE_STRING)])
        else
            JR.call(l_buttonStringBuffer, :jm_append, [JR.get(l_booleanFactory, :FALSE_STRING)])
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Input Type: " <> JR.str(JR.call(JR.call(this, :jm_getInputRobotInterface, []), :jm_getName, [])) <> " Point: " <> JR.str(JR.call(this, :jm_getPoint, [])) <> " Buttons Clicked: " <> JR.str(JR.call(l_buttonStringBuffer, :jm_toString, [])), this, "log"])
    end)
  end
end


