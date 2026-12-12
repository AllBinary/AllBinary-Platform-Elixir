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
# package org.allbinary.game.paint.help

defmodule InputMappingHelpPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: HelpPaintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_get), do: BasicArrayList
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil

def jstatic_AND(), do: JR.static_get(__MODULE__, :AND, fn -> " and " end)
  def jstatic_set_AND(value), do: JR.static_put(__MODULE__, :AND, value)
def jstatic_SEP(), do: JR.static_get(__MODULE__, :SEP, fn -> ", " end)
  def jstatic_set_SEP(value), do: JR.static_put(__MODULE__, :SEP, value)
def jstatic_MORE_THAN_TWO_IN_LIST_AND(), do: JR.static_get(__MODULE__, :MORE_THAN_TWO_IN_LIST_AND, fn -> ", and " end)
  def jstatic_set_MORE_THAN_TWO_IN_LIST_AND(value), do: JR.static_put(__MODULE__, :MORE_THAN_TWO_IN_LIST_AND, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :basicColorFactory, nil)
    JR.put(this, :NONE, nil)
    JR.put(this, :EMPTY_STRING, nil)
    JR.put(this, :gameInputMappingArray, nil)
    JR.put(this, :keyMappingArray, nil)
    JR.put(this, :actionBasicColor, nil)
    JR.put(this, :inputBasicColorArray, nil)
    JR.put(this, :selectedBasicColor, nil)
    JR.put(this, :updateMyFontProperties, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.put(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.put(this, :stringUtil, StringUtil.jm_getInstance())
        JR.put(this, :basicColorFactory, BasicColorFactory.jm_getInstance())
        JR.put(this, :NONE, JR.get(GameKeyFactory.jm_getInstance(), :NONE))
        JR.put(this, :EMPTY_STRING, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        
        JR.put(this, :keyMappingArray, JR.anew(0, nil))
        JR.put(this, :actionBasicColor, JR.get(BasicColorUtil.jm_getInstance(), :ZERO_ARRAY))
        JR.put(this, :inputBasicColorArray, JR.anew_of(0, fn -> JR.anew(0, nil) end))
        
        JR.put(this, :updateMyFontProperties, UpdateMyFontProperties.jnew())
    nil
  end


  def jnew(p_gameInputMappingArray, p_backgroundBasicColor, p_basicColor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameInputMappingArray, p_backgroundBasicColor, p_basicColor)
    this
  end

  def jinit(this, p_gameInputMappingArray, p_backgroundBasicColor, p_basicColor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        HelpPaintable.jinit(this, "Input Mapping", p_backgroundBasicColor, p_basicColor)
        InputMappingHelpPaintable.jinitfields(this)
        JR.put(this, :gameInputMappingArray, p_gameInputMappingArray)
        JR.call(this, :jm_update, [JR.get(this, :NONE), JR.get(this, :NONE)])
        if ((p_backgroundBasicColor == JR.get(JR.get(this, :basicColorFactory), :WHITE)) || (p_basicColor == JR.get(JR.get(this, :basicColorFactory), :WHITE))) do
            JR.put(this, :selectedBasicColor, JR.get(JR.get(this, :basicColorFactory), :RED))
        else
            JR.put(this, :selectedBasicColor, JR.get(JR.get(this, :basicColorFactory), :WHITE))
        end
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_font = JR.call(p_graphics, :jm_getFont, [])
        l_updateMyFontProperties = UpdateMyFontProperties.jnew()
        JR.put(l_updateMyFontProperties, :charHeight, JR.call(l_font, :jm_getHeight, []))
        l_stringMaker = StringMaker.jnew()
        l_inputInfo = JR.get(this, :inputInfo)
        l_size = JR.alength(l_inputInfo)
        JR.put(l_updateMyFontProperties, :actionStringArray, JR.anew(l_size, nil))
        JR.put(l_updateMyFontProperties, :keymappingBeginWidthArray, JR.anew(l_size, 0, "I"))
        JR.put(l_updateMyFontProperties, :actionStringDeltaXArray, JR.anew(l_size, 0, "I"))
        JR.put(l_updateMyFontProperties, :inputDeltaXArray, JR.anew_of(l_size, fn -> JR.anew(0, 0) end))
        JR.put(l_updateMyFontProperties, :sepArray, JR.anew_of(l_size, fn -> JR.anew(0, nil) end))
        JR.put(l_updateMyFontProperties, :sepWidthArray, JR.anew_of(l_size, fn -> JR.anew(0, 0) end))
        JR.lset(f, :list, nil)
        JR.lset(f, :keyMappings, nil)
        JR.lset(f, :actionString, nil)
        JR.lset(f, :input, nil)
        JR.lset(f, :size2, 0)
        (jloop_n68103 = fn jloop_n68103, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :list, JR.aget(JR.get(this, :keyMappingArray), l_index))
            JR.lset(f, :keyMappings, JR.call(this, :jm_get, [JR.lget(f, :list)]))
            JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
            JR.lset(f, :actionString, JR.call(JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.aget(l_inputInfo, l_index)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :COLON)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)]), :jm_toString, []))
            JR.aset(JR.get(l_updateMyFontProperties, :actionStringArray), l_index, JR.lget(f, :actionString))
            JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
            JR.aset(JR.get(l_updateMyFontProperties, :keymappingBeginWidthArray), l_index, (Bitwise.bsr(JR.call(l_font, :jm_stringWidth, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.aget(JR.get(l_updateMyFontProperties, :actionStringArray), l_index)]), :jm_append, [JR.lget(f, :keyMappings)]), :jm_toString, [])]), 1)))
            JR.aset(JR.get(l_updateMyFontProperties, :actionStringDeltaXArray), l_index, JR.call(l_font, :jm_stringWidth, [JR.lget(f, :actionString)]))
            JR.lset(f, :size2, JR.call(JR.lget(f, :list), :jm_size, []))
            JR.aset(JR.get(l_updateMyFontProperties, :inputDeltaXArray), l_index, JR.anew(JR.lget(f, :size2), 0, "I"))
            JR.aset(JR.get(l_updateMyFontProperties, :sepArray), l_index, JR.anew(JR.lget(f, :size2), nil))
            JR.aset(JR.get(l_updateMyFontProperties, :sepWidthArray), l_index, JR.anew(JR.lget(f, :size2), 0, "I"))
            (jloop_n68898 = fn jloop_n68898, l_index2 ->
              if (l_index2 < JR.lget(f, :size2)) do
                JR.lset(f, :input, JR.aget(JR.get(JR.lget(f, :list), :objectArray), l_index2))
                JR.aset(JR.aget(JR.get(l_updateMyFontProperties, :inputDeltaXArray), l_index), l_index2, JR.call(l_font, :jm_stringWidth, [JR.call(JR.lget(f, :input), :jm_getName, [])]))
                JR.aset(JR.aget(JR.get(l_updateMyFontProperties, :sepArray), l_index), l_index2, JR.get(this, :EMPTY_STRING))
                if (JR.int32(l_index2 + 1) < JR.call(JR.lget(f, :list), :jm_size, [])) do
                    if (JR.call(JR.lget(f, :list), :jm_size, []) == 2) do
                        JR.aset(JR.aget(JR.get(l_updateMyFontProperties, :sepArray), l_index), l_index2, InputMappingHelpPaintable.jstatic_AND())
                    else
                        if (JR.int32(l_index2 + 2) == JR.call(JR.lget(f, :list), :jm_size, [])) do
                            JR.aset(JR.aget(JR.get(l_updateMyFontProperties, :sepArray), l_index), l_index2, InputMappingHelpPaintable.jstatic_MORE_THAN_TWO_IN_LIST_AND())
                        else
                            JR.aset(JR.aget(JR.get(l_updateMyFontProperties, :sepArray), l_index), l_index2, InputMappingHelpPaintable.jstatic_SEP())
                        end
                    end
                end
                if (JR.aget(JR.aget(JR.get(l_updateMyFontProperties, :sepArray), l_index), l_index2) != JR.get(this, :EMPTY_STRING)) do
                    JR.aset(JR.aget(JR.get(l_updateMyFontProperties, :sepWidthArray), l_index), l_index2, JR.call(l_font, :jm_stringWidth, [JR.aget(JR.aget(JR.get(l_updateMyFontProperties, :sepArray), l_index), l_index2)]))
                end
                jloop_n68898.(jloop_n68898, JR.int32(l_index2 + 1))
              end
            end
            jloop_n68898.(jloop_n68898, 0))
            jloop_n68103.(jloop_n68103, JR.int32(l_index + 1))
          end
        end
        jloop_n68103.(jloop_n68103, 0))
        JR.put(this, :updateMyFontProperties, l_updateMyFontProperties)
        JR.scall(HelpPaintable, :jm_updateMeasurement, [this, p_graphics])
    end)
  end


  def jm_update(this, p_selectedGameKey, p_selectedInput) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringMaker = StringMaker.jnew()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START_LABEL)]), :jm_append, ["selected GameKey: "]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [p_selectedGameKey])]), :jm_append, [" Input: "]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [p_selectedInput])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :UPDATE)])
        l_gameKeyMapping = JR.call(PlatformInputMappingFactory.jm_getInstance(), :jm_getPersistentInputMappingInstance, [])
        l_size = JR.alength(JR.get(this, :gameInputMappingArray))
        l_keyInfo = JR.anew(l_size, nil)
        l_keyMappingArray = JR.anew(l_size, nil)
        l_actionBasicColor = JR.anew(l_size, nil)
        l_inputBasicColorArray = JR.anew(l_size, nil)
        JR.lset(f, :gameInputMapping, nil)
        JR.lset(f, :gameKey, nil)
        JR.lset(f, :list, nil)
        (jloop_n70585 = fn jloop_n70585, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :gameInputMapping, JR.aget(JR.get(this, :gameInputMappingArray), l_index))
            JR.lset(f, :gameKey, JR.call(JR.lget(f, :gameInputMapping), :jm_getGameKey, []))
            JR.lset(f, :list, JR.call(JR.call(l_gameKeyMapping, :jm_getInputMapping, []), :jm_getMappedInput, [JR.lget(f, :gameKey)]))
            l_size2 = JR.call(JR.lget(f, :list), :jm_size, [])
            JR.aset(l_inputBasicColorArray, l_index, JR.anew(l_size2, nil))
            (jloop_n70813 = fn jloop_n70813, l_index2 ->
              if (l_index2 < l_size2) do
                JR.aset(JR.aget(l_inputBasicColorArray, l_index), l_index2, JR.get(this, :basicColor))
                jloop_n70813.(jloop_n70813, JR.int32(l_index2 + 1))
              end
            end
            jloop_n70813.(jloop_n70813, 0))
            if (JR.lget(f, :gameKey) == p_selectedGameKey) do
                JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, ["Found: selected GameKey: "]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [p_selectedGameKey])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :UPDATE)])
                JR.aset(l_actionBasicColor, l_index, JR.get(this, :selectedBasicColor))
                l_indexOfSelectedInput = JR.call(JR.lget(f, :list), :jm_indexOf, [p_selectedInput])
                if (l_indexOfSelectedInput >= 0) do
                    JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, ["Found: selected Input: "]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [p_selectedInput])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :UPDATE)])
                    JR.aset(JR.aget(l_inputBasicColorArray, l_index), l_indexOfSelectedInput, JR.get(this, :selectedBasicColor))
                end
            else
                JR.aset(l_actionBasicColor, l_index, JR.get(this, :basicColor))
            end
            JR.aset(l_keyInfo, l_index, JR.call(JR.lget(f, :gameInputMapping), :jm_getName, []))
            JR.aset(l_keyMappingArray, l_index, JR.lget(f, :list))
            jloop_n70585.(jloop_n70585, JR.int32(l_index + 1))
          end
        end
        jloop_n70585.(jloop_n70585, 0))
        JR.put(this, :keyMappingArray, l_keyMappingArray)
        JR.put(this, :actionBasicColor, l_actionBasicColor)
        JR.put(this, :inputBasicColorArray, l_inputBasicColorArray)
        JR.scall(HelpPaintable, :jm_setInputInfoP, [this, l_keyInfo])
        JR.put(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
    end)
  end


  def jm_get(this, p_keyList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringBuffer = StringMaker.jnew()
        JR.lset(f, :key, nil)
        l_size = JR.call(p_keyList, :jm_size, [])
        (jloop_n72002 = fn jloop_n72002, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :key, JR.aget(JR.get(p_keyList, :objectArray), l_index))
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.lget(f, :key), :jm_getName, [])])
            if (JR.int32(l_index + 1) < JR.call(p_keyList, :jm_size, [])) do
                if (JR.call(p_keyList, :jm_size, []) == 2) do
                    JR.call(l_stringBuffer, :jm_append, [InputMappingHelpPaintable.jstatic_AND()])
                else
                    if (JR.int32(l_index + 2) == JR.call(p_keyList, :jm_size, [])) do
                        JR.call(l_stringBuffer, :jm_append, [InputMappingHelpPaintable.jstatic_MORE_THAN_TWO_IN_LIST_AND()])
                    else
                        JR.call(l_stringBuffer, :jm_append, [InputMappingHelpPaintable.jstatic_SEP()])
                    end
                end
            end
            jloop_n72002.(jloop_n72002, JR.int32(l_index + 1))
          end
        end
        jloop_n72002.(jloop_n72002, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        l_halfWidth = JR.call(JR.get(this, :displayInfo), :jm_getLastHalfWidth, [])
        JR.call(p_graphics, :jm_setColor, [JR.call(JR.get(this, :basicColor), :jm_intValue, [])])
        JR.call(p_graphics, :jm_drawString, [JR.get(this, :title), (l_halfWidth - JR.get(this, :titleBeginWidth)), JR.get(JR.get(this, :updateMyFontProperties), :charHeight), JR.get(this, :anchor)])
        l_inputInfo = JR.get(this, :inputInfo)
        l_size = JR.alength(l_inputInfo)
        JR.lset(f, :y, 0)
        JR.lset(f, :deltaX, 0)
        JR.lset(f, :size2, 0)
        JR.lset(f, :actionString, nil)
        JR.lset(f, :input, nil)
        JR.lset(f, :list, nil)
        JR.lset(f, :sep, nil)
        JR.lset(f, :beginWidth, 0)
        (jloop_n73036 = fn jloop_n73036, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :y, ((JR.int32(l_index + 3)) * JR.get(JR.get(this, :updateMyFontProperties), :charHeight)))
            JR.lset(f, :deltaX, 0)
            JR.lset(f, :list, JR.aget(JR.get(this, :keyMappingArray), l_index))
            JR.lset(f, :size2, JR.call(JR.lget(f, :list), :jm_size, []))
            JR.lset(f, :beginWidth, JR.aget(JR.get(JR.get(this, :updateMyFontProperties), :keymappingBeginWidthArray), l_index))
            JR.call(p_graphics, :jm_setColor, [JR.call(JR.aget(JR.get(this, :actionBasicColor), l_index), :jm_intValue, [])])
            JR.lset(f, :actionString, JR.aget(JR.get(JR.get(this, :updateMyFontProperties), :actionStringArray), l_index))
            JR.call(p_graphics, :jm_drawString, [JR.lget(f, :actionString), JR.int32(JR.int32(l_halfWidth - JR.lget(f, :beginWidth)) + JR.lget(f, :deltaX)), JR.lget(f, :y), JR.get(this, :anchor)])
            JR.lset(f, :deltaX, JR.int32(JR.lget(f, :deltaX) + JR.aget(JR.get(JR.get(this, :updateMyFontProperties), :actionStringDeltaXArray), l_index)))
            (jloop_n73498 = fn jloop_n73498, l_index2 ->
              if (l_index2 < JR.lget(f, :size2)) do
                JR.lset(f, :input, JR.aget(JR.get(JR.lget(f, :list), :objectArray), l_index2))
                JR.call(p_graphics, :jm_setColor, [JR.call(JR.aget(JR.aget(JR.get(this, :inputBasicColorArray), l_index), l_index2), :jm_intValue, [])])
                JR.call(p_graphics, :jm_drawString, [JR.call(JR.lget(f, :input), :jm_getName, []), JR.int32(JR.int32(l_halfWidth - JR.lget(f, :beginWidth)) + JR.lget(f, :deltaX)), JR.lget(f, :y), JR.get(this, :anchor)])
                JR.lset(f, :deltaX, JR.int32(JR.lget(f, :deltaX) + JR.aget(JR.aget(JR.get(JR.get(this, :updateMyFontProperties), :inputDeltaXArray), l_index), l_index2)))
                JR.lset(f, :sep, JR.aget(JR.aget(JR.get(JR.get(this, :updateMyFontProperties), :sepArray), l_index), l_index2))
                JR.call(p_graphics, :jm_setColor, [JR.call(JR.get(this, :basicColor), :jm_intValue, [])])
                JR.call(p_graphics, :jm_drawString, [JR.lget(f, :sep), JR.int32(JR.int32(l_halfWidth - JR.lget(f, :beginWidth)) + JR.lget(f, :deltaX)), JR.lget(f, :y), JR.get(this, :anchor)])
                JR.lset(f, :deltaX, JR.int32(JR.lget(f, :deltaX) + JR.aget(JR.aget(JR.get(JR.get(this, :updateMyFontProperties), :sepWidthArray), l_index), l_index2)))
                jloop_n73498.(jloop_n73498, JR.int32(l_index2 + 1))
              end
            end
            jloop_n73498.(jloop_n73498, 0))
            jloop_n73036.(jloop_n73036, JR.int32(l_index + 1))
          end
        end
        jloop_n73036.(jloop_n73036, 0))
    end)
  end
end


