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
# package org.allbinary.input.motion.button

defmodule TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseResourceAnimationInterfaceFactoryInterfaceFactory
  def jstatic_method?(:jm_createFactory, 0), do: true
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


  def jm_createFactory() do
    JR.method(fn ->
      _ = nil
        throw({:jreturn, TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jnew("TouchButton Animations")})
    end)
  end


  def jnew(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name)
    this
  end

  def jinit(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit(this, p_name, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []), JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []), JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jinitfields(this)
    end)
  end


  def jm_init(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_initImageCache, [ImageCacheFactory.jm_getInstance(), p_level])
    end)
  end

  def jm_init(this, a1), do: JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_init, [this, a1])


  def jm_initImageCache(this, p_imageCache, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(this, :jm_isInitialized, []) do
            throw({:jreturn, nil})
        end
        l_portion = 140
        l_loadingString = JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(this, :jm_toString, [])]), :jm_append, [" Loading: "]), :jm_toString, [])
        JR.lset(f, :index, 0)
        l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
        JR.call(l_progressCanvas, :jm_addPortion, [l_portion, l_loadingString, JR.lpostinc(f, :index, 1, :int32)])
        l_touchButtonBlankResource = TouchButtonBlankResource.jm_getInstance()
        l_touchButtonGenericActionResource = TouchButtonGenericActionResource.jm_getInstance()
        l_touchButtonStartResource = TouchButtonStartResource.jm_getInstance()
        l_touchButtonUpResource = TouchButtonUpResource.jm_getInstance()
        l_touchButtonDownResource = TouchButtonDownResource.jm_getInstance()
        l_touchButtonTurnLeftResource = TouchButtonTurnLeftResource.jm_getInstance()
        l_touchButtonTurnRightResource = TouchButtonTurnRightResource.jm_getInstance()
        l_touchButtonStrafeLeftResource = TouchButtonStrafeLeftResource.jm_getInstance()
        l_touchButtonStrafeRightResource = TouchButtonStrafeRightResource.jm_getInstance()
        l_touchButtonBlankResourceImage = JR.call(p_imageCache, :jm_getWithKey, [JR.get(l_touchButtonBlankResource, :RESOURCE)])
        l_touchButtonGenericActionResourceImage = JR.call(p_imageCache, :jm_getWithKey, [JR.get(l_touchButtonGenericActionResource, :RESOURCE)])
        l_touchButtonStartResourceImage = JR.call(p_imageCache, :jm_getWithKey, [JR.get(l_touchButtonStartResource, :RESOURCE)])
        l_touchButtonUpResourceImage = JR.call(p_imageCache, :jm_getWithKey, [JR.get(l_touchButtonUpResource, :RESOURCE)])
        l_touchButtonDownResourceImage = JR.call(p_imageCache, :jm_getWithKey, [JR.get(l_touchButtonDownResource, :RESOURCE)])
        l_touchButtonTurnLeftResourceImage = JR.call(p_imageCache, :jm_getWithKey, [JR.get(l_touchButtonTurnLeftResource, :RESOURCE)])
        l_touchButtonTurnRightResourceImage = JR.call(p_imageCache, :jm_getWithKey, [JR.get(l_touchButtonTurnRightResource, :RESOURCE)])
        l_touchButtonStrafeLeftResourceImage = JR.call(p_imageCache, :jm_getWithKey, [JR.get(l_touchButtonStrafeLeftResource, :RESOURCE)])
        l_touchButtonStrafeRightResourceImage = JR.call(p_imageCache, :jm_getWithKey, [JR.get(l_touchButtonStrafeRightResource, :RESOURCE)])
        l_nullAnimationFactory = NullAnimationFactory.jm_getFactoryInstance()
        if JR.call(JR.call(OperatingSystemFactory.jm_getInstance(), :jm_getOperatingSystemInstance, []), :jm_isOverScan, []) do
            JR.call(p_imageCache, :jm_getWithKey, [JR.get(TouchButtonStartResource.jm_getInstance(), :HINT)])
        end
        JR.call(l_progressCanvas, :jm_addPortion, [l_portion, l_loadingString, JR.lpostinc(f, :index, 1, :int32)])
        l_imageCompleteUtil = ImageCompleteUtil.jm_getInstance()
        JR.call(l_progressCanvas, :jm_addPortion, [l_portion, l_loadingString, JR.lpostinc(f, :index, 1, :int32)])
        JR.call(l_imageCompleteUtil, :jm_waitForImage, [l_touchButtonBlankResourceImage, JR.get(l_touchButtonBlankResource, :RESOURCE)])
        JR.call(this, :jm_add, [JR.get(l_touchButtonBlankResource, :RESOURCE), OneRowSpriteIndexedAnimationFactory.jm_createFactory(l_touchButtonBlankResourceImage, AnimationBehaviorFactory.jm_getInstance())])
        JR.call(this, :jm_add, [JR.get(l_touchButtonBlankResource, :HINT), l_nullAnimationFactory])
        JR.call(l_progressCanvas, :jm_addPortion, [l_portion, l_loadingString, JR.lpostinc(f, :index, 1, :int32)])
        JR.call(l_imageCompleteUtil, :jm_waitForImage, [l_touchButtonGenericActionResourceImage, JR.get(l_touchButtonGenericActionResource, :RESOURCE)])
        JR.call(this, :jm_add, [JR.get(l_touchButtonGenericActionResource, :RESOURCE), OneRowSpriteIndexedAnimationFactory.jm_createFactory(l_touchButtonGenericActionResourceImage, AnimationBehaviorFactory.jm_getInstance())])
        JR.call(this, :jm_add, [JR.get(l_touchButtonGenericActionResource, :HINT), l_nullAnimationFactory])
        JR.call(l_progressCanvas, :jm_addPortion, [l_portion, l_loadingString, JR.lpostinc(f, :index, 1, :int32)])
        JR.call(l_imageCompleteUtil, :jm_waitForImage, [l_touchButtonStartResourceImage, JR.get(l_touchButtonStartResource, :RESOURCE)])
        JR.call(this, :jm_add, [JR.get(l_touchButtonStartResource, :RESOURCE), OneRowSpriteIndexedAnimationFactory.jm_createFactory(l_touchButtonStartResourceImage, AnimationBehaviorFactory.jm_getInstance())])
        JR.call(l_progressCanvas, :jm_addPortion, [l_portion, l_loadingString, JR.lpostinc(f, :index, 1, :int32)])
        JR.call(l_imageCompleteUtil, :jm_waitForImage, [l_touchButtonUpResourceImage, JR.get(l_touchButtonUpResource, :RESOURCE)])
        JR.call(this, :jm_add, [JR.get(l_touchButtonUpResource, :RESOURCE), OneRowSpriteIndexedAnimationFactory.jm_createFactory(l_touchButtonUpResourceImage, AnimationBehaviorFactory.jm_getInstance())])
        JR.call(this, :jm_add, [JR.get(l_touchButtonUpResource, :HINT), l_nullAnimationFactory])
        JR.call(l_progressCanvas, :jm_addPortion, [l_portion, l_loadingString, JR.lpostinc(f, :index, 1, :int32)])
        JR.call(l_imageCompleteUtil, :jm_waitForImage, [l_touchButtonDownResourceImage, JR.get(l_touchButtonDownResource, :RESOURCE)])
        JR.call(this, :jm_add, [JR.get(l_touchButtonDownResource, :RESOURCE), OneRowSpriteIndexedAnimationFactory.jm_createFactory(l_touchButtonDownResourceImage, AnimationBehaviorFactory.jm_getInstance())])
        JR.call(this, :jm_add, [JR.get(l_touchButtonDownResource, :HINT), l_nullAnimationFactory])
        JR.call(l_progressCanvas, :jm_addPortion, [l_portion, l_loadingString, JR.lpostinc(f, :index, 1, :int32)])
        JR.call(l_imageCompleteUtil, :jm_waitForImage, [l_touchButtonTurnLeftResourceImage, JR.get(l_touchButtonTurnLeftResource, :RESOURCE)])
        JR.call(this, :jm_add, [JR.get(l_touchButtonTurnLeftResource, :RESOURCE), OneRowSpriteIndexedAnimationFactory.jm_createFactory(l_touchButtonTurnLeftResourceImage, AnimationBehaviorFactory.jm_getInstance())])
        JR.call(this, :jm_add, [JR.get(l_touchButtonTurnLeftResource, :HINT), l_nullAnimationFactory])
        JR.call(l_progressCanvas, :jm_addPortion, [l_portion, l_loadingString, JR.lpostinc(f, :index, 1, :int32)])
        JR.call(l_imageCompleteUtil, :jm_waitForImage, [l_touchButtonTurnRightResourceImage, JR.get(l_touchButtonTurnRightResource, :RESOURCE)])
        JR.call(this, :jm_add, [JR.get(l_touchButtonTurnRightResource, :RESOURCE), OneRowSpriteIndexedAnimationFactory.jm_createFactory(l_touchButtonTurnRightResourceImage, AnimationBehaviorFactory.jm_getInstance())])
        JR.call(this, :jm_add, [JR.get(l_touchButtonTurnRightResource, :HINT), l_nullAnimationFactory])
        JR.call(l_progressCanvas, :jm_addPortion, [l_portion, l_loadingString, JR.lpostinc(f, :index, 1, :int32)])
        JR.call(l_imageCompleteUtil, :jm_waitForImage, [l_touchButtonStrafeLeftResourceImage, JR.get(l_touchButtonStrafeLeftResource, :RESOURCE)])
        JR.call(this, :jm_add, [JR.get(l_touchButtonStrafeLeftResource, :RESOURCE), OneRowSpriteIndexedAnimationFactory.jm_createFactory(l_touchButtonStrafeLeftResourceImage, AnimationBehaviorFactory.jm_getInstance())])
        JR.call(this, :jm_add, [JR.get(l_touchButtonStrafeLeftResource, :HINT), l_nullAnimationFactory])
        JR.call(l_progressCanvas, :jm_addPortion, [l_portion, l_loadingString, JR.lpostinc(f, :index, 1, :int32)])
        JR.call(l_imageCompleteUtil, :jm_waitForImage, [l_touchButtonStrafeRightResourceImage, JR.get(l_touchButtonStrafeRightResource, :RESOURCE)])
        JR.call(this, :jm_add, [JR.get(l_touchButtonStrafeRightResource, :RESOURCE), OneRowSpriteIndexedAnimationFactory.jm_createFactory(l_touchButtonStrafeRightResourceImage, AnimationBehaviorFactory.jm_getInstance())])
        JR.call(this, :jm_add, [JR.get(l_touchButtonStrafeRightResource, :HINT), l_nullAnimationFactory])
        if JR.call(JR.call(OperatingSystemFactory.jm_getInstance(), :jm_getOperatingSystemInstance, []), :jm_isOverScan, []) do
            l_touchButtonStartHintResource = JR.call(p_imageCache, :jm_getWithKey, [JR.get(TouchButtonStartResource.jm_getInstance(), :HINT)])
            JR.call(this, :jm_add, [JR.get(l_touchButtonStartResource, :HINT), OneRowSpriteIndexedAnimationFactory.jm_createFactory(l_touchButtonStartHintResource, AnimationBehaviorFactory.jm_getInstance())])
        else
            JR.call(this, :jm_add, [JR.get(l_touchButtonStartResource, :HINT), l_nullAnimationFactory])
        end
        JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_init, [this, p_level])
    end)
  end

  def jm_initImageCache(this, a1, a2), do: JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_initImageCache, [this, a1, a2])


  def jm_isLoadingLevel(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_resourceLoadingLevelFactory = ResourceLoadingLevelFactory.jm_getInstance()
        if (p_level == JR.call(JR.get(l_resourceLoadingLevelFactory, :LOAD_TOUCH), :jm_getLevel, [])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_isLoadingLevel, [this, p_level])})
        end
    end)
  end

  def jm_isLoadingLevel(this, a1), do: JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_isLoadingLevel, [this, a1])


  def jm_isFeature(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(Features.jm_getInstance(), :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end
end


