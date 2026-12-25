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

defmodule Features do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addDefault), do: Feature
  def jparam_type(:jm_add), do: Feature
  def jparam_type(:jm_removeDefault), do: Feature
  def jparam_type(:jm_remove), do: Feature
  def jparam_type(:jm_isDefault), do: Feature
  def jparam_type(:jm_isFeature), do: Feature
  def jparam_type(:jm_toggle), do: Feature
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
    JR.put(this, :commonStrings, nil)
    JR.put(this, :list, nil)
    JR.put(this, :defaultList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (Features.jstatic_SINGLETON() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            Features.jstatic_set_SINGLETON(Features.jnew())
        end
        throw({:jreturn, Features.jstatic_SINGLETON()})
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
        JR.rput(this, :list, BasicArrayListD.jnew())
        JR.rput(this, :defaultList, BasicArrayListD.jnew())
        __MODULE__.jm_init(this)
    end)
  end


  def jm_addDefault(this, p_gameFeature) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_add, [p_gameFeature])
        if !JR.call(JR.get(this, :defaultList), :jm_contains, [p_gameFeature]) do
            JR.call(JR.get(this, :defaultList), :jm_add, [p_gameFeature])
        end
    end)
  end


  def jm_add(this, p_gameFeature) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :list), :jm_contains, [p_gameFeature]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START_LABEL)]), :jm_append, [JR.call(p_gameFeature, :jm_toString, [])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :ADD)])
            JR.call(JR.get(this, :list), :jm_add, [p_gameFeature])
            JR.call(GameFeatureEventHandler.jm_getInstance(), :jm_fireEvent, [GameFeatureEvent.jnew(p_gameFeature, JR.call(p_gameFeature, :jm_toString, []))])
        end
    end)
  end


  def jm_removeDefault(this, p_gameFeature) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START_LABEL)]), :jm_append, [JR.call(p_gameFeature, :jm_toString, [])]), :jm_toString, []), this, "removeDefault"])
        JR.call(this, :jm_remove, [p_gameFeature])
        JR.call(JR.get(this, :defaultList), :jm_remove, [p_gameFeature])
    end)
  end


  def jm_remove(this, p_gameFeature) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :list), :jm_contains, [p_gameFeature]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :REMOVE)])
            JR.call(JR.get(this, :list), :jm_remove, [p_gameFeature])
            JR.call(GameFeatureEventHandler.jm_getInstance(), :jm_fireEvent, [GameFeatureEvent.jnew(p_gameFeature, JR.call(p_gameFeature, :jm_toString, []))])
        end
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_gameFeatureFactory = GameFeatureFactory.jm_getInstance()
            l_inputFeatureFactory = InputFeatureFactory.jm_getInstance()
            l_sensorFeatureFactory = SensorFeatureFactory.jm_getInstance()
            l_touchFeatureFactory = TouchFeatureFactory.jm_getInstance()
            JR.call(this, :jm_addDefault, [JR.get(l_gameFeatureFactory, :ARTIFICIAL_INTELLEGENCE_PROCESSOR)])
            JR.call(this, :jm_addDefault, [JR.get(l_gameFeatureFactory, :COLLIDABLE_INTERFACE_LAYER_PROCESSOR)])
            JR.call(this, :jm_addDefault, [JR.get(l_gameFeatureFactory, :GAME_INPUT_LAYER_PROCESSOR)])
            JR.call(this, :jm_addDefault, [JR.get(l_gameFeatureFactory, :TICKABLE_LAYER_PROCESSOR)])
            JR.call(this, :jm_addDefault, [JR.get(l_inputFeatureFactory, :MULTI_KEY_PRESS)])
            JR.call(this, :jm_addDefault, [JR.get(l_inputFeatureFactory, :REMOVE_DUPLICATE_KEY_PRESSES)])
            JR.call(this, :jm_addDefault, [JR.get(l_gameFeatureFactory, :SCREEN_SHAKE)])
            JR.call(this, :jm_addDefault, [JR.get(l_gameFeatureFactory, :POST_IMAGE_LOADING_MODIFICATION)])
            l_operatingSystemInterface = JR.call(OperatingSystemFactory.jm_getInstance(), :jm_getOperatingSystemInstance, [])
            if JR.call(l_operatingSystemInterface, :jm_isOverScan, []) do
                JR.call(this, :jm_addDefault, [JR.get(l_sensorFeatureFactory, :NO_ORIENTATION)])
                JR.call(this, :jm_addDefault, [JR.get(l_touchFeatureFactory, :HIDE_SCREEN_BUTTONS)])
            else
                JR.call(this, :jm_addDefault, [JR.get(l_sensorFeatureFactory, :ORIENTATION_SENSORS)])
                JR.call(this, :jm_addDefault, [JR.get(l_touchFeatureFactory, :AUTO_HIDE_SHOW_SCREEN_BUTTONS)])
            end
            JR.call(this, :jm_addDefault, [JR.get(l_touchFeatureFactory, :TOUCH_ENABLED)])
            JR.call(this, :jm_addDefault, [JR.get(MainFeatureFactory.jm_getInstance(), :FULL_SCREEN)])
            JR.call(this, :jm_addDefault, [JR.get(MainFeatureFactory.jm_getInstance(), :LOAD_ONDEMAND)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :INIT), JR.lget(f, :e))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isDefault(this, p_gameFeature) do
    _ = this
    JR.call(JR.get(this, :defaultList), :jm_contains, [p_gameFeature])
  end


  def jm_isFeature(this, p_gameFeature) do
    _ = this
    JR.call(JR.get(this, :list), :jm_contains, [p_gameFeature])
  end


  def jm_toggle(this, p_gameFeature) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(this, :jm_isFeature, [p_gameFeature]) do
            JR.call(this, :jm_remove, [p_gameFeature])
        else
            JR.call(this, :jm_add, [p_gameFeature])
        end
    end)
  end
end


