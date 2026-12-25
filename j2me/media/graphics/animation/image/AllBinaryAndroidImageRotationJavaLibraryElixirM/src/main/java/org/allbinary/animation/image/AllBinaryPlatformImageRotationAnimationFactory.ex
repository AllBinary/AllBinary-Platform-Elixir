# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.animation.image

defmodule AllBinaryPlatformImageRotationAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryAndroidImageRotationAnimationFactory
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


  def jnew(p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory, p_resizeCanvasForRotation) when is_integer(p_width) and is_integer(p_height) and is_integer(p_angleIncrement) and is_boolean(p_resizeCanvasForRotation) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory, p_resizeCanvasForRotation)
    this
  end

  def jinit(this, p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory, p_resizeCanvasForRotation) when is_integer(p_width) and is_integer(p_height) and is_integer(p_angleIncrement) and is_boolean(p_resizeCanvasForRotation) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryAndroidImageRotationAnimationFactory.jinit(this, p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory, p_resizeCanvasForRotation)
        AllBinaryPlatformImageRotationAnimationFactory.jinitfields(this)
    end)
  end
end


