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
# package org.allbinary.animation.resource

defmodule BaseResourceAnimationInterfaceFactoryInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [FeatureResourceAnimationInterfaceFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getBasicAnimationInterfaceFactoryInstance), do: String
  def jparam_type(:jm_getRectangle), do: String
  def jparam_type(:jm_getRectangleArrayOfArrays), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :hashtable, nil)
    JR.put(this, :rectangleHashtable, nil)
    JR.put(this, :rectangleArrayOfArraysHashtable, nil)
    JR.put(this, :name, nil)
    JR.put(this, :initialized, false)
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


  def jnew(p_name, p_hashtable, p_rectangleHashtable, p_rectangleArrayHashtable) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_hashtable, p_rectangleHashtable, p_rectangleArrayHashtable)
    this
  end

  def jinit(this, p_name, p_hashtable, p_rectangleHashtable, p_rectangleArrayHashtable) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :hashtable, p_hashtable)
        JR.rput(this, :rectangleHashtable, p_rectangleHashtable)
        JR.rput(this, :rectangleArrayOfArraysHashtable, p_rectangleArrayHashtable)
        JR.rput(this, :name, p_name)
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_init(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Available List of Animations: "]), :jm_append, [JR.call(JR.get(this, :hashtable), :jm_toString, [])]), :jm_toString, []), this, JR.get(l_commonStrings, :INIT)])
        JR.call(this, :jm_setInitialized, [true])
    end)
  end


  def jm_initImageCache(this, p_imageCache, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_add(this, p_resource, p_animationInterfaceFactoryInterface) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :hashtable), :jm_containsKey, [p_resource]) do
            throw({:jexception, JR.exception("Exception", JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Resource Already Created: "]), :jm_append, [p_resource]), :jm_toString, []))})
        end
        JR.call(JR.get(this, :hashtable), :jm_put, [p_resource, p_animationInterfaceFactoryInterface])
    end)
  end


  def jm_getBasicAnimationInterfaceFactoryInstance(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_basicAnimationInterfaceFactoryInterfaceCanBeNull = JR.call(JR.get(this, :hashtable), :jm_get, [p_resource])
        if (l_basicAnimationInterfaceFactoryInterfaceCanBeNull == nil) do
            throw({:jreturn, NullAnimationFactory.jstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY()})
        end
        throw({:jreturn, l_basicAnimationInterfaceFactoryInterfaceCanBeNull})
    end)
  end


  def jm_getRectangle(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_rectangleCanBeNull = JR.call(JR.get(this, :rectangleHashtable), :jm_get, [p_resource])
        if (l_rectangleCanBeNull == nil) do
            throw({:jreturn, RectangleFactory.jstatic_SINGLETON()})
        end
        throw({:jreturn, l_rectangleCanBeNull})
    end)
  end


  def jm_addRectangle(this, p_resource, p_rectangle) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :rectangleHashtable), :jm_put, [p_resource, p_rectangle])
    end)
  end


  def jm_getRectangleArrayOfArrays(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_valueCanBeNull = JR.call(JR.get(this, :rectangleArrayOfArraysHashtable), :jm_get, [p_resource])
        if (l_valueCanBeNull != nil) do
            l_rectangleArrayOfArrays = l_valueCanBeNull
            throw({:jreturn, l_rectangleArrayOfArrays})
        else
            throw({:jreturn, RectangleFactory.jstatic_ARRAY_OF_ARRAYS()})
        end
    end)
  end


  def jm_addRectangleArrayOfArrays(this, p_resource, p_rectangleArrayOfArrays) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :rectangleArrayOfArraysHashtable), :jm_put, [p_resource, p_rectangleArrayOfArrays])
    end)
  end


  def jm_isFeature(this) do
    _ = this
    false
  end


  def jm_isLoadingLevel(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_resourceLoadingLevelFactory = ResourceLoadingLevelFactory.jm_getInstance()
        if (p_level == JR.call(JR.get(l_resourceLoadingLevelFactory, :LOAD_ALL), :jm_getLevel, [])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.class_name(this)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SEMICOLON)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.get(this, :name)]), :jm_toString, [])
  end


  def jm_getHashtable(this) do
    _ = this
    JR.get(this, :hashtable)
  end


  def jm_getRectangleHashtable(this) do
    _ = this
    JR.get(this, :rectangleHashtable)
  end


  def jm_getRectangleArrayOfArraysHashtable(this) do
    _ = this
    JR.get(this, :rectangleArrayOfArraysHashtable)
  end


  def jm_setInitialized(this, p_initialized) when is_boolean(p_initialized) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :initialized, p_initialized)
    end)
  end


  def jm_isInitialized(this) do
    _ = this
    JR.get(this, :initialized)
  end
end


