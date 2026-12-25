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
# package org.allbinary.media.image

defmodule ImageCompleteUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImageCompleteUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :timeDelayHelper, nil)
    JR.put(this, :allTimeDelayHelper, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :timeDelayHelper, TimeDelayHelper.jnew(18000))
        JR.rput(this, :allTimeDelayHelper, TimeDelayHelper.jnew(120000))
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
    JR.class_init(__MODULE__)
    ImageCompleteUtil.jstatic_instance()
  end


  def jm_waitForImage(this, p_image, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :timeDelayHelper), :jm_setStartTime, [])
        __MODULE__.jm_waitForATime(this, p_image, p_name, JR.get(this, :timeDelayHelper))
    end)
  end


  def jm_isReady(this, p_image, p_name, p_timeDelayHelper) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_playnImage = p_image
        if (!JR.call(JR.call(l_playnImage, :jm_getImage, []), :jm_isReady, []) && (JR.add(JR.call(JR.call(l_playnImage, :jm_getImage, []), :jm_width, []), JR.call(JR.call(l_playnImage, :jm_getImage, []), :jm_height, [])) == 0)) do
            if JR.call(p_timeDelayHelper, :jm_isTime, []) do
                throw({:jexception, JR.exception("Exception", "isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " <> JR.str(p_name))})
            end
            throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_waitForATime(this, p_image, p_name, p_timeDelayHelper) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_playnImage = p_image
        JR.jwhile(fn -> (!JR.call(JR.call(l_playnImage, :jm_getImage, []), :jm_isReady, []) && (JR.add(JR.call(JR.call(l_playnImage, :jm_getImage, []), :jm_width, []), JR.call(JR.call(l_playnImage, :jm_getImage, []), :jm_height, [])) == 0)) end, fn ->
            if JR.call(p_timeDelayHelper, :jm_isTime, []) do
                throw({:jexception, JR.exception("Exception", "waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " <> JR.str(p_name))})
            end
        end)
    end)
  end


  def jm_waitForAll(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :allTimeDelayHelper), :jm_setStartTime, [])
        l_hashtable = JR.call(GameFeatureImageCacheFactory.jm_getInstance(), :jm_getHashtable, [])
        l_objectArray = JR.call(HashtableUtil.jm_getInstance(), :jm_getKeysAsArray, [l_hashtable])
        l_size = JR.alength(l_objectArray)
        PreLogUtil.jm_put("Total: " <> JR.str(l_size), this, "waitForAll")
        (jloop_n73329 = fn jloop_n73329, l_index ->
          if (l_index < l_size) do
            __MODULE__.jm_waitForATime(this, JR.call(l_hashtable, :jm_get, [JR.aget(l_objectArray, l_index)]), JR.aget(l_objectArray, l_index), JR.get(this, :allTimeDelayHelper))
            jloop_n73329.(jloop_n73329, JR.int32(l_index + 1))
          end
        end
        jloop_n73329.(jloop_n73329, 0))
    end)
  end
end


