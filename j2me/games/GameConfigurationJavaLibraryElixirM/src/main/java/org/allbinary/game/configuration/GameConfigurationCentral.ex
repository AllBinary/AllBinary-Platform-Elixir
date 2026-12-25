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

defmodule GameConfigurationCentral do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_load), do: AbeClientInformationInterface
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :SCALE, nil)
    JR.put(this, :ORIENTATION, nil)
    JR.put(this, :SENSOR_UPDATE_RATE, nil)
    JR.put(this, :VIBRATION, nil)
    JR.put(this, :CHALLENGE_LEVEL, nil)
    JR.put(this, :COLLIDE_DAMAGE, nil)
    JR.put(this, :DURABILITY_CHALLENGE_LEVEL, nil)
    JR.put(this, :SPEED_CHALLENGE_LEVEL, nil)
    JR.put(this, :ATTACK_CHALLENGE_LEVEL, nil)
    JR.put(this, :CONTROL_LEVEL, nil)
    JR.put(this, :PLAYER_INPUT_WAIT, nil)
    JR.put(this, :SPEED, nil)
    JR.put(this, :SOUND_VOLUME, nil)
    JR.put(this, :MAX_GAME_OBJECTS, nil)
    JR.put(this, :MAX_LAYERS, nil)
    JR.put(this, :gameControlFidelity, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        JR.put(this, :gameControlFidelity, 36)
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (GameConfigurationCentral.jstatic_SINGLETON() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GameConfigurationCentral.jstatic_set_SINGLETON(GameConfigurationCentral.jnew())
        end
        throw({:jreturn, GameConfigurationCentral.jstatic_SINGLETON()})
    end)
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
      JObject.jinit(this)
      jinitfields(this)
        l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
        JR.rput(this, :SCALE, GameConfiguration.jnew("Scale", JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [2]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [3])))
        JR.rput(this, :ORIENTATION, GameConfiguration.jnew("Orientation", JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [0]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [0]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [8])))
        JR.rput(this, :SENSOR_UPDATE_RATE, GameConfiguration.jnew("Sensor Update Rate", JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [0]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [0]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [3])))
        JR.rput(this, :VIBRATION, GameConfiguration.jnew("Vibration", JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [0]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [0]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [3])))
        JR.rput(this, :CHALLENGE_LEVEL, GameConfiguration.jnew("Global Challenge Level", JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [3]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [1]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [10])))
        JR.rput(this, :COLLIDE_DAMAGE, GameConfiguration.jnew("Collide Damage Challenge Level", JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [3]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [1]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [10])))
        JR.rput(this, :DURABILITY_CHALLENGE_LEVEL, GameConfiguration.jnew("Enemy Durability Challenge Level", JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [3]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [1]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [10])))
        JR.rput(this, :SPEED_CHALLENGE_LEVEL, GameConfiguration.jnew("Enemy Speed Challenge Level", JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [3]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [1]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [10])))
        JR.rput(this, :ATTACK_CHALLENGE_LEVEL, GameConfiguration.jnew("Enemy Attack Challenge Level", JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [3]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [1]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [10])))
        JR.rput(this, :CONTROL_LEVEL, GameConfiguration.jnew("Control Fidelity", JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [5]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [1]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [10])))
        JR.rput(this, :PLAYER_INPUT_WAIT, GameConfiguration.jnew("Input Wait", JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [5]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [1]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [10])))
        JR.rput(this, :SPEED, GameConfiguration.jnew("Game Speed (Device Specific)", JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [5]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [1]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [10])))
        JR.rput(this, :SOUND_VOLUME, GameConfiguration.jnew("Sound Volume", JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [6]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [0]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [10])))
        JR.rput(this, :MAX_GAME_OBJECTS, GameConfiguration.jnew("Max Game Objects", JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [20]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [1]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [50])))
        JR.rput(this, :MAX_LAYERS, GameConfiguration.jnew("Max Layers", JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [20]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [1]), JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [50])))
    end)
  end


  def jm_load(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonStrings = CommonStrings.jm_getInstance()
        try do
            l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
            l_keyValuePersistance = GameConfigurationPersistanceSingleton.jm_getInstance()
            JR.call(l_keyValuePersistance, :jm_clear, [])
            JR.call(l_keyValuePersistance, :jm_loadAll, [p_abeClientInformation])
            l_list = JR.call(l_keyValuePersistance, :jm_getIds, [])
            if (JR.call(l_list, :jm_size, []) > 0) do
                l_hashtable = JR.call(l_keyValuePersistance, :jm_get, [0])
                l_anyType = JR.call(JR.get(this, :SCALE), :jm_getName, [])
                l_value = JR.call(l_hashtable, :jm_get, [l_anyType])
                JR.call(JR.get(this, :SCALE), :jm_setValue, [JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [JR.call(l_value, :jm_intValue, [])])])
            else
                JR.call(JR.get(this, :logUtil), :jm_putF, ["No Game Configuration To Load", this, JR.get(l_commonStrings, :LOAD)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :LOAD), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setGameControlFidelity(this, p_gameControlFidelity) when is_integer(p_gameControlFidelity) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :gameControlFidelity, p_gameControlFidelity)
    end)
  end


  def jm_getGameControlFidelity(this) do
    _ = this
    JR.get(this, :gameControlFidelity)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_commonStrings = CommonSeps.jm_getInstance()
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :SCALE), :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(JR.get(this, :SCALE), :jm_getValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :ORIENTATION), :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(JR.get(this, :ORIENTATION), :jm_getValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :SENSOR_UPDATE_RATE), :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(JR.get(this, :SENSOR_UPDATE_RATE), :jm_getValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :VIBRATION), :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(JR.get(this, :VIBRATION), :jm_getValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :CHALLENGE_LEVEL), :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(JR.get(this, :CHALLENGE_LEVEL), :jm_getValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :COLLIDE_DAMAGE), :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(JR.get(this, :COLLIDE_DAMAGE), :jm_getValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :DURABILITY_CHALLENGE_LEVEL), :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(JR.get(this, :DURABILITY_CHALLENGE_LEVEL), :jm_getValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :SPEED_CHALLENGE_LEVEL), :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(JR.get(this, :SPEED_CHALLENGE_LEVEL), :jm_getValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :ATTACK_CHALLENGE_LEVEL), :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(JR.get(this, :ATTACK_CHALLENGE_LEVEL), :jm_getValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :CONTROL_LEVEL), :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(JR.get(this, :CONTROL_LEVEL), :jm_getValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :SPEED), :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(JR.get(this, :SPEED), :jm_getValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :MAX_GAME_OBJECTS), :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(JR.get(this, :MAX_GAME_OBJECTS), :jm_getValue, []), :jm_intValue, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :COMMA_SEP)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :MAX_LAYERS), :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonStrings, :EQUALS)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(JR.get(this, :MAX_LAYERS), :jm_getValue, []), :jm_intValue, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


