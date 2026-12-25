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

  def jparam_type(:jm_handleTimeout), do: String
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
    JR.put(this, :ISREADY, nil)
    JR.put(this, :COMPLETE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :ISREADY, "isReady")
        JR.rput(this, :COMPLETE, "Image loading complete for: ")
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
        nil
    end)
  end


  def jm_isReady(this, p_image, p_name, p_timeDelayHelper) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_playnImage = p_image
        l_playnCoreImage = JR.call(l_playnImage, :jm_getImage, [])
        if (!JR.call(l_playnCoreImage, :jm_isReady, []) || (JR.add(JR.call(l_playnCoreImage, :jm_width, []), JR.call(l_playnCoreImage, :jm_height, [])) <= 0)) do
            JR.call(this, :jm_handleTimeout, [p_name])
            throw({:jreturn, false})
        end
        if !JR.call(p_image, :jm_isReady, []) do
            JR.call(p_image, :jm_init, [JR.call(p_image, :jm_getImage, [])])
            if !JR.call(p_image, :jm_isReady, []) do
                PreLogUtil.jm_put("Waiting for Not Ready Image: " <> JR.str(JR.call(p_image, :jm_getName, [])), this, JR.get(this, :ISREADY))
            end
        end
        l_commonStrings = CommonStrings.jm_getInstance()
        PreLogUtil.jm_put(JR.str(JR.get(this, :COMPLETE)) <> JR.str(JR.call(p_image, :jm_getName, [])), this, JR.get(l_commonStrings, :SUCCESS))
        throw({:jreturn, true})
    end)
  end


  def jm_handleTimeout(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_waitForAll(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


