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

defmodule ColorAtActionScriptCondition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicProfileActionScriptCondition
  def jinterfaces(), do: [ColorAtActionScriptConditionInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setPoint), do: J.Point
  def jparam_type(:jm_toXmlNode), do: Document
  def jparam_type(:jm_setColorRangeInterface), do: ColorRangeInterface
  def jparam_type(_), do: nil

def jstatic_NAME(), do: "If Color At"
  def jstatic_set_NAME(value), do: JR.static_put(__MODULE__, :NAME, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :colorAtActionScriptConditionJPanel, nil)
    JR.put(this, :point, nil)
    JR.put(this, :colorRangeInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        JR.rput(this, :colorRangeInterface, ColorRange.jnew())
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
        BasicProfileActionScriptCondition.jinit(this, ColorAtActionScriptCondition.jstatic_NAME(), p_node)
        ColorAtActionScriptCondition.jinitfields(this)
        JR.rput(this, :point, J.Point.jnew(0, 0))
        l_actionNode = DomSearchHelper.jm_getNode(ColorAtActionScriptConditionData.jstatic_NAME(), JR.call(p_node, :jm_getChildNodes, []))
        if (l_actionNode != nil) do
            l_nodeList = JR.call(l_actionNode, :jm_getChildNodes, [])
            (jloop_n73764 = fn jloop_n73764, l_index ->
              if (l_index < JR.call(l_nodeList, :jm_getLength, [])) do
                l_childNode = JR.call(l_nodeList, :jm_item, [l_index])
                if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [ColorAtActionScriptConditionData.jstatic_LOCATION_X()]) == 0) do
                    l_locationX = DomNodeHelper.jm_getTextNodeValue(l_childNode)
                    JR.put(JR.get(this, :point), :x, l_locationX)
                else
                    if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [ColorAtActionScriptConditionData.jstatic_LOCATION_Y()]) == 0) do
                    l_locationY = DomNodeHelper.jm_getTextNodeValue(l_childNode)
                    JR.put(JR.get(this, :point), :y, l_locationY)
                else
                    if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [ColorAtActionScriptConditionData.jstatic_MIN_RED()]) == 0) do
                    JR.lset(f, :string, DomNodeHelper.jm_getTextNodeValue(l_childNode))
                    JR.call(JR.call(this, :jm_getColorRangeInterface, []), :jm_setMinRed, [JR.lget(f, :string)])
                else
                    if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [ColorAtActionScriptConditionData.jstatic_MAX_RED()]) == 0) do
                    JR.lset(f, :string, DomNodeHelper.jm_getTextNodeValue(l_childNode))
                    JR.call(JR.call(this, :jm_getColorRangeInterface, []), :jm_setMaxRed, [JR.lget(f, :string)])
                else
                    if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [ColorAtActionScriptConditionData.jstatic_MIN_GREEN()]) == 0) do
                    JR.lset(f, :string, DomNodeHelper.jm_getTextNodeValue(l_childNode))
                    JR.call(JR.call(this, :jm_getColorRangeInterface, []), :jm_setMinGreen, [JR.lget(f, :string)])
                else
                    if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [ColorAtActionScriptConditionData.jstatic_MAX_GREEN()]) == 0) do
                    JR.lset(f, :string, DomNodeHelper.jm_getTextNodeValue(l_childNode))
                    JR.call(JR.call(this, :jm_getColorRangeInterface, []), :jm_setMaxGreen, [JR.lget(f, :string)])
                else
                    if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [ColorAtActionScriptConditionData.jstatic_MIN_BLUE()]) == 0) do
                    JR.lset(f, :string, DomNodeHelper.jm_getTextNodeValue(l_childNode))
                    JR.call(JR.call(this, :jm_getColorRangeInterface, []), :jm_setMinBlue, [JR.lget(f, :string)])
                else
                    if (JR.call(JR.call(l_childNode, :jm_getNodeName, []), :jm_compareTo, [ColorAtActionScriptConditionData.jstatic_MAX_BLUE()]) == 0) do
                    JR.lset(f, :string, DomNodeHelper.jm_getTextNodeValue(l_childNode))
                    JR.call(JR.call(this, :jm_getColorRangeInterface, []), :jm_setMaxBlue, [JR.lget(f, :string)])
                end
                end
                end
                end
                end
                end
                end
                end
                jloop_n73764.(jloop_n73764, JR.int32(l_index + 1))
              end
            end
            jloop_n73764.(jloop_n73764, 0))
        else
            throw({:jexception, JR.exception("Exception", "Color At Action Script Condition Node Null")})
        end
        __MODULE__.jm_init(this)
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
        BasicProfileActionScriptCondition.jinit(this, ColorAtActionScriptCondition.jstatic_NAME())
        ColorAtActionScriptCondition.jinitfields(this)
        JR.rput(this, :point, J.Point.jnew(0, 0))
        __MODULE__.jm_init(this)
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :colorAtActionScriptConditionJPanel, ColorAtActionScriptConditionJPanel.jnew(this))
    end)
  end


  def jm_getPoint(this) do
    _ = this
    JR.get(this, :point)
  end


  def jm_setPoint(this, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :point, p_point)
    end)
  end


  def jm_showDialog(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :colorAtActionScriptConditionJPanel), :jm_getColorAtActionJDialog, []), :jm_setVisible, [true])
    end)
  end


  def jm_toHashMap(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashMap = JR.call(StdUtil.jm_getInstance(), :jm_createHashMap, [])
        JR.call(l_hashMap, :jm_put, [ColorAtActionScriptConditionData.jstatic_LOCATION_X(), JR.str(JR.get(JR.call(this, :jm_getPoint, []), :x))])
        JR.call(l_hashMap, :jm_put, [ColorAtActionScriptConditionData.jstatic_LOCATION_Y(), JR.str(JR.get(JR.call(this, :jm_getPoint, []), :y))])
        JR.call(l_hashMap, :jm_put, [ColorAtActionScriptConditionData.jstatic_MIN_RED(), JR.str(JR.call(JR.call(this, :jm_getColorRangeInterface, []), :jm_getMinRed, []))])
        JR.call(l_hashMap, :jm_put, [ColorAtActionScriptConditionData.jstatic_MAX_RED(), JR.str(JR.call(JR.call(this, :jm_getColorRangeInterface, []), :jm_getMaxRed, []))])
        JR.call(l_hashMap, :jm_put, [ColorAtActionScriptConditionData.jstatic_MIN_GREEN(), JR.str(JR.call(JR.call(this, :jm_getColorRangeInterface, []), :jm_getMinGreen, []))])
        JR.call(l_hashMap, :jm_put, [ColorAtActionScriptConditionData.jstatic_MAX_GREEN(), JR.str(JR.call(JR.call(this, :jm_getColorRangeInterface, []), :jm_getMaxGreen, []))])
        JR.call(l_hashMap, :jm_put, [ColorAtActionScriptConditionData.jstatic_MIN_BLUE(), JR.str(JR.call(JR.call(this, :jm_getColorRangeInterface, []), :jm_getMinBlue, []))])
        JR.call(l_hashMap, :jm_put, [ColorAtActionScriptConditionData.jstatic_MAX_BLUE(), JR.str(JR.call(JR.call(this, :jm_getColorRangeInterface, []), :jm_getMaxBlue, []))])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["HashMap: " <> JR.str(JR.call(l_hashMap, :jm_toString, [])), this, "toHashMap()"])
        throw({:jreturn, l_hashMap})
    end)
  end


  def jm_toXmlNode(this, p_document) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_node = JR.scall(BasicProfileActionScriptCondition, :jm_toXmlNode, [this, p_document])
        JR.call(l_node, :jm_appendChild, [ModDomHelper.jm_createNodeWithValueNodes(p_document, ColorAtActionScriptConditionData.jstatic_NAME(), JR.call(this, :jm_toHashMap, []))])
        throw({:jreturn, l_node})
    end)
  end


  def jm_shouldProcess(this, p_frame) when is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_capturedBufferedImageCacheable = JR.call((CapturedBufferedImagesCacheSingleton.jm_getInstance()), :jm_get, [p_frame])
        l_bufferedImage = JR.call(l_capturedBufferedImageCacheable, :jm_getBufferedImage, [])
        l_automaticCacheInterface = ColorCacheFactory.jm_getInstance()
        l_colorInteger = JR.box_integer(JR.call(l_bufferedImage, :jm_getRGB, [JR.get(JR.call(this, :jm_getPoint, []), :x), JR.get(JR.call(this, :jm_getPoint, []), :y)]), 32)
        l_colorCacheable = JR.call(l_automaticCacheInterface, :jm_get, [l_colorInteger])
        l_color = JR.call(l_colorCacheable, :jm_getColor, [])
        if JR.call(JR.get(this, :colorRangeInterface), :jm_isInRange, [l_color]) do
            throw({:jreturn, JR.scall(BasicProfileActionScriptCondition, :jm_shouldProcess, [this, p_frame])})
        end
        throw({:jreturn, false})
    end)
  end

  def jm_shouldProcess(this, a1), do: JR.scall(BasicProfileActionScriptCondition, :jm_shouldProcess, [this, a1])


  def jm_log(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_message = JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["getPoint(): "]), :jm_append, [JR.call(JR.call(this, :jm_getPoint, []), :jm_toString, [])]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)]), :jm_append, [JR.call(JR.call(this, :jm_getColorRangeInterface, []), :jm_toString, [])]), :jm_toString, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, [l_message, this, "log"])
    end)
  end


  def jm_getColorRangeInterface(this) do
    _ = this
    JR.get(this, :colorRangeInterface)
  end


  def jm_setColorRangeInterface(this, p_colorRangeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :colorRangeInterface, p_colorRangeInterface)
    end)
  end
end


