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

defmodule BaseImageAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AnimationInterfaceFactoryInterface]
  def jstatic_method?(:jm_createFactoryBase, 5), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInitialScale), do: ScaleProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :animationFactoryImageScaleUtil, nil)
    JR.put(this, :image, nil)
    JR.put(this, :animationBehaviorFactory, nil)
    JR.put(this, :sequenceArray, nil)
    JR.put(this, :animationFactoryInitializationVisitor, nil)
    JR.put(this, :scaleProperties, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :animationFactoryImageScaleUtil, AnimationFactoryImageScaleUtil.jm_getInstance())
        
        
        
        
        JR.rput(this, :scaleProperties, ScaleProperties.jstatic_instance())
    nil
  end


  def jm_createFactoryBase(p_image, p_sequenceArray, p_width, p_height, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) do
    BaseImageAnimationFactory.jnew(p_image, p_sequenceArray, p_width, p_height, 0, 0, p_animationBehaviorFactory)
  end


  def jnew(p_image, p_sequenceArray, p_width, p_height, p_dx, p_dy, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) and is_integer(p_dx) and is_integer(p_dy) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_sequenceArray, p_width, p_height, p_dx, p_dy, p_animationBehaviorFactory)
    this
  end

  def jinit(this, p_image, p_sequenceArray, p_width, p_height, p_dx, p_dy, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) and is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :animationFactoryInitializationVisitor, AnimationFactoryInitializationVisitor.jnew())
        JR.rput(this, :image, p_image)
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :width, p_width)
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :height, p_height)
        JR.rput(this, :animationBehaviorFactory, p_animationBehaviorFactory)
        JR.rput(this, :sequenceArray, p_sequenceArray)
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :dx, p_dx)
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :dy, p_dy)
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    _ = this
    JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [p_instanceId])
  end


  def jm_getImage(this) do
    _ = this
    JR.get(this, :image)
  end


  def jm_getSequenceArray(this) do
    _ = this
    JR.get(this, :sequenceArray)
  end


  def jm_setInitialScale(this, p_scaleProperties) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :scaleProperties, p_scaleProperties)
        if JR.get(JR.get(this, :scaleProperties), :shouldScale) do
            JR.put(JR.get(this, :scaleProperties), :scaleWidth, JR.int32(JR.d2i(((JR.i2f(JR.get(JR.get(this, :animationFactoryInitializationVisitor), :width)) * JR.get(JR.get(this, :scaleProperties), :scaleX))))))
            JR.put(JR.get(this, :scaleProperties), :scaleHeight, JR.int32(JR.d2i(((JR.i2f(JR.get(JR.get(this, :animationFactoryInitializationVisitor), :height)) * JR.get(JR.get(this, :scaleProperties), :scaleY))))))
        else
            nil
        end
    end)
  end


  def jm_getAnimationFactoryInitializationVisitorP(this) do
    _ = this
    JR.get(this, :animationFactoryInitializationVisitor)
  end


  def jm_getScalePropertiesP(this) do
    _ = this
    JR.get(this, :scaleProperties)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonSeps = CommonSeps.jm_getInstance()
        l_commonLabels = CommonLabels.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.scall(JObject, :jm_toString, [this])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonLabels, :HEIGHT_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.get(this, :image), :jm_getHeight, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :animationFactoryInitializationVisitor), :jm_toString, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


