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

defmodule InGameFeatures do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Init
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end

  def jinit(this) do
    Init.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_LABEL = "Screen Buttons"
        l_orientationData = OrientationData.jm_getInstance()
        l_exclusiveOrientationSensorVector = JR.call(JR.call(GameFeatureChoiceGroups.jm_getExclusiveInstance(), :jm_get, []), :jm_get, [JR.get(l_orientationData, :ORIENTATION_SENSOR_INPUT)])
        l_inGameFeatureChoiceGroups = InGameFeatureChoiceGroups.jm_getExclusiveInstance()
        if (l_exclusiveOrientationSensorVector != nil) do
            l_inGameExclusiveOrientationSensorVectorCanBeNull = JR.call(JR.call(l_inGameFeatureChoiceGroups, :jm_get, []), :jm_get, [JR.get(l_orientationData, :ORIENTATION_SENSOR_INPUT)])
            if (l_inGameExclusiveOrientationSensorVectorCanBeNull == nil) do
                __MODULE__.jm_addToInGameMenu(this)
            else
                l_inGameExclusiveOrientationSensorVector = l_inGameExclusiveOrientationSensorVectorCanBeNull
                if (JR.call(l_inGameExclusiveOrientationSensorVector, :jm_size, []) == 0) do
                    __MODULE__.jm_addToInGameMenu(this)
                end
            end
        end
        l_features = Features.jm_getInstance()
        if ((JR.call(l_features, :jm_isFeature, [JR.get(TouchFeatureFactory.jm_getInstance(), :SHOW_SCREEN_BUTTONS)]) || JR.call(l_features, :jm_isFeature, [JR.get(TouchFeatureFactory.jm_getInstance(), :AUTO_HIDE_SHOW_SCREEN_BUTTONS)])) || JR.call(l_features, :jm_isFeature, [JR.get(TouchFeatureFactory.jm_getInstance(), :HIDE_SCREEN_BUTTONS)])) do
            l_exclusiveScreenButtonsVector = BasicArrayListD.jnew()
            l_touchFeatureFactory = TouchFeatureFactory.jm_getInstance()
            JR.call(l_exclusiveScreenButtonsVector, :jm_add, [JR.get(l_touchFeatureFactory, :AUTO_HIDE_SHOW_SCREEN_BUTTONS)])
            JR.call(l_exclusiveScreenButtonsVector, :jm_add, [JR.get(l_touchFeatureFactory, :SHOW_SCREEN_BUTTONS)])
            JR.call(l_exclusiveScreenButtonsVector, :jm_add, [JR.get(l_touchFeatureFactory, :HIDE_SCREEN_BUTTONS)])
            JR.call(l_inGameFeatureChoiceGroups, :jm_add, [l_LABEL, l_exclusiveScreenButtonsVector])
        end
    end)
  end


  def jm_addToInGameMenu(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_orientationData = OrientationData.jm_getInstance()
        l_inGameExclusiveOrientationSensorVector = BasicArrayListD.jnew()
        JR.call(l_inGameExclusiveOrientationSensorVector, :jm_add, [JR.get(SensorFeatureFactory.jm_getInstance(), :ORIENTATION_SENSORS)])
        JR.call(l_inGameExclusiveOrientationSensorVector, :jm_add, [JR.get(SensorFeatureFactory.jm_getInstance(), :NO_ORIENTATION)])
        JR.call(InGameFeatureChoiceGroups.jm_getExclusiveInstance(), :jm_add, [JR.get(l_orientationData, :ORIENTATION_SENSOR_INPUT), l_inGameExclusiveOrientationSensorVector])
    end)
  end


  def jm_isAny(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_features = Features.jm_getInstance()
        l_touchFeatureFactory = TouchFeatureFactory.jm_getInstance()
        if ((JR.call(l_features, :jm_isFeature, [JR.get(l_touchFeatureFactory, :SHOW_SCREEN_BUTTONS)]) || JR.call(l_features, :jm_isFeature, [JR.get(l_touchFeatureFactory, :AUTO_HIDE_SHOW_SCREEN_BUTTONS)])) || JR.call(l_features, :jm_isFeature, [JR.get(l_touchFeatureFactory, :HIDE_SCREEN_BUTTONS)])) do
            throw({:jreturn, true})
        end
        l_exclusiveOrientationSensorVector = JR.call(JR.call(GameFeatureChoiceGroups.jm_getExclusiveInstance(), :jm_get, []), :jm_get, [JR.get(OrientationData.jm_getInstance(), :ORIENTATION_SENSOR_INPUT)])
        if (l_exclusiveOrientationSensorVector != nil) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end


