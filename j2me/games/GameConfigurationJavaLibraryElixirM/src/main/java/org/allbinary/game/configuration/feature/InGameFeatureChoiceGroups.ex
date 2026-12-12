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

defmodule InGameFeatureChoiceGroups do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getExclusiveInstance, 0), do: true
  def jstatic_method?(:jm_getMultipleInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_gameFeatureChoiceGroupsExclusive(), do: JR.static_get(__MODULE__, :gameFeatureChoiceGroupsExclusive, fn -> InGameFeatureChoiceGroups.jnew() end)
  def jstatic_set_gameFeatureChoiceGroupsExclusive(value), do: JR.static_put(__MODULE__, :gameFeatureChoiceGroupsExclusive, value)
def jstatic_gameFeatureChoiceGroupsMultiple(), do: JR.static_get(__MODULE__, :gameFeatureChoiceGroupsMultiple, fn -> InGameFeatureChoiceGroups.jnew() end)
  def jstatic_set_gameFeatureChoiceGroupsMultiple(value), do: JR.static_put(__MODULE__, :gameFeatureChoiceGroupsMultiple, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :hashtable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
    nil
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
        nil
    end)
  end


  def jm_getExclusiveInstance() do
    InGameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsExclusive()
  end


  def jm_getMultipleInstance() do
    InGameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsMultiple()
  end


  def jm_get(this) do
    _ = this
    JR.get(this, :hashtable)
  end


  def jm_add(this, p_name, p_list) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :hashtable), :jm_put, [p_name, p_list])
    end)
  end
end


