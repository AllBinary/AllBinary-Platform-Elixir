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
# package org.allbinary.game.ag.layer.hud.basic

defmodule NumberStringHud do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicHud
  def jinterfaces(), do: [PaintableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :primitiveLongUtil, nil)
    JR.put(this, :prependString, nil)
    JR.put(this, :PREPEND_STRING, nil)
    JR.put(this, :value, 0)
    JR.put(this, :max, 0)
    JR.put(this, :offset, 0)
    JR.put(this, :valueString, nil)
    JR.put(this, :valueTotalDigits, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_prependString, p_max, p_location, p_direction, p_bufferZone, p_basicColor) when (is_binary(p_prependString) or is_nil(p_prependString)) and is_integer(p_max) and is_integer(p_location) and is_integer(p_direction) and is_integer(p_bufferZone) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_prependString, p_max, p_location, p_direction, p_bufferZone, p_basicColor)
    this
  end

  def jinit(this, p_prependString, p_max, p_location, p_direction, p_bufferZone, p_basicColor) when (is_binary(p_prependString) or is_nil(p_prependString)) and is_integer(p_max) and is_integer(p_location) and is_integer(p_direction) and is_integer(p_bufferZone) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicHud.jinit(this, p_location, p_direction, p_bufferZone, p_basicColor)
        NumberStringHud.jinitfields(this)
        JR.rput(this, :prependString, p_prependString)
        JR.rput(this, :PREPEND_STRING, JR.call(p_prependString, :jm_toCharArray, []))
        JR.rput(this, :valueString, JR.aget(JR.get(PrimitiveLongSingleton.jm_getInstance(), :NUMBER_CHAR_ARRAYS), 0))
        JR.rput(this, :primitiveLongUtil, PrimitiveLongUtil.jm_createPowerOfTen(JR.int32(p_max + 1)))
        JR.put(this, :max, p_max)
        JR.put(this, :value, 0)
        if (p_direction == 0) do
            throw({:jexception, JR.exception("RuntimeException", JR.get(BasicHudFactory.jm_getInstance(), :DIRECTION_EXCEPTION))})
        end
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :offset, JR.int32(JR.call(l_font, :jm_stringWidth, [JR.get(this, :prependString)]) + MyFontProcessor.jm_defaultCharWidth(l_font)))
        JR.scall(BasicHud, :jm_updateMeasurement, [this, p_graphics])
    end)
  end


  def jm_get(this) do
    _ = this
    JR.get(this, :value)
  end


  def jm_add(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_set, [JR.int32(JR.get(this, :value) + p_value)])
    end)
  end

  def jm_add(this, a1), do: JR.scall(BasicHud, :jm_add, [this, a1])


  def jm_set(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :value, p_value)
        if (JR.get(this, :value) > JR.get(this, :max)) do
            JR.put(this, :value, 0)
        end
        JR.rput(this, :valueString, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCharArray, [JR.get(this, :value)]))
        JR.put(this, :valueTotalDigits, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCurrentTotalDigits, []))
    end)
  end

  def jm_set(this, a1), do: JR.scall(BasicHud, :jm_set, [this, a1])


  def jm_reduce(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_set, [JR.int32(JR.get(this, :value) - p_value)])
    end)
  end

  def jm_reduce(this, a1), do: JR.scall(BasicHud, :jm_reduce, [this, a1])


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicHud, :jm_paintDX, [this, p_graphics, JR.get(this, :PREPEND_STRING), 0, JR.alength(JR.get(this, :PREPEND_STRING)), JR.get(this, :valueString), 0, JR.get(this, :valueTotalDigits), JR.get(this, :offset)])
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        l_charArray = JR.get(this, :PREPEND_STRING)
        l_len = JR.alength(JR.get(this, :PREPEND_STRING))
        l_charArray2 = JR.get(this, :valueString)
        l_len2 = JR.get(this, :valueTotalDigits)
        JR.call(JR.get(this, :basicSetColorUtil), :jm_setBasicColorP, [p_graphics, JR.call(this, :jm_getBasicColorP, [])])
        JR.call(p_graphics, :jm_drawChars, [l_charArray, 0, l_len, p_x, p_y, 0])
        JR.call(p_graphics, :jm_drawChars, [l_charArray2, 0, l_len2, JR.int32(p_x - JR.get(this, :offset)), p_y, 0])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(BasicHud, :jm_paintXY, [this, a1, a2, a3])


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


