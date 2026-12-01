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
    JR.put(this, :backgroundColor, 0)
    JR.put(this, :totalWidth, 0)
    JR.put(this, :textLine2Y, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :rootNameList, BasicArrayListD.jnew())
        JR.put(this, :totalCharArray, JR.get(NullUtil.jm_getInstance(), :NULL_CHAR_ARRAY))
        JR.put(this, :rootNamesString, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.put(this, :TOTAL, "Total Selected: ")
        JR.put(this, :backgroundColor, JR.call(JR.get(BasicColorFactory.jm_getInstance(), :GREY), :jm_intValue, []))
        
        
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
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.scall(SelectionHudPaintable, :jm_updateMeasurement, [this, JR.lget(f, :graphics)])
        JR.lset(f, :font, JR.call(JR.lget(f, :graphics), :jm_getFont, []))
        JR.put(this, :totalWidth, JR.call(JR.lget(f, :font), :jm_stringWidth, [JR.get(this, :TOTAL)]))
        JR.put(this, :textLine2Y, (JR.add(JR.get(this, :y), JR.call(JR.lget(f, :font), :jm_getHeight, []))))
    end)
  end


  def jm_update(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :list, p_list)
        JR.call(this, :jm_clear, [])
        JR.lset(f, :size, JR.call(JR.lget(f, :list), :jm_size, []))
        JR.put(this, :totalCharArray, JR.call(JR.call(this, :jm_getPrimitiveLongUtil, []), :jm_getCharArray, [JR.lget(f, :size)]))
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :list), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :rtsLayer, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
            if !JR.call(JR.get(this, :rootNameList), :jm_contains, [JR.call(JR.lget(f, :rtsLayer), :jm_getRootName, [])]) do
                JR.call(JR.get(this, :rootNameList), :jm_add, [JR.call(JR.lget(f, :rtsLayer), :jm_getRootName, [])])
            end
        end)
        JR.lset(f, :COMMA_SEP, JR.get(CommonSeps.jm_getInstance(), :COMMA_SEP))
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.lset(f, :index, JR.int32(JR.call(JR.get(this, :rootNameList), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :rootName, JR.call(JR.get(this, :rootNameList), :jm_get, [JR.lget(f, :index)]))
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.lget(f, :rootName)])
            if (JR.lget(f, :index) != 0) do
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.lget(f, :COMMA_SEP)])
            end
        end)
        JR.put(this, :rootNamesString, JR.call(JR.lget(f, :stringBuffer), :jm_toString, []))
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :rootNameList), :jm_clear, [])
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.call(JR.lget(f, :graphics), :jm_setColor, [JR.get(this, :backgroundColor)])
        JR.call(JR.lget(f, :graphics), :jm_drawRect, [JR.call(this, :jm_getX, []), JR.get(this, :y), JR.call(this, :jm_getWidth, []), JR.call(this, :jm_getHeight, [])])
        JR.call(JR.lget(f, :graphics), :jm_setColor, [JR.call(this, :jm_getColor, [])])
        JR.call(JR.lget(f, :graphics), :jm_drawString, [JR.get(this, :TOTAL), JR.get(this, :textX), JR.get(this, :y), 0])
        JR.call(JR.lget(f, :graphics), :jm_drawChars, [JR.get(this, :totalCharArray), 0, JR.call(JR.call(this, :jm_getPrimitiveLongUtil, []), :jm_getCurrentTotalDigits, []), JR.add(JR.get(this, :textX), JR.get(this, :totalWidth)), JR.get(this, :y), 0])
        JR.call(JR.lget(f, :graphics), :jm_drawString, [JR.get(this, :rootNamesString), JR.get(this, :textX), JR.get(this, :textLine2Y), 0])
    end)
  end
end


