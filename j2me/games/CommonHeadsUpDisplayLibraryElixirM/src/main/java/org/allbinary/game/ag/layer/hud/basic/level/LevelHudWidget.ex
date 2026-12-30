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
# package org.allbinary.game.ag.layer.hud.basic.level

defmodule LevelHudWidget do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicHud
  def jinterfaces(), do: [PaintableInterface]
  def jstatic_method?(:jm_createHud, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :level, 0)
    JR.put(this, :maxlevel, 0)
    JR.put(this, :levelString, nil)
    JR.put(this, :levelNumberCharArray, nil)
    JR.put(this, :levelNumberTotalDigits, 0)
    JR.put(this, :offset, 0)
    JR.put(this, :primitiveLongUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        JR.rput(this, :levelNumberCharArray, JR.get(NullUtil.jm_getInstance(), :NULL_CHAR_ARRAY))
        
        
        
    nil
  end


  def jm_createHud(p_maxlevel, p_location, p_direction) when is_integer(p_maxlevel) and is_integer(p_location) and is_integer(p_direction) do
    LevelHudWidget.jnew(p_maxlevel, p_location, p_direction)
  end

  def jm_createHud(a1, a2, a3), do: JR.scall(BasicHud, :jm_createHud, [a1, a2, a3])


  def jnew(p_maxlevel, p_location, p_direction) when is_integer(p_maxlevel) and is_integer(p_location) and is_integer(p_direction) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_maxlevel, p_location, p_direction)
    this
  end

  def jinit(this, p_maxlevel, p_location, p_direction) when is_integer(p_maxlevel) and is_integer(p_location) and is_integer(p_direction) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicHud.jinit(this, p_location, p_direction, 2, JR.get(BasicColorFactory.jm_getInstance(), :GREY))
        LevelHudWidget.jinitfields(this)
        JR.rput(this, :primitiveLongUtil, PrimitiveLongUtil.jm_createPowerOfTen(1000))
        l_LEVEL = "Lv "
        JR.rput(this, :levelString, JR.call(l_LEVEL, :jm_toCharArray, []))
        JR.put(this, :maxlevel, p_maxlevel)
        JR.put(this, :level, p_maxlevel)
        __MODULE__.jm_update(this)
        JR.rput(this, :updateMaxHeight, 14)
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :offset, JR.int32(JR.call(l_font, :jm_charsWidth, [JR.get(this, :levelString), 0, JR.alength(JR.get(this, :levelString))]) + JR.call(l_font, :jm_getSize, [])))
        JR.rput(this, :updateMaxWidth, max(JR.int32(JR.call(l_font, :jm_getSize, []) * 4), JR.int32(JR.get(this, :offset) + MyFontProcessor.jm_defaultStringWidth(l_font, 2))))
        JR.scall(BasicHud, :jm_updateMeasurement, [this, p_graphics])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :levelNumberCharArray, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCharArray, [JR.get(this, :level)]))
        JR.put(this, :levelNumberTotalDigits, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCurrentTotalDigits, []))
    end)
  end


  def jm_setLevel(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :level, p_level)
        __MODULE__.jm_update(this)
    end)
  end

  def jm_setLevel(this, a1), do: JR.scall(BasicHud, :jm_setLevel, [this, a1])


  def jm_nextLevel(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.postinc(this, :level, 1, :int32)
        __MODULE__.jm_update(this)
    end)
  end


  def jm_previousLevel(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.postinc(this, :level, -1, :int32)
        if (JR.get(this, :level) < 0) do
            JR.put(this, :level, 0)
        end
        __MODULE__.jm_update(this)
    end)
  end


  def jm_isComplete(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :level) <= JR.get(this, :maxlevel)) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicHud, :jm_paintDX, [this, p_graphics, JR.get(this, :levelString), 0, JR.alength(JR.get(this, :levelString)), JR.get(this, :levelNumberCharArray), 0, JR.get(this, :levelNumberTotalDigits), JR.get(this, :offset)])
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


