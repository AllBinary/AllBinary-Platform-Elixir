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

defmodule GameFeatureUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setDefault), do: ChoiceGroup
  def jparam_type(:jm_updateMultiple), do: ChoiceGroup
  def jparam_type(:jm_updateExclusiveForChoiceGroup), do: ChoiceGroup
  def jparam_type(:jm_isExclusive), do: String
  def jparam_type(:jm_updateExclusive), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GameFeatureUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :enumerationUtil, nil)
    JR.put(this, :ON_GAME_FEATURE_CHANGE, nil)
    JR.put(this, :GAME_FEATURE_CHANGED, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :enumerationUtil, EnumerationUtil.jm_getInstance())
        JR.rput(this, :ON_GAME_FEATURE_CHANGE, "onGameFeatureChange")
        JR.rput(this, :GAME_FEATURE_CHANGED, "Game Feature Changed: ")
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
    GameFeatureUtil.jstatic_instance()
  end


  def jm_setDefault(this, p_choiceGroup) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_METHOD_NAME = "setDefault"
        l_SELECTED_ARRAY_RETURN = "selectedArray_return["
        l_SELECTED_SEP = "] = "
        l_selectedArray_return = JR.anew(JR.call(p_choiceGroup, :jm_size, []), false, "Z")
        l_total = JR.call(p_choiceGroup, :jm_getSelectedFlags, [l_selectedArray_return])
        JR.call(l_stringBuffer, :jm_append, ["Multiple Total Choices: "])
        JR.call(l_stringBuffer, :jm_appendint, [l_total])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, l_METHOD_NAME])
        l_features = Features.jm_getInstance()
        (jloop_n75407 = fn jloop_n75407, l_index ->
          if (l_index < JR.alength(l_selectedArray_return)) do
            l_isSelected = JR.aget(l_selectedArray_return, l_index)
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, [l_SELECTED_ARRAY_RETURN])
            JR.call(l_stringBuffer, :jm_appendint, [l_index])
            JR.call(l_stringBuffer, :jm_append, [l_SELECTED_SEP])
            JR.call(l_stringBuffer, :jm_appendboolean, [l_isSelected])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, l_METHOD_NAME])
            l_selectedChoiceLabel = JR.call(p_choiceGroup, :jm_getString, [l_index])
            l_gameFeature = Feature.jm_getInstance(l_selectedChoiceLabel)
            if JR.call(l_features, :jm_isDefault, [l_gameFeature]) do
                JR.call(l_features, :jm_add, [l_gameFeature])
                JR.call(p_choiceGroup, :jm_setSelectedIndex, [l_index, true])
            else
                JR.call(l_features, :jm_remove, [l_gameFeature])
                JR.call(p_choiceGroup, :jm_setSelectedIndex, [l_index, false])
            end
            jloop_n75407.(jloop_n75407, JR.int32(l_index + 1))
          end
        end
        jloop_n75407.(jloop_n75407, 0))
    end)
  end


  def jm_updateMultiple(this, p_choiceGroup) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_METHOD_NAME = "updateMultiple"
        l_SELECTED_ARRAY_RETURN = "selectedArray_return["
        l_SELECTED_SEP = "] = "
        l_selectedArray_return = JR.anew(JR.call(p_choiceGroup, :jm_size, []), false, "Z")
        l_total = JR.call(p_choiceGroup, :jm_getSelectedFlags, [l_selectedArray_return])
        JR.call(l_stringBuffer, :jm_append, ["Multiple Total Choices: "])
        JR.call(l_stringBuffer, :jm_appendint, [l_total])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, l_METHOD_NAME])
        l_features = Features.jm_getInstance()
        (jloop_n76509 = fn jloop_n76509, l_index ->
          if (l_index < JR.alength(l_selectedArray_return)) do
            l_isSelected = JR.aget(l_selectedArray_return, l_index)
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, [l_SELECTED_ARRAY_RETURN])
            JR.call(l_stringBuffer, :jm_appendint, [l_index])
            JR.call(l_stringBuffer, :jm_append, [l_SELECTED_SEP])
            JR.call(l_stringBuffer, :jm_appendboolean, [l_isSelected])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, l_METHOD_NAME])
            l_selectedChoiceLabel = JR.call(p_choiceGroup, :jm_getString, [l_index])
            l_gameFeature = Feature.jm_getInstance(l_selectedChoiceLabel)
            if (!l_isSelected && JR.call(l_features, :jm_isFeature, [l_gameFeature])) do
                JR.call(l_features, :jm_remove, [l_gameFeature])
            else
                if (l_isSelected && !JR.call(l_features, :jm_isFeature, [l_gameFeature])) do
                JR.call(l_features, :jm_add, [l_gameFeature])
            end
            end
            jloop_n76509.(jloop_n76509, JR.int32(l_index + 1))
          end
        end
        jloop_n76509.(jloop_n76509, 0))
    end)
  end


  def jm_updateExclusiveForChoiceGroup(this, p_choiceGroup) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_METHOD_NAME = "updateExclusive"
        l_SELECTED_ARRAY_RETURN = "selectedArray_return["
        l_SELECTED_SEP = "] = "
        l_selectedArray_return = JR.anew(JR.call(p_choiceGroup, :jm_size, []), false, "Z")
        l_total = JR.call(p_choiceGroup, :jm_getSelectedFlags, [l_selectedArray_return])
        JR.call(l_stringBuffer, :jm_append, ["Exclusive Total Choices: 1=="])
        JR.call(l_stringBuffer, :jm_appendint, [l_total])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, l_METHOD_NAME])
        (jloop_n77565 = fn jloop_n77565, l_index ->
          if (l_index < JR.alength(l_selectedArray_return)) do
            l_isSelected = JR.aget(l_selectedArray_return, l_index)
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, [l_SELECTED_ARRAY_RETURN])
            JR.call(l_stringBuffer, :jm_appendint, [l_index])
            JR.call(l_stringBuffer, :jm_append, [l_SELECTED_SEP])
            JR.call(l_stringBuffer, :jm_appendboolean, [l_isSelected])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, l_METHOD_NAME])
            if l_isSelected do
                l_selectedChoiceLabel = JR.call(p_choiceGroup, :jm_getString, [l_index])
                __MODULE__.jm_updateExclusive(this, l_selectedChoiceLabel)
            end
            jloop_n77565.(jloop_n77565, JR.int32(l_index + 1))
          end
        end
        jloop_n77565.(jloop_n77565, 0))
    end)
  end


  def jm_isExclusive(this, p_itemLabel) when (is_binary(p_itemLabel) or is_nil(p_itemLabel)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_enumeration = JR.call(JR.call(GameFeatureChoiceGroups.jm_getExclusiveInstance(), :jm_get, []), :jm_keys, [])
        JR.lset(f, :name, nil)
        JR.jwhile(fn -> JR.call(JR.get(this, :enumerationUtil), :jm_hasMoreElements, [l_enumeration]) end, fn ->
            JR.lset(f, :name, JR.call(JR.get(this, :enumerationUtil), :jm_nextElement, [l_enumeration]))
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [p_itemLabel, JR.lget(f, :name)]) == 0) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_updateExclusive(this, p_selectedChoiceLabel) when (is_binary(p_selectedChoiceLabel) or is_nil(p_selectedChoiceLabel)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :ITEM_LABEL)]), :jm_append, [p_selectedChoiceLabel]), :jm_toString, []), this, "updateExclusive"])
        l_gameFeature = Feature.jm_getInstance(p_selectedChoiceLabel)
        l_hashtable = JR.call(GameFeatureChoiceGroups.jm_getExclusiveInstance(), :jm_get, [])
        l_objectArray = JR.call(HashtableUtil.jm_getInstance(), :jm_getKeysAsArray, [l_hashtable])
        JR.lset(f, :basicArrayList, nil)
        JR.lset(f, :anyType, nil)
        l_size = JR.alength(l_objectArray)
        (jloop_n78790 = fn jloop_n78790, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :anyType, JR.aget(l_objectArray, l_index))
            JR.lset(f, :basicArrayList, JR.call(l_hashtable, :jm_get, [JR.lget(f, :anyType)]))
            JR.call(this, :jm_updateExclusiveList, [l_gameFeature, JR.lget(f, :basicArrayList)])
            jloop_n78790.(jloop_n78790, JR.int32(l_index + 1))
          end
        end
        jloop_n78790.(jloop_n78790, 0))
    end)
  end


  def jm_updateExclusiveList(this, p_gameFeature, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_list, :jm_contains, [p_gameFeature]) do
            l_features = Features.jm_getInstance()
            l_addIndex = JR.call(p_list, :jm_indexOf, [p_gameFeature])
            l_size = JR.call(p_list, :jm_size, [])
            (jloop_n79233 = fn jloop_n79233, l_index ->
              if (l_index < l_size) do
                if (l_addIndex != l_index) do
                    JR.call(l_features, :jm_remove, [JR.aget(JR.get(p_list, :objectArray), l_index)])
                else
                    JR.call(l_features, :jm_add, [JR.aget(JR.get(p_list, :objectArray), l_index)])
                end
                jloop_n79233.(jloop_n79233, JR.int32(l_index + 1))
              end
            end
            jloop_n79233.(jloop_n79233, 0))
        end
    end)
  end
end


