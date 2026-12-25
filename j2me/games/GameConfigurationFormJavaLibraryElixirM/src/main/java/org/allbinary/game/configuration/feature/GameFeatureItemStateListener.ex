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

defmodule GameFeatureItemStateListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ItemStateListener]
  def jstatic_method?(:jm_add, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_itemStateChanged), do: MidpItem
  def jparam_type(_), do: nil

def jstatic_toggleList(), do: JR.static_get(__MODULE__, :toggleList, fn -> nil end)
  def jstatic_set_toggleList(value), do: JR.static_put(__MODULE__, :toggleList, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :toggleList, fn -> jstatic_set_toggleList(BasicArrayListD.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :gameOptionsForm, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_gameOptionsForm) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameOptionsForm)
    this
  end

  def jinit(this, p_gameOptionsForm) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :gameOptionsForm, p_gameOptionsForm)
        l_gameFeatureFactory = GameFeatureFactory.jm_getInstance()
        GameFeatureItemStateListener.jm_add(JR.get(l_gameFeatureFactory, :ARTIFICIAL_INTELLEGENCE_PROCESSOR))
        GameFeatureItemStateListener.jm_add(JR.get(l_gameFeatureFactory, :COLLIDABLE_INTERFACE_LAYER_PROCESSOR))
        GameFeatureItemStateListener.jm_add(JR.get(l_gameFeatureFactory, :DAMAGE_FLOATERS))
        GameFeatureItemStateListener.jm_add(JR.get(l_gameFeatureFactory, :DROPPED_ITEMS))
        GameFeatureItemStateListener.jm_add(JR.get(l_gameFeatureFactory, :GAME_INPUT_LAYER_PROCESSOR))
        GameFeatureItemStateListener.jm_add(JR.get(l_gameFeatureFactory, :HEALTH_BARS))
        GameFeatureItemStateListener.jm_add(JR.get(l_gameFeatureFactory, :SOUND))
        GameFeatureItemStateListener.jm_add(JR.get(l_gameFeatureFactory, :TICKABLE_LAYER_PROCESSOR))
    end)
  end


  def jm_add(p_gameFeature) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if !JR.call(GameFeatureItemStateListener.jstatic_toggleList(), :jm_contains, [p_gameFeature]) do
            JR.call(GameFeatureItemStateListener.jstatic_toggleList(), :jm_add, [p_gameFeature])
        end
    end)
  end


  def jm_itemStateChanged(this, p_item) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_itemLabel = JR.call(p_item, :jm_getLabel, [])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :ITEM_LABEL)]), :jm_append, [l_itemLabel]), :jm_toString, []), this, "itemStateChanged"])
            if JR.instance_of(p_item, GameConfigurationGauge) do
                JR.call(GameConfigurationUtil.jm_getInstance(), :jm_change, [JR.get(this, :gameOptionsForm), p_item])
            else
                if JR.instance_of(p_item, ChoiceGroup) do
                l_gameFeatureUtil = GameFeatureUtil.jm_getInstance()
                if JR.call(l_gameFeatureUtil, :jm_isExclusive, [l_itemLabel]) do
                    JR.call(l_gameFeatureUtil, :jm_updateExclusiveForChoiceGroup, [p_item])
                else
                    JR.call(l_gameFeatureUtil, :jm_updateMultiple, [p_item])
                end
            end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "itemStateChanged", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


