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
# package org.allbinary.game.configuration.feature

defmodule GraphicsFeatureFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GraphicsFeatureFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NONE, nil)
    JR.put(this, :TRANSPARENT_IMAGE_CREATION, nil)
    JR.put(this, :IMAGE_GRAPHICS, nil)
    JR.put(this, :IMAGE_ROTATION_ON_THE_FLY, nil)
    JR.put(this, :IMAGE_TO_ARRAY_GRAPHICS, nil)
    JR.put(this, :SPRITE_QUARTER_ROTATION_GRAPHICS, nil)
    JR.put(this, :SPRITE_FULL_GRAPHICS, nil)
    JR.put(this, :VECTOR_GRAPHICS, nil)
    JR.put(this, :VECTOR_TO_IMAGE_GRAPHICS, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NONE, GraphicsFeature.jnew(JR.get(StringUtil.jm_getInstance(), :NULL_STRING)))
        JR.rput(this, :TRANSPARENT_IMAGE_CREATION, GraphicsFeature.jnew("Transparent Image Creation"))
        JR.rput(this, :IMAGE_GRAPHICS, GraphicsFeature.jnew("Image Graphics"))
        JR.rput(this, :IMAGE_ROTATION_ON_THE_FLY, GraphicsFeature.jnew("Image Rotated On The Fly"))
        JR.rput(this, :IMAGE_TO_ARRAY_GRAPHICS, GraphicsFeature.jnew("Image To Array Graphics"))
        JR.rput(this, :SPRITE_QUARTER_ROTATION_GRAPHICS, GraphicsFeature.jnew("Sprite Quarter Rotation Graphics"))
        JR.rput(this, :SPRITE_FULL_GRAPHICS, GraphicsFeature.jnew("Sprite Full Rotation Graphics"))
        JR.rput(this, :VECTOR_GRAPHICS, GraphicsFeature.jnew("BasicArrayList Graphics"))
        JR.rput(this, :VECTOR_TO_IMAGE_GRAPHICS, GraphicsFeature.jnew("BasicArrayList To Image Graphics"))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GraphicsFeatureFactory.jstatic_instance()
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
end


