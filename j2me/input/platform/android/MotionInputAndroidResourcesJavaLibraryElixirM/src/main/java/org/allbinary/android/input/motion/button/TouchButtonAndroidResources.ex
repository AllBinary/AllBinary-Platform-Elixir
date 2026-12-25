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
# package org.allbinary.android.input.motion.button

defmodule TouchButtonAndroidResources do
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
        l_resourceUtil = ResourceUtil.jm_getInstance()
        l_androidResources = AndroidResources.jm_getInstance()
        l_RESOURCE_STRING_ARRAY = JR.afrom([TouchButtonBlankResource.jm_getInstance(), TouchButtonGenericActionResource.jm_getInstance(), TouchButtonStartResource.jm_getInstance(), TouchButtonUpResource.jm_getInstance(), TouchButtonDownResource.jm_getInstance(), TouchButtonTurnLeftResource.jm_getInstance(), TouchButtonTurnRightResource.jm_getInstance(), TouchButtonStrafeLeftResource.jm_getInstance(), TouchButtonStrafeRightResource.jm_getInstance()])
        l_RESOURCE_ARRAY = JR.anew(JR.alength(l_RESOURCE_STRING_ARRAY), 0, "I")
        if (JR.get(CommonButtons.jm_getInstance(), :STANDARD_BUTTON_SIZE) == 128) do
            JR.aset(l_RESOURCE_ARRAY, 0, JR.get(JR.get(l_androidResources, :raw), :touch_button_128_by_128))
            JR.aset(l_RESOURCE_ARRAY, 1, JR.get(JR.get(l_androidResources, :raw), :touch_button_generic_action_128_by_128))
            JR.aset(l_RESOURCE_ARRAY, 2, JR.get(JR.get(l_androidResources, :raw), :touch_button_start_128_by_128))
            JR.aset(l_RESOURCE_ARRAY, 3, JR.get(JR.get(l_androidResources, :raw), :touch_button_up_arrow_128_by_128))
            JR.aset(l_RESOURCE_ARRAY, 4, JR.get(JR.get(l_androidResources, :raw), :touch_button_down_arrow_128_by_128))
            JR.aset(l_RESOURCE_ARRAY, 5, JR.get(JR.get(l_androidResources, :raw), :touch_button_turn_left_arrow_128_by_128))
            JR.aset(l_RESOURCE_ARRAY, 6, JR.get(JR.get(l_androidResources, :raw), :touch_button_turn_right_arrow_128_by_128))
            JR.aset(l_RESOURCE_ARRAY, 7, JR.get(JR.get(l_androidResources, :raw), :touch_button_strafe_left_arrow_128_by_128))
            JR.aset(l_RESOURCE_ARRAY, 8, JR.get(JR.get(l_androidResources, :raw), :touch_button_strafe_right_arrow_128_by_128))
            if JR.call(JR.call(OperatingSystemFactory.jm_getInstance(), :jm_getOperatingSystemInstance, []), :jm_isOverScan, []) do
                JR.call(l_resourceUtil, :jm_addResource, [JR.get(JR.aget(l_RESOURCE_STRING_ARRAY, 2), :HINT), JR.get(JR.get(l_androidResources, :raw), :ouya_o)])
            end
        else
            JR.aset(l_RESOURCE_ARRAY, 0, JR.get(JR.get(l_androidResources, :raw), :touch_button_64_by_64))
            JR.aset(l_RESOURCE_ARRAY, 1, JR.get(JR.get(l_androidResources, :raw), :touch_button_generic_action_64_by_64))
            JR.aset(l_RESOURCE_ARRAY, 2, JR.get(JR.get(l_androidResources, :raw), :touch_button_start_64_by_64))
            JR.aset(l_RESOURCE_ARRAY, 3, JR.get(JR.get(l_androidResources, :raw), :touch_button_up_arrow_64_by_64))
            JR.aset(l_RESOURCE_ARRAY, 4, JR.get(JR.get(l_androidResources, :raw), :touch_button_down_arrow_64_by_64))
            JR.aset(l_RESOURCE_ARRAY, 5, JR.get(JR.get(l_androidResources, :raw), :touch_button_turn_left_arrow_64_by_64))
            JR.aset(l_RESOURCE_ARRAY, 6, JR.get(JR.get(l_androidResources, :raw), :touch_button_turn_right_arrow_64_by_64))
            JR.aset(l_RESOURCE_ARRAY, 7, JR.get(JR.get(l_androidResources, :raw), :touch_button_strafe_left_arrow_64_by_64))
            JR.aset(l_RESOURCE_ARRAY, 8, JR.get(JR.get(l_androidResources, :raw), :touch_button_strafe_right_arrow_64_by_64))
        end
        (jloop_n70489 = fn jloop_n70489, l_index ->
          if (l_index < JR.alength(l_RESOURCE_ARRAY)) do
            JR.call(l_resourceUtil, :jm_addResource, [JR.get(JR.aget(l_RESOURCE_STRING_ARRAY, l_index), :RESOURCE), JR.aget(l_RESOURCE_ARRAY, l_index)])
            jloop_n70489.(jloop_n70489, JR.int32(l_index + 1))
          end
        end
        jloop_n70489.(jloop_n70489, 0))
    end)
  end
end


