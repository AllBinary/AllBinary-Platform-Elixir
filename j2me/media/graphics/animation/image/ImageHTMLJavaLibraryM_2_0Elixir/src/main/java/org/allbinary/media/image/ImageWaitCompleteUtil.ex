# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.image

defmodule ImageWaitCompleteUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ImageCompleteUtil
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_handleTimeout), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :timeDelayHelper, nil)
    JR.put(this, :allTimeDelayHelper, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :timeDelayHelper, TimeDelayHelper.jnew(18000))
        JR.rput(this, :allTimeDelayHelper, TimeDelayHelper.jnew(120000))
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
      ImageCompleteUtil.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_waitForImage(this, p_image, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :timeDelayHelper), :jm_setStartTimeTNT, [])
        __MODULE__.jm_waitForATime(this, p_image, p_name, JR.get(this, :timeDelayHelper))
    end)
  end

  def jm_waitForImage(this, a1, a2), do: JR.scall(ImageCompleteUtil, :jm_waitForImage, [this, a1, a2])


  def jm_handleTimeout(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :timeDelayHelper), :jm_isTimeTNT, []) do
            throw({:jexception, JR.exception("Exception", "isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " <> JR.str(p_name))})
        end
    end)
  end

  def jm_handleTimeout(this, a1), do: JR.scall(ImageCompleteUtil, :jm_handleTimeout, [this, a1])


  def jm_waitForATime(this, p_image, p_name, p_timeDelayHelper) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_playnImage = p_image
        l_playnCoreImage = JR.call(l_playnImage, :jm_getImage, [])
        JR.jwhile(fn -> (!JR.call(l_playnCoreImage, :jm_isReady, []) || (JR.add(JR.call(l_playnCoreImage, :jm_width, []), JR.call(l_playnCoreImage, :jm_height, [])) <= 0)) end, fn ->
            if JR.call(p_timeDelayHelper, :jm_isTimeTNT, []) do
                throw({:jexception, JR.exception("Exception", "waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " <> JR.str(p_name))})
            end
        end)
        if !JR.call(p_image, :jm_isReady, []) do
            JR.call(p_image, :jm_init, [JR.call(p_image, :jm_getImage, [])])
        end
    end)
  end

  def jm_waitForATime(this, a1, a2, a3), do: JR.scall(ImageCompleteUtil, :jm_waitForATime, [this, a1, a2, a3])


  def jm_waitForAll(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :allTimeDelayHelper), :jm_setStartTimeTNT, [])
        l_hashtable = JR.call(GameFeatureImageCacheFactory.jm_getInstance(), :jm_getHashtableP, [])
        l_objectArray = JR.call(HashtableUtil.jm_getInstance(), :jm_getKeysAsArray, [l_hashtable])
        l_size = JR.alength(l_objectArray)
        PreLogUtil.jm_put("Image Total: " <> JR.str(l_size), this, "waitForAll")
        (jloop_n74376 = fn jloop_n74376, l_index ->
          if (l_index < l_size) do
            __MODULE__.jm_waitForATime(this, JR.call(l_hashtable, :jm_get, [JR.aget(l_objectArray, l_index)]), JR.aget(l_objectArray, l_index), JR.get(this, :allTimeDelayHelper))
            jloop_n74376.(jloop_n74376, JR.int32(l_index + 1))
          end
        end
        jloop_n74376.(jloop_n74376, 0))
    end)
  end
end


