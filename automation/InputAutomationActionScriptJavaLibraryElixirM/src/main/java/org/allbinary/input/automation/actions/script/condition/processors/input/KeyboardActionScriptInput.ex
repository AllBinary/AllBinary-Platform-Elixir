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

defmodule KeyboardActionScriptInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicProfileActionScriptInput
  def jinterfaces(), do: [KeyboardActionScriptInputInterface]
  def jstatic_method?(:jm_getText, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setText), do: String
  def jparam_type(:jm_integerArrayValue), do: String
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_process), do: J.Long
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "Keyboard"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :keyArray, nil)
    JR.put(this, :keyboardActionScriptInputJPanel, nil)
    JR.put(this, :press, false)
    JR.put(this, :release, false)
    JR.put(this, :delayBetweenKeys, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :keyArray, JR.afrom([KeySingletonFactory.jm_getInstance(48)]))
        
        
        
        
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
        BasicProfileActionScriptInput.jinit(this, KeyboardActionScriptInput.jstatic_NAME(), p_node)
        KeyboardActionScriptInput.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        l_actionNode = DomSearchHelper.jm_getNode(KeyboardActionScriptInputData.jstatic_NAME(), JR.call(p_node, :jm_getChildNodes, []))
        if (l_actionNode != nil) do
            l_nodeList = JR.call(l_actionNode, :jm_getChildNodes, [])
            l_vector = BasicArrayListD.jnew()
            (jloop_n76839 = fn jloop_n76839, l_index ->
              if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
                l_childNode = JR.call(l_nodeList, :jm_item, [l_index])
                if JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_startsWith, [KeyboardActionScriptInputData.jstatic_KEY()]) do
                    l_keyString = DomNodeHelper.jm_getTextNodeValue(l_childNode)
                    JR.call(l_vector, :jm_add, [l_keyString])
                else
                    if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [KeyboardActionScriptInputData.jstatic_DELAY_BETWEEN_KEYS()]) == 0) do
                    l_time = DomNodeHelper.jm_getTextNodeValue(l_childNode)
                    JR.call(this, :jm_setDelayBetweenKeys, [JR.call(l_time, :jm_intValue, [])])
                else
                    if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [KeyboardActionScriptInputData.jstatic_PRESS()]) == 0) do
                    JR.lset(f, :value, DomNodeHelper.jm_getTextNodeValue(l_childNode))
                    JR.call(this, :jm_setPress, [JR.box_boolean(JR.lget(f, :value))])
                else
                    if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [KeyboardActionScriptInputData.jstatic_RELEASE()]) == 0) do
                    JR.lset(f, :value, DomNodeHelper.jm_getTextNodeValue(l_childNode))
                    JR.call(this, :jm_setRelease, [JR.box_boolean(JR.lget(f, :value))])
                else
                    throw({:jexception, JR.exception("Exception", "Action Script Input Unknown Node")})
                end
                end
                end
                end
                jloop_n76839.(jloop_n76839, JR.int32(l_index + 1))
              end
            end
            jloop_n76839.(jloop_n76839, 0))
            JR.call(this, :jm_setKeyArray, [JR.call(l_vector, :jm_toArrayType, [JR.anew(JR.call(l_vector, :jm_size, []), nil)])])
        else
            throw({:jexception, JR.exception("Exception", "Action Script Input Node Null")})
        end
        JR.call(this, :jm_setAllowsChildren, [false])
        if (!JR.call(this, :jm_isPress, []) && !JR.call(this, :jm_isRelease, [])) do
            JR.call(this, :jm_setNormal, [])
        end
        JR.rput(this, :keyboardActionScriptInputJPanel, KeyboardActionScriptInputJPanel.jnew(this))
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
        BasicProfileActionScriptInput.jinit(this, KeyboardActionScriptInput.jstatic_NAME())
        KeyboardActionScriptInput.jinitfields(this)
        if (!JR.call(this, :jm_isPress, []) && !JR.call(this, :jm_isRelease, [])) do
            JR.call(this, :jm_setNormal, [])
        end
        JR.call(this, :jm_setAllowsChildren, [false])
        JR.call(this, :jm_setTime, [120])
        JR.rput(this, :keyboardActionScriptInputJPanel, KeyboardActionScriptInputJPanel.jnew(this))
    end)
  end


  def jm_getDelayBetweenKeys(this) do
    _ = this
    JR.get(this, :delayBetweenKeys)
  end


  def jm_setDelayBetweenKeys(this, p_delayBetweenKeys) when is_integer(p_delayBetweenKeys) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :delayBetweenKeys, p_delayBetweenKeys)
    end)
  end

  def jm_setDelayBetweenKeys(this, a1), do: JR.scall(BasicProfileActionScriptInput, :jm_setDelayBetweenKeys, [this, a1])


  def jm_isPress(this) do
    _ = this
    JR.get(this, :press)
  end


  def jm_setPress(this, p_press) when is_boolean(p_press) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :press, p_press)
    end)
  end

  def jm_setPress(this, a1), do: JR.scall(BasicProfileActionScriptInput, :jm_setPress, [this, a1])


  def jm_isRelease(this) do
    _ = this
    JR.get(this, :release)
  end


  def jm_setRelease(this, p_release) when is_boolean(p_release) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :release, p_release)
    end)
  end

  def jm_setRelease(this, a1), do: JR.scall(BasicProfileActionScriptInput, :jm_setRelease, [this, a1])


  def jm_isNormal(this) do
    _ = this
    (JR.call(this, :jm_isRelease, []) && JR.call(this, :jm_isPress, []))
  end


  def jm_setNormal(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setPress, [true])
        JR.call(this, :jm_setRelease, [true])
    end)
  end


  def jm_getKeyArray(this) do
    _ = this
    JR.get(this, :keyArray)
  end


  def jm_setKeyArray(this, p_keyArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_keyArray != nil) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :START)) <> JR.str(JR.alength(p_keyArray)), this, "setKeyArray"])
        end
        JR.rput(this, :keyArray, p_keyArray)
    end)
  end


  def jm_showDialog(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :keyboardActionScriptInputJPanel), :jm_getKeyActionJDialog, []), :jm_setVisible, [true])
    end)
  end


  def jm_getText(this) do
    _ = this
    JR.call(this, :jm_getText, [JR.call(this, :jm_getKeyArray, [])])
  end

  def jm_getText(p_integerArray) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :index, 0)
        l_stringBuffer = StringMaker.jnew()
        JR.jwhile(fn -> (JR.lget(f, :index) < JR.alength(p_integerArray)) end, fn ->
            l_nextInteger = JR.aget(p_integerArray, JR.lget(f, :index))
            if KeyUtil.jm_isNormallyDisplayed(l_nextInteger) do
                JR.call(l_stringBuffer, :jm_append, [J.KeyEvent.jm_getKeyText(l_nextInteger)])
            else
                JR.call(l_stringBuffer, :jm_append, ["&\#" <> JR.str(l_nextInteger) <> ";"])
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_setText(this, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :START)) <> JR.str(p_text), this, "setText"])
        l_integerArray = __MODULE__.jm_integerArrayValue(this, p_text)
        JR.call(this, :jm_setKeyArray, [l_integerArray])
    end)
  end

  def jm_setText(this, a1), do: JR.scall(BasicProfileActionScriptInput, :jm_setText, [this, a1])



  def jm_integerArrayValue(this, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :START)) <> JR.str(p_text), this, "integerArrayValue"])
        l_vector = BasicArrayListD.jnew()
        JR.lset(f, :index, 0)
        JR.jwhile(fn -> (JR.lget(f, :index) < JR.string_length(p_text)) end, fn ->
            l_aChar = JR.char_at(p_text, JR.lget(f, :index))
            if (l_aChar == ?&) do
                if (JR.char_at(p_text, JR.int32(JR.lget(f, :index) + 1)) == ?#) do
                    l_endIndex = JR.index_of(p_text, ?;)
                    if (l_endIndex != -1) do
                        l_nextCharString = JR.substring(p_text, JR.int32(JR.lget(f, :index) + 2), l_endIndex)
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(CommonLabels.jm_getInstance(), :NEXT)) <> " Char String: " <> JR.str(l_nextCharString), this, "integerArrayValue"])
                        JR.call(l_vector, :jm_add, [JR.box_integer(JR.substring(l_nextCharString, JR.lget(f, :index), JR.string_length(l_nextCharString)), 32)])
                        JR.lset(f, :index, JR.int32(JR.int32(JR.lget(f, :index) + JR.string_length(l_nextCharString)) + 3))
                        throw(:jcontinue)
                    end
                end
            end
            JR.call(l_vector, :jm_add, [JR.call(KeySingletonFactory.jm_getHashtable(), :jm_get, [JR.char_str(l_aChar)])])
            JR.lpostinc(f, :index, 1, :int32)
        end)
        l_integerArray = JR.call(l_vector, :jm_toArrayType, [JR.anew(JR.call(l_vector, :jm_size, []), nil)])
        throw({:jreturn, l_integerArray})
    end)
  end

  def jm_integerArrayValue(this, a1), do: JR.scall(BasicProfileActionScriptInput, :jm_integerArrayValue, [this, a1])


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        (jloop_n80525 = fn jloop_n80525, l_index ->
          if (l_index < JR.alength(JR.call(this, :jm_getKeyArray, []))) do
            JR.call(l_hashMap, :jm_put, [JR.str(KeyboardActionScriptInputData.jstatic_KEY()) <> JR.str(l_index), JR.str(JR.aget(JR.call(this, :jm_getKeyArray, []), l_index))])
            jloop_n80525.(jloop_n80525, JR.int32(l_index + 1))
          end
        end
        jloop_n80525.(jloop_n80525, 0))
        JR.call(l_hashMap, :jm_put, [KeyboardActionScriptInputData.jstatic_DELAY_BETWEEN_KEYS(), JR.str(JR.call(this, :jm_getDelayBetweenKeys, []))])
        JR.call(l_hashMap, :jm_put, [KeyboardActionScriptInputData.jstatic_PRESS(), JR.str(JR.call(this, :jm_isPress, []))])
        JR.call(l_hashMap, :jm_put, [KeyboardActionScriptInputData.jstatic_RELEASE(), JR.str(JR.call(this, :jm_isRelease, []))])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["HashMap: " <> JR.str(JR.call(l_hashMap, :jm_toString, [])), this, "toHashMap()"])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.scall(BasicProfileActionScriptInput, :jm_toXmlNode, [this, p_document])
        JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNodeWithValueNodes(p_document, KeyboardActionScriptInputData.jstatic_NAME(), JR.call(this, :jm_toHashMap, []))])
        throw({:jreturn, l_node})
    end)
  end


  def jm_process(this, p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        KeyboardInputAutomationProcessor.jm_process(this)
    end)
  end


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(this, :jm_toString, []), this, "log"])
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.scall(BasicProfileActionScriptInput, :jm_toString, [this])])
        JR.call(l_stringBuffer, :jm_append, [" Text: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getText, [])])
        JR.call(l_stringBuffer, :jm_append, [" isPress: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isPress, [])])
        JR.call(l_stringBuffer, :jm_append, [" isRelease: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isRelease, [])])
        JR.call(l_stringBuffer, :jm_append, [" Between Key Delay: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getDelayBetweenKeys, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


