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

defmodule ImageRotationUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImageRotationUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :imageSwtRotationUtil, nil)
    JR.put(this, :features, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :imageSwtRotationUtil, ImageSwtRotationUtil.jm_getInstance())
        JR.rput(this, :features, Features.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ImageRotationUtil.jstatic_instance()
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


  def jm_rotateImage(this, p_originalImage, p_image, p_totalAngle) when is_integer(p_totalAngle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_originalImage2 = p_originalImage
        if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) do
            if (JR.call(p_image, :jm_getType, []) >= OpenGLESImage.jstatic_TYPE()) do
                l_openGLESImage = SwtOpenGLESImageBridge.jm_getOpenGLESImage(p_image)
                JR.put(JR.get(l_openGLESImage, :openGLESImageProperties), :angle, p_totalAngle)
                throw({:jreturn, nil})
            else
                PreLogUtil.jm_put("OpenGL but image is: " <> JR.str(p_image) <> " type: " <> JR.str(JR.call(p_image, :jm_getType, [])), this, "rotateImage")
            end
        end
        l_originalSwtImage = (JR.call(l_originalImage2, :jm_getImage, []))
        JR.lset(f, :gc, nil)
        JR.lset(f, :copySwtImage, nil)
        if JR.call(p_image, :jm_isMutable, []) do
            l_swtImage = p_image
            JR.lset(f, :copySwtImage, JR.call(l_swtImage, :jm_getImage, []))
            JR.lset(f, :gc, JR.call(l_swtImage, :jm_getGc, []))
            JR.call(JR.get(this, :imageSwtRotationUtil), :jm_rotateImage, [l_originalSwtImage, JR.lget(f, :copySwtImage), JR.lget(f, :gc), p_totalAngle])
        else
            PreLogUtil.jm_put("No rotation for: " <> JR.str(JR.call(p_image, :jm_toString, [])), this, "rotateImage")
        end
    end)
  end


  def jm_createRotatedImage(this, p_originalImage, p_rotationInDegrees) when is_integer(p_rotationInDegrees) do
    _ = this
    p_originalImage
  end
end


