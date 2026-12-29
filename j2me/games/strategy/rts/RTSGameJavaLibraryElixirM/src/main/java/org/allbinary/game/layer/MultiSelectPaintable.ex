# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

defmodule MultiSelectPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SelectionHudPaintable
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_update), do: BasicArrayList
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :rootNameList, nil)
    JR.put(this, :totalCharArray, nil)
    JR.put(this, :rootNamesString, nil)
    JR.put(this, :TOTAL, nil)
    JR.put(this, :backgroundColor_pMultiSelectPaintable, 0)
    JR.put(this, :totalWidth, 0)
    JR.put(this, :textLine2Y, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :rootNameList, BasicArrayListD.jnew())
        JR.rput(this, :totalCharArray, JR.get(NullUtil.jm_getInstance(), :NULL_CHAR_ARRAY))
        JR.rput(this, :rootNamesString, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :TOTAL, "Total Selected: ")
        JR.put(this, :backgroundColor_pMultiSelectPaintable, JR.call(JR.get(BasicColorFactory.jm_getInstance(), :GREY), :jm_intValue, []))
        
        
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
      SelectionHudPaintable.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(SelectionHudPaintable, :jm_updateMeasurement, [this, p_graphics])
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :totalWidth, JR.call(l_font, :jm_stringWidth, [JR.get(this, :TOTAL)]))
        JR.put(this, :textLine2Y, (JR.add(JR.get(this, :y), JR.call(l_font, :jm_getHeight, []))))
    end)
  end


  def jm_update(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_clear(this)
        l_size = JR.call(p_list, :jm_size, [])
        JR.rput(this, :totalCharArray, JR.call(JR.call(this, :jm_getPrimitiveLongUtil, []), :jm_getCharArray, [l_size]))
        (jloop_n66576 = fn jloop_n66576, l_index ->
          if (l_index >= 0) do
            l_rtsLayer = JR.call(p_list, :jm_get, [l_index])
            if !JR.call(JR.get(this, :rootNameList), :jm_contains, [JR.call(l_rtsLayer, :jm_getRootName, [])]) do
                JR.call(JR.get(this, :rootNameList), :jm_add, [JR.call(l_rtsLayer, :jm_getRootName, [])])
            end
            jloop_n66576.(jloop_n66576, JR.int32(l_index - 1))
          end
        end
        jloop_n66576.(jloop_n66576, JR.int32(JR.call(p_list, :jm_size, []) - 1)))
        l_COMMA_SEP = JR.get(CommonSeps.jm_getInstance(), :COMMA_SEP)
        l_stringBuffer = StringMaker.jnew()
        (jloop_n66933 = fn jloop_n66933, l_index ->
          if (l_index >= 0) do
            l_rootName = JR.call(JR.get(this, :rootNameList), :jm_get, [l_index])
            JR.call(l_stringBuffer, :jm_append, [l_rootName])
            if (l_index != 0) do
                JR.call(l_stringBuffer, :jm_append, [l_COMMA_SEP])
            end
            jloop_n66933.(jloop_n66933, JR.int32(l_index - 1))
          end
        end
        jloop_n66933.(jloop_n66933, JR.int32(JR.call(JR.get(this, :rootNameList), :jm_size, []) - 1)))
        JR.rput(this, :rootNamesString, JR.call(l_stringBuffer, :jm_toString, []))
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :rootNameList), :jm_clear, [])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_graphics, :jm_setColor, [JR.get(this, :backgroundColor_pMultiSelectPaintable)])
        JR.call(p_graphics, :jm_drawRect, [JR.call(this, :jm_getX, []), JR.get(this, :y), JR.call(this, :jm_getWidth, []), JR.call(this, :jm_getHeight, [])])
        JR.call(p_graphics, :jm_setColor, [JR.call(this, :jm_getColor, [])])
        JR.call(p_graphics, :jm_drawString, [JR.get(this, :TOTAL), JR.get(this, :textX), JR.get(this, :y), 0])
        JR.call(p_graphics, :jm_drawChars, [JR.get(this, :totalCharArray), 0, JR.call(JR.call(this, :jm_getPrimitiveLongUtil, []), :jm_getCurrentTotalDigits, []), JR.add(JR.get(this, :textX), JR.get(this, :totalWidth)), JR.get(this, :y), 0])
        JR.call(p_graphics, :jm_drawString, [JR.get(this, :rootNamesString), JR.get(this, :textX), JR.get(this, :textLine2Y), 0])
    end)
  end
end


