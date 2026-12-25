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
# package org.allbinary.game.configuration

defmodule GameConfigurationUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_update), do: GameConfigurationGauge
  def jparam_type(:jm_setDefault), do: GameConfigurationGauge
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GameConfigurationUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :GAUGE_UPDATE, nil)
    JR.put(this, :FROM, nil)
    JR.put(this, :TO, nil)
    JR.put(this, :COMPETITION_VALUE, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :GAUGE_UPDATE, "Gauge Update: ")
        JR.rput(this, :FROM, " from: ")
        JR.rput(this, :TO, " to: ")
        JR.put(this, :COMPETITION_VALUE, 1)
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GameConfigurationUtil.jstatic_instance()
  end


  def jm_change(this, p_gameOptionsForm, p_gauge) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_update, [p_gauge])
        l_gameConfigurationSingleton = GameConfigurationSingleton.jm_getInstance()
        l_gameConfiguration = JR.call(l_gameConfigurationSingleton, :jm_getInstanceByName, [JR.call(p_gauge, :jm_getLabel, [])])
        JR.call(this, :jm_updateChallange, [p_gameOptionsForm, l_gameConfiguration])
    end)
  end


  def jm_update(this, p_gauge) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameConfigurationSingleton = GameConfigurationSingleton.jm_getInstance()
        l_gameConfiguration = JR.call(l_gameConfigurationSingleton, :jm_getInstanceByName, [JR.call(p_gauge, :jm_getLabel, [])])
        l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
        l_value = JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [JR.add(JR.call(p_gauge, :jm_getValue, []), JR.call(JR.call(l_gameConfiguration, :jm_getMinValue, []), :jm_intValue, []))])
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :GAUGE_UPDATE)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_gameConfiguration, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :FROM)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(l_gameConfiguration, :jm_getValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :TO)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(l_value, :jm_intValue, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :UPDATE)])
        JR.call(l_gameConfiguration, :jm_setValue, [l_value])
    end)
  end


  def jm_setDefault(this, p_gauge) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameConfigurationSingleton = GameConfigurationSingleton.jm_getInstance()
        l_gameConfiguration = JR.call(l_gameConfigurationSingleton, :jm_getInstanceByName, [JR.call(p_gauge, :jm_getLabel, [])])
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Gauge Default: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_gameConfiguration, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :TO)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(l_gameConfiguration, :jm_getDefaultValue, []), :jm_intValue, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "setDefault"])
        JR.call(p_gauge, :jm_setValue, [JR.int32(JR.call(JR.call(l_gameConfiguration, :jm_getDefaultValue, []), :jm_intValue, []) - JR.call(JR.call(l_gameConfiguration, :jm_getMinValue, []), :jm_intValue, []))])
        JR.call(l_gameConfiguration, :jm_setValue, [JR.call(l_gameConfiguration, :jm_getDefaultValue, [])])
    end)
  end


  def jm_updateChallange(this, p_gameOptionsForm, p_gameConfiguration) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameConfigurationSingleton = GameConfigurationSingleton.jm_getInstance()
        l_gameConfigurationCentral = GameConfigurationCentral.jm_getInstance()
        if (p_gameConfiguration == JR.get(l_gameConfigurationCentral, :CHALLENGE_LEVEL)) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "updateChallange"])
            JR.call(JR.get(l_gameConfigurationCentral, :COLLIDE_DAMAGE), :jm_setValue, [JR.call(p_gameConfiguration, :jm_getValue, [])])
            JR.call(JR.get(l_gameConfigurationCentral, :ATTACK_CHALLENGE_LEVEL), :jm_setValue, [JR.call(p_gameConfiguration, :jm_getValue, [])])
            JR.call(JR.get(l_gameConfigurationCentral, :DURABILITY_CHALLENGE_LEVEL), :jm_setValue, [JR.call(p_gameConfiguration, :jm_getValue, [])])
            JR.call(JR.get(l_gameConfigurationCentral, :SPEED_CHALLENGE_LEVEL), :jm_setValue, [JR.call(p_gameConfiguration, :jm_getValue, [])])
            l_size = JR.call(p_gameOptionsForm, :jm_size, [])
            (jloop_n80808 = fn jloop_n80808, l_index ->
              if (l_index < l_size) do
                l_item = JR.call(p_gameOptionsForm, :jm_get, [l_index])
                if JR.instance_of(l_item, GameConfigurationGauge) do
                    l_gauge = l_item
                    l_name = JR.call(l_item, :jm_getLabel, [])
                    l_nextGameConfiguration = JR.call(l_gameConfigurationSingleton, :jm_getInstanceByName, [l_name])
                    if (l_nextGameConfiguration == JR.get(l_gameConfigurationCentral, :COLLIDE_DAMAGE)) do
                        JR.call(l_gauge, :jm_setValue, [JR.int32(JR.call(JR.call(JR.get(l_gameConfigurationCentral, :COLLIDE_DAMAGE), :jm_getValue, []), :jm_intValue, []) - JR.call(JR.call(p_gameConfiguration, :jm_getMinValue, []), :jm_intValue, []))])
                    else
                        if (l_nextGameConfiguration == JR.get(l_gameConfigurationCentral, :DURABILITY_CHALLENGE_LEVEL)) do
                        JR.call(l_gauge, :jm_setValue, [JR.int32(JR.call(JR.call(JR.get(l_gameConfigurationCentral, :DURABILITY_CHALLENGE_LEVEL), :jm_getValue, []), :jm_intValue, []) - JR.call(JR.call(p_gameConfiguration, :jm_getMinValue, []), :jm_intValue, []))])
                    else
                        if (l_nextGameConfiguration == JR.get(l_gameConfigurationCentral, :ATTACK_CHALLENGE_LEVEL)) do
                        JR.call(l_gauge, :jm_setValue, [JR.int32(JR.call(JR.call(JR.get(l_gameConfigurationCentral, :ATTACK_CHALLENGE_LEVEL), :jm_getValue, []), :jm_intValue, []) - JR.call(JR.call(p_gameConfiguration, :jm_getMinValue, []), :jm_intValue, []))])
                    else
                        if (l_nextGameConfiguration == JR.get(l_gameConfigurationCentral, :SPEED_CHALLENGE_LEVEL)) do
                        JR.call(l_gauge, :jm_setValue, [JR.int32(JR.call(JR.call(JR.get(l_gameConfigurationCentral, :SPEED_CHALLENGE_LEVEL), :jm_getValue, []), :jm_intValue, []) - JR.call(JR.call(p_gameConfiguration, :jm_getMinValue, []), :jm_intValue, []))])
                    end
                    end
                    end
                    end
                end
                jloop_n80808.(jloop_n80808, JR.int32(l_index + 1))
              end
            end
            jloop_n80808.(jloop_n80808, 0))
        end
    end)
  end


  def jm_updateCompetitionValue(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "updateCompetitionValue"])
        l_gameConfigurationCentral = GameConfigurationCentral.jm_getInstance()
        JR.put(this, :COMPETITION_VALUE, JR.int32(JR.int32(JR.int32(JR.call(JR.call(JR.get(l_gameConfigurationCentral, :COLLIDE_DAMAGE), :jm_getValue, []), :jm_intValue, []) + JR.call(JR.call(JR.get(l_gameConfigurationCentral, :ATTACK_CHALLENGE_LEVEL), :jm_getValue, []), :jm_intValue, [])) + JR.call(JR.call(JR.get(l_gameConfigurationCentral, :DURABILITY_CHALLENGE_LEVEL), :jm_getValue, []), :jm_intValue, [])) + JR.call(JR.call(JR.get(l_gameConfigurationCentral, :SPEED_CHALLENGE_LEVEL), :jm_getValue, []), :jm_intValue, [])))
        JR.put(this, :COMPETITION_VALUE, (Bitwise.bsr(JR.get(this, :COMPETITION_VALUE), 2)))
    end)
  end


  def jm_getCompetitionValue(this) do
    _ = this
    JR.get(this, :COMPETITION_VALUE)
  end
end


