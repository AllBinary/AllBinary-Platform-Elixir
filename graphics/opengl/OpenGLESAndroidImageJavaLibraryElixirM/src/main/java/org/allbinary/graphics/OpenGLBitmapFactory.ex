# Generated Code Do Not Modify
# package org.allbinary.graphics

defmodule OpenGLBitmapFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PlatformBitmapBaseFactory
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_decodeStream), do: J.InputStream
  def jparam_type(:jm_createBitmap), do: MidpImage
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(OpenGLBitmapFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :ARGB_8888, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :ARGB_8888, OpenGLBitmapConfig.jnew(JR.get(Bitmap.jstatic_Config(), :ARGB_8888)))
    nil
  end

  def jinit(this) do
    PlatformBitmapBaseFactory.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    OpenGLBitmapFactory.jstatic_instance()
  end


  def jm_createBitmap(this, p_width, p_height, p_config) when is_integer(p_width) and is_integer(p_height) do
    _ = this
    OpenGLBitmap.jnew(Bitmap.jm_createBitmap(p_width, p_height, JR.get(p_config, :bitmapConfig)))
  end

  def jm_createBitmap(this, a1, a2, a3), do: JR.scall(PlatformBitmapBaseFactory, :jm_createBitmap, [this, a1, a2, a3])


  def jm_decodeStream(this, p_inputStream) do
    _ = this
    OpenGLBitmap.jnew(BitmapFactory.jm_decodeStream(p_inputStream))
  end


  def jm_createBitmap(this, p_image) do
    _ = this
    OpenGLBitmap.jnew(JR.call((p_image), :jm_getBitmap, []))
  end
end


