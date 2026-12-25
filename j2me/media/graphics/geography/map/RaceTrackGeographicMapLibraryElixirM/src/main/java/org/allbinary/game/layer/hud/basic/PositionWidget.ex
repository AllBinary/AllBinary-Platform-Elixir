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
# package org.allbinary.game.layer.hud.basic

#super.paint(graphics, positionString, currentPostString, offset2, offset);
defmodule PositionWidget do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicHud
  def jstatic_method?(:jm_toString, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :position, 0)
    JR.put(this, :positionString, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :positionString, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
    nil
  end


  def jnew(p_position, p_location, p_direction, p_basicColor) when is_integer(p_position) and is_integer(p_location) and is_integer(p_direction) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_position, p_location, p_direction, p_basicColor)
    this
  end

  def jinit(this, p_position, p_location, p_direction, p_basicColor) when is_integer(p_position) and is_integer(p_location) and is_integer(p_direction) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicHud.jinit(this, p_location, p_direction, 2, p_basicColor)
        PositionWidget.jinitfields(this)
        JR.rput(this, :updateMaxHeight, 10)
        JR.rput(this, :updateMaxWidth, 40)
    end)
  end


  def jm_get(this) do
    _ = this
    JR.get(this, :position)
  end


  def jm_set(this, p_position) when is_integer(p_position) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :position, p_position)
        JR.rput(this, :positionString, PositionWidget.jm_toString(JR.call(this, :jm_get, [])))
    end)
  end

  def jm_set(this, a1), do: JR.scall(BasicHud, :jm_set, [this, a1])


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicHud, :jm_paintString, [this, p_graphics, JR.get(this, :positionString)])
    end)
  end


  def jm_toString(p_position) when is_integer(p_position) do
    JR.method(fn ->
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.str(p_position)])
        if (p_position == 1) do
            JR.call(l_stringBuffer, :jm_append, ["st"])
        else
            if (p_position == 2) do
            JR.call(l_stringBuffer, :jm_append, ["nd"])
        else
            if (p_position == 3) do
            JR.call(l_stringBuffer, :jm_append, ["rd"])
        else
            JR.call(l_stringBuffer, :jm_append, ["th"])
        end
        end
        end
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end

  def jm_toString(a1), do: JR.scall(BasicHud, :jm_toString, [a1])
end


