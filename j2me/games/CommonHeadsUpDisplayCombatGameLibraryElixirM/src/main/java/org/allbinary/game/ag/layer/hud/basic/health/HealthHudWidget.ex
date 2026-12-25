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
# package org.allbinary.game.ag.layer.hud.basic.health

defmodule HealthHudWidget do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicHud
  def jinterfaces(), do: [PaintableInterface, HealthListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :healthScale, 0)
    JR.put(this, :animationInterface, nil)
    JR.put(this, :healthInterface, nil)
    JR.put(this, :max, 0)
    JR.put(this, :xArray, nil)
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :timeDelayHelper, nil)
    JR.put(this, :slowBeatTimeDelayHelper, nil)
    JR.put(this, :mediumBeatTimeDelayHelper, nil)
    JR.put(this, :fastBeatTimeDelayHelper, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :timeDelayHelper, NoTimeDelayHelper.jstatic_SINGLETON())
        JR.rput(this, :slowBeatTimeDelayHelper, TimeDelayHelper.jnew(1280))
        JR.rput(this, :mediumBeatTimeDelayHelper, TimeDelayHelper.jnew(640))
        JR.rput(this, :fastBeatTimeDelayHelper, TimeDelayHelper.jnew(320))
    nil
  end


  def jnew(p_animationInterface, p_healthInterface, p_location, p_direction) when is_integer(p_location) and is_integer(p_direction) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_animationInterface, p_healthInterface, p_location, p_direction)
    this
  end

  def jinit(this, p_animationInterface, p_healthInterface, p_location, p_direction) when is_integer(p_location) and is_integer(p_direction) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicHud.jinit(this, p_location, p_direction, 2, JR.get(BasicColorFactory.jm_getInstance(), :WHITE))
        HealthHudWidget.jinitfields(this)
        JR.rput(this, :animationInterface, p_animationInterface)
        JR.rput(this, :healthInterface, p_healthInterface)
        JR.call(JR.get(this, :healthInterface), :jm_addListener, [this])
        JR.put(this, :healthScale, JR.int32((div(JR.call(JR.get(this, :healthInterface), :jm_getMaxHealth, []), 6)) + 1))
        JR.call(this, :jm_onHealthChange, [])
        JR.rput(this, :updateMaxWidth, JR.int32(JR.call(p_healthInterface, :jm_getMaxHealth, []) * 16))
        JR.rput(this, :updateMaxHeight, 16)
        JR.rput(this, :xArray, JR.anew(30, 0, "I"))
        __MODULE__.jm_update(this)
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :xArray) != nil) do
            (jloop_n70215 = fn jloop_n70215, l_index ->
              if (l_index < JR.alength(JR.get(this, :xArray))) do
                JR.aset(JR.get(this, :xArray), l_index, JR.int32(JR.call(this, :jm_getX, []) + (JR.int32(l_index * 16))))
                jloop_n70215.(jloop_n70215, JR.int32(l_index + 1))
              end
            end
            jloop_n70215.(jloop_n70215, 0))
        end
    end)
  end


  def jm_setX(this, p_x) when is_integer(p_x) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(BasicHud, :jm_setX, [this, p_x])
        __MODULE__.jm_update(this)
    end)
  end

  def jm_setX(this, a1), do: JR.scall(BasicHud, :jm_setX, [this, a1])


  def jm_onHealthChange(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :max, (JR.idiv(JR.call(JR.get(this, :healthInterface), :jm_getHealth, []), JR.get(this, :healthScale))))
        JR.rput(this, :timeDelayHelper, NoTimeDelayHelper.jstatic_SINGLETON())
        if ((JR.get(this, :max) <= 1) && JR.call(JR.get(this, :healthInterface), :jm_isAlive, [])) do
            JR.put(this, :max, 1)
            if (JR.int32(JR.get(this, :healthScale) - JR.call(JR.get(this, :healthInterface), :jm_getHealth, [])) > div((JR.int32(JR.get(this, :healthScale) * 2)), 3)) do
                JR.rput(this, :timeDelayHelper, JR.get(this, :slowBeatTimeDelayHelper))
            else
                if (JR.int32(JR.get(this, :healthScale) - JR.call(JR.get(this, :healthInterface), :jm_getHealth, [])) > div(JR.get(this, :healthScale), 3)) do
                JR.rput(this, :timeDelayHelper, JR.get(this, :mediumBeatTimeDelayHelper))
            else
                JR.rput(this, :timeDelayHelper, JR.get(this, :fastBeatTimeDelayHelper))
            end
            end
        end
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        (jloop_n71206 = fn jloop_n71206, l_index ->
          if (l_index < JR.get(this, :max)) do
            if JR.call(JR.get(this, :timeDelayHelper), :jm_isTime, [JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime)]) do
                JR.call(JR.get(this, :animationInterface), :jm_paintXY, [p_graphics, JR.aget(JR.get(this, :xArray), l_index), JR.call(this, :jm_getY, [])])
            end
            jloop_n71206.(jloop_n71206, JR.int32(l_index + 1))
          end
        end
        jloop_n71206.(jloop_n71206, 0))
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


