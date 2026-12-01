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

  def jsuper(), do: BasicHud
  def jinterfaces(), do: [PaintableInterface]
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
        
        
        
        JR.put(this, :levelNumberCharArray, JR.get(NullUtil.jm_getInstance(), :NULL_CHAR_ARRAY))
        
        
        
    nil
  end


  def jm_createHud(p_maxlevel, p_location, p_direction) when is_integer(p_maxlevel) and is_integer(p_location) and is_integer(p_direction) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :maxlevel, p_maxlevel)
      JR.lset(f, :location, p_location)
      JR.lset(f, :direction, p_direction)
        throw({:jreturn, LevelHudWidget.jnew(JR.lget(f, :maxlevel), JR.lget(f, :location), JR.lget(f, :direction))})
    end)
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
      JR.lset(f, :maxlevel, p_maxlevel)
      JR.lset(f, :location, p_location)
      JR.lset(f, :direction, p_direction)
        BasicHud.jinit(this, JR.lget(f, :location), JR.lget(f, :direction), 2, JR.get(BasicColorFactory.jm_getInstance(), :GREY))
        LevelHudWidget.jinitfields(this)
        JR.put(this, :primitiveLongUtil, PrimitiveLongUtil.jm_createPowerOfTen(1000))
        JR.lset(f, :LEVEL, "Lv ")
        JR.put(this, :levelString, JR.call(JR.lget(f, :LEVEL), :jm_toCharArray, []))
        JR.put(this, :maxlevel, JR.lget(f, :maxlevel))
        JR.put(this, :level, JR.lget(f, :maxlevel))
        JR.call(this, :jm_update, [])
        JR.put(this, :updateMaxHeight, 14)
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.lset(f, :font, JR.call(JR.lget(f, :graphics), :jm_getFont, []))
        JR.put(this, :updateMaxWidth, (JR.call(JR.lget(f, :font), :jm_getSize, []) * 4))
        JR.put(this, :offset, JR.add(JR.call(JR.lget(f, :font), :jm_charsWidth, [JR.get(this, :levelString), 0, JR.alength(JR.get(this, :levelString))]), JR.call(JR.lget(f, :font), :jm_getSize, [])))
        JR.scall(BasicHud, :jm_updateMeasurement, [this, JR.lget(f, :graphics)])
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :levelNumberCharArray, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCharArray, [JR.get(this, :level)]))
        JR.put(this, :levelNumberTotalDigits, JR.call(JR.get(this, :primitiveLongUtil), :jm_getCurrentTotalDigits, []))
    end)
  end


  def jm_setLevel(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :level, p_level)
        JR.put(this, :level, JR.lget(f, :level))
        JR.call(this, :jm_update, [])
    end)
  end

  def jm_setLevel(this, a1), do: JR.scall(BasicHud, :jm_setLevel, [this, a1])


  def jm_nextLevel(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.postinc(this, :level, 1)
        JR.call(this, :jm_update, [])
    end)
  end


  def jm_previousLevel(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.postinc(this, :level, -1)
        if (JR.get(this, :level) < 0) do
            JR.put(this, :level, 0)
        end
        JR.call(this, :jm_update, [])
    end)
  end


  def jm_isComplete(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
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
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        JR.scall(BasicHud, :jm_paintDX, [this, JR.lget(f, :graphics), JR.get(this, :levelString), 0, JR.alength(JR.get(this, :levelString)), JR.get(this, :levelNumberCharArray), 0, JR.get(this, :levelNumberTotalDigits), JR.get(this, :offset)])
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :graphics, p_graphics)
        nil
    end)
  end
end


