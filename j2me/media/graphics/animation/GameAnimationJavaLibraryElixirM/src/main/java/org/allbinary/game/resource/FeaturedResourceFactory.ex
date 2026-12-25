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
# package org.allbinary.game.resource

defmodule FeaturedResourceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: GameFeatureControlledInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :list, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :ANIMATION_FEATURES, nil)
    JR.put(this, :IMAGE_LABEL, nil)
    JR.put(this, :IMAGE_GRAPHICS_ARRAY, nil)
    JR.put(this, :IMAGE_GRAPHICS_ROTATION, nil)
    JR.put(this, :SPRITE_QUARTER, nil)
    JR.put(this, :SPRITE_FULL, nil)
    JR.put(this, :IS_LOADING_LEVEL_LABEL, nil)
    JR.put(this, :IS_FEATURE, nil)
    JR.put(this, :GAME_FEATURE_CONTROLLED, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :list, BasicArrayListD.jnew())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :ANIMATION_FEATURES, "Animation Features: Vector: ")
        JR.rput(this, :IMAGE_LABEL, " Image: ")
        JR.rput(this, :IMAGE_GRAPHICS_ARRAY, "Image Array: ")
        JR.rput(this, :IMAGE_GRAPHICS_ROTATION, "Image Rotate: ")
        JR.rput(this, :SPRITE_QUARTER, " Sprite Quarter: ")
        JR.rput(this, :SPRITE_FULL, " Sprite Full: ")
        JR.rput(this, :IS_LOADING_LEVEL_LABEL, " isLoadingLevel ")
        JR.rput(this, :IS_FEATURE, " isFeature: ")
        JR.rput(this, :GAME_FEATURE_CONTROLLED, "GameFeatureControlledInterface: ")
    nil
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
        nil
    end)
  end


  def jm_init(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :list), :jm_size, [])
        (jloop_n69013 = fn jloop_n69013, l_index ->
          if (l_index < l_size) do
            l_featureInterface = JR.aget(JR.get(JR.get(this, :list), :objectArray), l_index)
            l_isLoadingLevel = JR.call(l_featureInterface, :jm_isLoadingLevel, [p_level])
            l_isFeature = JR.call(l_featureInterface, :jm_isFeature, [])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :GAME_FEATURE_CONTROLLED)]), :jm_append, [JR.call(l_featureInterface, :jm_toString, [])]), :jm_append, [JR.get(this, :IS_LOADING_LEVEL_LABEL)]), :jm_append, [JR.call(ResourceLoadingLevelFactory.jm_getInstance(), :jm_getLevelString, [p_level])]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COLON_SEP)]), :jm_appendboolean, [l_isLoadingLevel]), :jm_append, [JR.get(this, :IS_FEATURE)]), :jm_appendboolean, [l_isFeature]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :INIT)])
            if (l_isLoadingLevel && l_isFeature) do
                JR.call(l_featureInterface, :jm_init, [p_level])
            end
            jloop_n69013.(jloop_n69013, JR.int32(l_index + 1))
          end
        end
        jloop_n69013.(jloop_n69013, 0))
        l_features = Features.jm_getInstance()
        l_graphicsFeatureFactory = GraphicsFeatureFactory.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :ANIMATION_FEATURES)])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :VECTOR_GRAPHICS)])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :IMAGE_LABEL)])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :IMAGE_GRAPHICS)])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :INIT)])
        if JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :IMAGE_GRAPHICS)]) do
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :IMAGE_GRAPHICS_ARRAY)])
            JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :IMAGE_TO_ARRAY_GRAPHICS)])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :IMAGE_GRAPHICS_ROTATION)])
            JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :IMAGE_TO_ARRAY_GRAPHICS)])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SPRITE_QUARTER)])
            JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :SPRITE_QUARTER_ROTATION_GRAPHICS)])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SPRITE_FULL)])
            JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :SPRITE_FULL_GRAPHICS)])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :INIT)])
        end
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_clear, [])
    end)
  end


  def jm_add(this, p_featureInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START_LABEL)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_featureInterface])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :ADD)])
        JR.call(JR.get(this, :list), :jm_add, [p_featureInterface])
    end)
  end


  def jm_getList(this) do
    _ = this
    JR.get(this, :list)
  end
end


