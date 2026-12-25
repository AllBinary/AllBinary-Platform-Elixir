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
# package org.allbinary.game.ag.layer.hud.basic.life

defmodule LivesHudWidget do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicHud
  def jinterfaces(), do: [PaintableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_onDisplayChangeEvent), do: DisplayChangeEvent
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :lifeInterface, nil)
    JR.put(this, :xArray, nil)
    JR.put(this, :animationInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_animationInterface, p_lifeInterface, p_location, p_direction) when is_integer(p_location) and is_integer(p_direction) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationInterface, p_lifeInterface, p_location, p_direction)
    this
  end

  def jinit(this, p_animationInterface, p_lifeInterface, p_location, p_direction) when is_integer(p_location) and is_integer(p_direction) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicHud.jinit(this, p_location, p_direction, 2, JR.get(BasicColorFactory.jm_getInstance(), :WHITE))
        LivesHudWidget.jinitfields(this)
        JR.rput(this, :lifeInterface, p_lifeInterface)
        l_size = JR.int32(JR.call(JR.call(this, :jm_getLifeInterface, []), :jm_getMaxlives, []))
        JR.rput(this, :xArray, JR.anew(l_size, 0, "I"))
        JR.rput(this, :animationInterface, p_animationInterface)
        JR.rput(this, :updateMaxWidth, JR.int32(JR.int32(JR.call(JR.get(this, :lifeInterface), :jm_getMaxlives, [])) * 16))
        JR.rput(this, :updateMaxHeight, 16)
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicHud, :jm_updateMeasurement, [this, p_graphics])
        l_maxLives = JR.int32(JR.call(JR.call(this, :jm_getLifeInterface, []), :jm_getMaxlives, []))
        (jloop_n69839 = fn jloop_n69839, l_index ->
          if (l_index < l_maxLives) do
            JR.aset(JR.get(this, :xArray), l_index, JR.int32(JR.call(this, :jm_getX, []) + (JR.int32(l_index * 16))))
            jloop_n69839.(jloop_n69839, JR.int32(l_index + 1))
          end
        end
        jloop_n69839.(jloop_n69839, 0))
    end)
  end


  def jm_onDisplayChangeEvent(this, p_displayChangeEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicHud, :jm_onDisplayChangeEvent, [this, p_displayChangeEvent])
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
    end)
  end


  def jm_setX(this, p_x) when is_integer(p_x) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicHud, :jm_setX, [this, p_x])
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
    end)
  end

  def jm_setX(this, a1), do: JR.scall(BasicHud, :jm_setX, [this, a1])


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.lset(f, :index, JR.int32(JR.call(JR.call(this, :jm_getLifeInterface, []), :jm_get, [])))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.call(JR.get(this, :animationInterface), :jm_paintXY, [p_graphics, JR.aget(JR.get(this, :xArray), JR.lget(f, :index)), JR.call(this, :jm_getY, [])])
        end)
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getLifeInterface(this) do
    _ = this
    JR.get(this, :lifeInterface)
  end
end


