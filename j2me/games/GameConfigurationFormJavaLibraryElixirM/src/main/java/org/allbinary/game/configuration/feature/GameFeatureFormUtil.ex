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
# package org.allbinary.game.configuration.feature

defmodule GameFeatureFormUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setDefault), do: CommandForm
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GameFeatureFormUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :meUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :meUtil, MIDPUtil.jm_getInstance())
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
    GameFeatureFormUtil.jstatic_instance()
  end


  def jm_getChoiceGroup(this, p_hashtable, p_name, p_option) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_option) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringMaker = StringMaker.jnew()
        l_choiceGroup = ChoiceGroup.jnew(p_name, p_option, JR.call(StringUtil.jm_getInstance(), :jm_getArrayInstance, []), NullImage.jstatic_NULL_IMAGE_ARRAY())
        l_list = JR.call(p_hashtable, :jm_get, [p_name])
        l_features = Features.jm_getInstance()
        l_ADD_CHOICE = ": Adding Choice: "
        l_GET_CHOICE_GROUP = "getChoiceGroup"
        l_size = JR.call(l_list, :jm_size, [])
        (jloop_n80961 = fn jloop_n80961, l_index ->
          if (l_index < l_size) do
            l_gameFeature = JR.aget(JR.get(l_list, :objectArray), l_index)
            JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [p_name]), :jm_append, [l_ADD_CHOICE]), :jm_append, [JR.call(l_gameFeature, :jm_toString, [])]), :jm_toString, []), this, l_GET_CHOICE_GROUP])
            JR.call(l_choiceGroup, :jm_append, [JR.call(l_gameFeature, :jm_toString, []), NullImage.jstatic_NULL_IMAGE()])
            if JR.call(l_features, :jm_isFeature, [l_gameFeature]) do
                JR.call(l_choiceGroup, :jm_setSelectedIndex, [l_index, true])
            end
            jloop_n80961.(jloop_n80961, JR.int32(l_index + 1))
          end
        end
        jloop_n80961.(jloop_n80961, 0))
        throw({:jreturn, l_choiceGroup})
    end)
  end


  def jm_addChoiceGroup(this, p_form, p_hashtable, p_option) when is_integer(p_option) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringMaker = StringMaker.jnew()
        l_ADDING_CHOICE_GROUP = "Adding Choice Group: "
        l_ADD_CHOICE_GROUP = "addChoiceGroup"
        l_size = JR.call(p_hashtable, :jm_size, [])
        l_objectArray = JR.call(HashtableUtil.jm_getInstance(), :jm_getKeysAsArray, [p_hashtable])
        JR.lset(f, :name, nil)
        (jloop_n81778 = fn jloop_n81778, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :name, JR.aget(l_objectArray, l_index))
            JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [l_ADDING_CHOICE_GROUP]), :jm_append, [JR.lget(f, :name)]), :jm_toString, []), this, l_ADD_CHOICE_GROUP])
            JR.call(JR.get(this, :meUtil), :jm_appendItem, [p_form, JR.call(this, :jm_getChoiceGroup, [p_hashtable, JR.lget(f, :name), p_option])])
            jloop_n81778.(jloop_n81778, JR.int32(l_index + 1))
          end
        end
        jloop_n81778.(jloop_n81778, 0))
    end)
  end


  def jm_setDefault(this, p_form) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(p_form, :jm_size, [])
        (jloop_n82268 = fn jloop_n82268, l_index ->
          if (l_index < l_size) do
            l_item = JR.call(p_form, :jm_get, [l_index])
            if JR.instance_of(l_item, GameConfigurationGauge) do
                JR.call(GameConfigurationUtil.jm_getInstance(), :jm_setDefault, [l_item])
            else
                if JR.instance_of(l_item, ChoiceGroup) do
                JR.call(GameFeatureUtil.jm_getInstance(), :jm_setDefault, [l_item])
            end
            end
            jloop_n82268.(jloop_n82268, JR.int32(l_index + 1))
          end
        end
        jloop_n82268.(jloop_n82268, 0))
    end)
  end
end


