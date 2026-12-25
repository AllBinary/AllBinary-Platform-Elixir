#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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
# package org.allbinary.android.input.motion

defmodule ActivityFractureInputUtilFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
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
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.method(fn ->
      _ = nil
        l_SDK_VERSION = JR.call(AndroidInfoFactory.jm_getInstance(), :jm_getVersion, [])
        if (l_SDK_VERSION <= 4) do
            throw({:jreturn, ActivityFractureUtilAPI1.jm_getInstance()})
        else
            if (l_SDK_VERSION <= 15) do
            throw({:jreturn, ActivityFractureUtilAPI5.jm_getInstance()})
        else
            if (l_SDK_VERSION <= 16) do
            throw({:jreturn, ActivityFractureUtilAPI16.jm_getInstance()})
        else
            throw({:jreturn, ActivityFractureUtilAPI19.jm_getInstance()})
        end
        end
        end
    end)
  end
end


