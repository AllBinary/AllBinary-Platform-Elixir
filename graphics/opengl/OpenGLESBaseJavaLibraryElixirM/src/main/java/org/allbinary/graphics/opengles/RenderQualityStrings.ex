# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

defmodule RenderQualityStrings do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_INSTANCE(), do: JR.static_get(__MODULE__, :INSTANCE, fn -> nil end)
  def jstatic_set_INSTANCE(value), do: JR.static_put(__MODULE__, :INSTANCE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :INSTANCE, fn -> jstatic_set_INSTANCE(RenderQualityStrings.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :JOGL, nil)
    JR.put(this, :DETAIL, nil)
    JR.put(this, :CAMERA_BACK, nil)
    JR.put(this, :CAR_GLOW, nil)
    JR.put(this, :SAMPLER, nil)
    JR.put(this, :LIGHT_POSITION, nil)
    JR.put(this, :LIGHT_COLOR, nil)
    JR.put(this, :CAMERA_POSITION, nil)
    JR.put(this, :DIMENSION_SEPARATOR, nil)
    JR.put(this, :BEGIN_METHOD, nil)
    JR.put(this, :LINKED_PROGRAM, nil)
    JR.put(this, :SHADER_LABEL, nil)
    JR.put(this, :CREATE_METHOD, nil)
    JR.put(this, :LINK_FAILURE, nil)
    JR.put(this, :ES3_REQUIRED, nil)
    JR.put(this, :LEGACY_CACHED, nil)
    JR.put(this, :AUTOMATIC_METHOD, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :JOGL, "JOGL")
        JR.rput(this, :DETAIL, "detail")
        JR.rput(this, :CAMERA_BACK, "cameraBack")
        JR.rput(this, :CAR_GLOW, "carGlow")
        JR.rput(this, :SAMPLER, "myTexture")
        JR.rput(this, :LIGHT_POSITION, "lightPos")
        JR.rput(this, :LIGHT_COLOR, "lightColor")
        JR.rput(this, :CAMERA_POSITION, "cameraPos")
        JR.rput(this, :DIMENSION_SEPARATOR, "x")
        JR.rput(this, :BEGIN_METHOD, "begin")
        JR.rput(this, :LINKED_PROGRAM, " linked=true program=")
        JR.rput(this, :SHADER_LABEL, " shader=")
        JR.rput(this, :CREATE_METHOD, "create")
        JR.rput(this, :LINK_FAILURE, "Failed to link ")
        JR.rput(this, :ES3_REQUIRED, "Expected an ES 3 context, got major version ")
        JR.rput(this, :LEGACY_CACHED, " quality=Legacy cached=true")
        JR.rput(this, :AUTOMATIC_METHOD, "automatic")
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    RenderQualityStrings.jstatic_INSTANCE()
  end
end


