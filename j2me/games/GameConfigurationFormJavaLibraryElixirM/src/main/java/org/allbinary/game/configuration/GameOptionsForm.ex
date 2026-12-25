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

defmodule GameOptionsForm do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CommandForm
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_closeClientInformation), do: AbeClientInformationInterface
  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(:jm_save), do: AbeClientInformationInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :meUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :meUtil, MIDPUtil.jm_getInstance())
    nil
  end


  def jnew(p_commandListener, p_title, p_backgrounBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_commandListener, p_title, p_backgrounBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_commandListener, p_title, p_backgrounBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CommandForm.jinit(this, p_commandListener, p_title, p_backgrounBasicColor, p_foregroundBasicColor)
        GameOptionsForm.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        __MODULE__.jm_addConfiguration(this)
        l_gameFeatureFormUtil = GameFeatureFormUtil.jm_getInstance()
        JR.call(l_gameFeatureFormUtil, :jm_addChoiceGroup, [this, JR.call(GameFeatureChoiceGroups.jm_getExclusiveInstance(), :jm_get, []), Choice.jstatic_EXCLUSIVE()])
        JR.call(l_gameFeatureFormUtil, :jm_addChoiceGroup, [this, JR.call(GameFeatureChoiceGroups.jm_getMultipleInstance(), :jm_get, []), Choice.jstatic_MULTIPLE()])
        JR.call(this, :jm_initCommands, [p_commandListener])
        JR.call(this, :jm_setItemStateListener, [GameFeatureItemStateListener.jnew(this)])
        __MODULE__.jm_addTextFieldsIfSimulated(this)
    end)
  end


  def jm_closeClientInformation(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(CommandForm, :jm_close, [this])
        JR.call(this, :jm_save, [p_abeClientInformation])
    end)
  end


  def jm_addTextFieldsIfSimulated(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_key = JR.get(OrientationData.jm_getInstance(), :ORIENTATION_SENSOR_INPUT)
        l_hashtable = JR.call(GameFeatureChoiceGroups.jm_getExclusiveInstance(), :jm_get, [])
        if (l_hashtable != nil) do
            l_listCanBeNull = JR.call(l_hashtable, :jm_get, [l_key])
            if (l_listCanBeNull != nil) do
                l_list = l_listCanBeNull
                if JR.call(l_list, :jm_contains, [JR.get(SensorFeatureFactory.jm_getInstance(), :SIMULATED_ORIENTATION_SENSORS)]) do
                    __MODULE__.jm_addTextFields(this)
                end
            end
        end
    end)
  end


  def jm_addTextFields(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_hashtable = GameConfigurationTextInput.jm_getHashtable()
        l_size = JR.call(l_hashtable, :jm_size, [])
        l_objectArray = JR.call(HashtableUtil.jm_getInstance(), :jm_getKeysAsArray, [l_hashtable])
        JR.lset(f, :gameConfigurationTextInput, nil)
        JR.lset(f, :textField, nil)
        (jloop_n83335 = fn jloop_n83335, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :gameConfigurationTextInput, JR.call(l_hashtable, :jm_get, [JR.aget(l_objectArray, l_index)]))
            JR.lset(f, :textField, TextField.jnew(JR.call(JR.lget(f, :gameConfigurationTextInput), :jm_getLabel, []), JR.call(JR.lget(f, :gameConfigurationTextInput), :jm_getText, []), 30, TextField.jstatic_ANY()))
            JR.call(JR.get(this, :meUtil), :jm_appendItem, [this, JR.lget(f, :textField)])
            jloop_n83335.(jloop_n83335, JR.int32(l_index + 1))
          end
        end
        jloop_n83335.(jloop_n83335, 0))
    end)
  end


  def jm_addConfiguration(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_METHOD_NAME = "addConfiguration"
        l_NAME = "Name: "
        l_list = JR.call(GameConfigurationSingleton.jm_getInstance(), :jm_getOptionsBasicArrayList, [])
        l_GAUGE_CHANGE = JR.get(MyCommandsFactory.jm_getInstance(), :GAUGE_CHANGE)
        l_stringMaker = StringMaker.jnew()
        l_size = JR.call(l_list, :jm_size, [])
        JR.lset(f, :gameConfiguration, nil)
        JR.lset(f, :gauge, nil)
        (jloop_n83973 = fn jloop_n83973, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :gameConfiguration, JR.aget(JR.get(l_list, :objectArray), l_index))
            JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [l_NAME]), :jm_append, [JR.call(JR.lget(f, :gameConfiguration), :jm_toString, [])]), :jm_toString, []), this, l_METHOD_NAME])
            JR.lset(f, :gauge, GameConfigurationGauge.jnew(JR.lget(f, :gameConfiguration)))
            JR.call(JR.lget(f, :gauge), :jm_setDefaultCommand, [l_GAUGE_CHANGE])
            JR.call(JR.lget(f, :gauge), :jm_setItemCommandListener, [GameFeatureItemCommandListener.jnew(this)])
            JR.call(JR.get(this, :meUtil), :jm_appendItem, [this, JR.lget(f, :gauge)])
            jloop_n83973.(jloop_n83973, JR.int32(l_index + 1))
          end
        end
        jloop_n83973.(jloop_n83973, 0))
    end)
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameCommandsFactory = GameCommandsFactory.jm_getInstance()
        JR.call(this, :jm_removeAllCommands, [])
        JR.call(this, :jm_addCommand, [JR.get(l_gameCommandsFactory, :CLOSE_OPTIONS)])
        JR.call(this, :jm_addCommand, [JR.get(l_gameCommandsFactory, :DEFAULT_OPTIONS)])
        JR.call(this, :jm_setCommandListener, [p_cmdListener])
    end)
  end


  def jm_save(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.call(this, :jm_size, [])
        JR.lset(f, :item, nil)
        (jloop_n84715 = fn jloop_n84715, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :item, JR.call(this, :jm_get, [l_index]))
            if JR.instance_of(JR.lget(f, :item), GameConfigurationGauge) do
                JR.call(GameConfigurationUtil.jm_getInstance(), :jm_update, [JR.lget(f, :item)])
            else
                if JR.instance_of(JR.lget(f, :item), TextField) do
                GameConfigurationTextInput.jm_update(JR.lget(f, :item))
            end
            end
            jloop_n84715.(jloop_n84715, JR.int32(l_index + 1))
          end
        end
        jloop_n84715.(jloop_n84715, 0))
        JR.call(GameConfigurationUtil.jm_getInstance(), :jm_updateCompetitionValue, [])
        l_hashtable = JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, [])
        l_SCALE = JR.get(GameConfigurationCentral.jm_getInstance(), :SCALE)
        JR.call(l_hashtable, :jm_put, [JR.call(l_SCALE, :jm_getName, []), JR.str(JR.call(JR.call(l_SCALE, :jm_getValue, []), :jm_intValue, []))])
        l_keyValuePersistance = GameConfigurationPersistanceSingleton.jm_getInstance()
        JR.call(l_keyValuePersistance, :jm_clear, [])
        JR.call(l_keyValuePersistance, :jm_loadAll, [p_abeClientInformation])
        l_list = JR.call(l_keyValuePersistance, :jm_getIds, [])
        JR.call(l_keyValuePersistance, :jm_save, [p_abeClientInformation, l_hashtable])
        l_size2 = JR.call(l_list, :jm_size, [])
        JR.lset(f, :integer, nil)
        (jloop_n85492 = fn jloop_n85492, l_index ->
          if (l_index < l_size2) do
            JR.lset(f, :integer, JR.aget(JR.get(l_list, :objectArray), l_index))
            JR.call(l_keyValuePersistance, :jm_delete, [p_abeClientInformation, JR.call(JR.lget(f, :integer), :jm_intValue, [])])
            jloop_n85492.(jloop_n85492, JR.int32(l_index + 1))
          end
        end
        jloop_n85492.(jloop_n85492, 0))
    end)
  end
end


