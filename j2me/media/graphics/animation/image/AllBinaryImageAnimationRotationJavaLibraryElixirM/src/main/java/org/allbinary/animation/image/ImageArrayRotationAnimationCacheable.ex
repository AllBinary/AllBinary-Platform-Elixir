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
# package org.allbinary.animation.image

defmodule ImageArrayRotationAnimationCacheable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AdjustedImageArrayRotationAnimation
  def jinterfaces(), do: [CacheableInterface]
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


  def jnew(p_anyType, p_animationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_anyType, p_animationBehavior)
    this
  end

  def jinit(this, p_anyType, p_animationBehavior) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AdjustedImageArrayRotationAnimation.jinit(this, JR.call((p_anyType), :jm_getImageArray, []), JR.call((p_anyType), :jm_getAngleInfoP, []), JR.call((p_anyType), :jm_getTotalAngle, []), JR.call((p_anyType), :jm_getDx, []), JR.call((p_anyType), :jm_getDy, []), p_animationBehavior)
        ImageArrayRotationAnimationCacheable.jinitfields(this)
    end)
  end


  def jm_getKey(this) do
    _ = this
    JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)
  end


  def jm_toString(this) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end
end


