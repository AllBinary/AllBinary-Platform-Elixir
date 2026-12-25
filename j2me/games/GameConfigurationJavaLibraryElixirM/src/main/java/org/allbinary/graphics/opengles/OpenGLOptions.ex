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
# package org.allbinary.graphics.opengles

defmodule OpenGLOptions do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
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


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_openGLFeatureFactory = OpenGLFeatureFactory.jm_getInstance()
        if JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_OPTIONS)]) do
            l_openGLMultipleList = BasicArrayListD.jnew()
            JR.call(l_openGLMultipleList, :jm_add, [JR.get(l_openGLFeatureFactory, :OPENGL)])
            JR.call(GameFeatureChoiceGroups.jm_getMultipleInstance(), :jm_add, ["OpenGL (Complete Restart)", l_openGLMultipleList])
            l_openGLVersionSelectorMultipleList = BasicArrayListD.jnew()
            JR.call(l_openGLVersionSelectorMultipleList, :jm_add, [JR.get(l_openGLFeatureFactory, :OPENGL_AUTO_SELECT)])
            JR.call(l_openGLVersionSelectorMultipleList, :jm_add, [JR.get(l_openGLFeatureFactory, :OPENGL_MINIMUM)])
            JR.call(GameFeatureChoiceGroups.jm_getExclusiveInstance(), :jm_add, ["OpenGL Version Selector", l_openGLVersionSelectorMultipleList])
            l_openGLImageColorMultipleList = BasicArrayListD.jnew()
            JR.call(l_openGLImageColorMultipleList, :jm_add, [JR.get(l_openGLFeatureFactory, :IMAGE_COLOR_DEPTH_4444)])
            JR.call(l_openGLImageColorMultipleList, :jm_add, [JR.get(l_openGLFeatureFactory, :IMAGE_COLOR_DEPTH_8888)])
            JR.call(GameFeatureChoiceGroups.jm_getExclusiveInstance(), :jm_add, ["OpenGL Image Color RGBA", l_openGLImageColorMultipleList])
        end
    end)
  end
end


