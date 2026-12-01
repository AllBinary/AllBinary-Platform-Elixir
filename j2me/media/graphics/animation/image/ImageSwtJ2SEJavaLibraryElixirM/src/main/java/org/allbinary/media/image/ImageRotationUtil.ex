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

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> ImageRotationUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
        JR.put(this, :imageSwtRotationUtil, ImageSwtRotationUtil.jm_getInstance())
        JR.put(this, :features, Features.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, ImageRotationUtil.jstatic_instance()})
    end)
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
      JR.lset(f, :originalImage, p_originalImage)
      JR.lset(f, :image, p_image)
      JR.lset(f, :totalAngle, p_totalAngle)
        JR.lset(f, :originalImage2, JR.lget(f, :originalImage))
        if JR.call(JR.get(this, :features), :jm_isFeature, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)]) do
            if (JR.call(JR.lget(f, :image), :jm_getType, []) >= OpenGLESImage.jstatic_TYPE()) do
                JR.lset(f, :openGLESImage, SwtOpenGLESImageBridge.jm_getOpenGLESImage(JR.lget(f, :image)))
                JR.put(JR.get(JR.lget(f, :openGLESImage), :openGLESImageProperties), :angle, JR.lget(f, :totalAngle))
                throw({:jreturn, nil})
            else
                PreLogUtil.jm_put("OpenGL but image is: " <> JR.str(JR.lget(f, :image)) <> " type: " <> JR.str(JR.call(JR.lget(f, :image), :jm_getType, [])), this, "rotateImage")
            end
        end
        JR.lset(f, :originalSwtImage, (JR.call(JR.lget(f, :originalImage2), :jm_getImage, [])))
        JR.lset(f, :gc, nil)
        JR.lset(f, :copySwtImage, nil)
        if JR.call(JR.lget(f, :image), :jm_isMutable, []) do
            JR.lset(f, :swtImage, JR.lget(f, :image))
            JR.lset(f, :copySwtImage, JR.call(JR.lget(f, :swtImage), :jm_getImage, []))
            JR.lset(f, :gc, JR.call(JR.lget(f, :swtImage), :jm_getGc, []))
            JR.call(JR.get(this, :imageSwtRotationUtil), :jm_rotateImage, [JR.lget(f, :originalSwtImage), JR.lget(f, :copySwtImage), JR.lget(f, :gc), JR.lget(f, :totalAngle)])
        else
            PreLogUtil.jm_put("No rotation for: " <> JR.call(JR.lget(f, :image), :jm_toString, []), this, "rotateImage")
        end
    end)
  end


  def jm_createRotatedImage(this, p_originalImage, p_rotationInDegrees) when is_integer(p_rotationInDegrees) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :originalImage, p_originalImage)
      JR.lset(f, :rotationInDegrees, p_rotationInDegrees)
        throw({:jreturn, JR.lget(f, :originalImage)})
    end)
  end
end


