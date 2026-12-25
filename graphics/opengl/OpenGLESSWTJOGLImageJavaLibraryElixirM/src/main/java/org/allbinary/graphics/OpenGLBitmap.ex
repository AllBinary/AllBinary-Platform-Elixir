# Generated Code Do Not Modify
# package org.allbinary.graphics

defmodule OpenGLBitmap do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PlatformBitmapBase
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :image, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_bitmap) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_bitmap)
    this
  end

  def jinit(this, p_bitmap) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      PlatformBitmapBase.jinit(this)
      jinitfields(this)
        JR.rput(this, :image, p_bitmap)
    end)
  end


  def jm_getImage(this) do
    _ = this
    JR.get(this, :image)
  end


  def jm_getDepth(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :image), :jm_isMutable, []) do
            l_mutableImage = JR.get(this, :image)
            throw({:jreturn, JR.call(l_mutableImage, :jm_getDepth, [])})
        else
            l_immutableImage = JR.get(this, :image)
            throw({:jreturn, JR.call(l_immutableImage, :jm_getDepth, [])})
        end
    end)
  end


  def jm_getPixels(this, p_pixels, p_offset, p_stride, p_x, p_y, p_width, p_height) when is_integer(p_offset) and is_integer(p_stride) and is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :image), :jm_isMutable, []) do
            l_mutableImage = JR.get(this, :image)
            JR.call(l_mutableImage, :jm_getRGB, [p_pixels, p_offset, p_stride, p_x, p_y, p_width, p_height])
        else
            l_immutableImage = JR.get(this, :image)
            JR.call(l_immutableImage, :jm_getRGB, [p_pixels, p_offset, p_stride, p_x, p_y, p_width, p_height])
        end
    end)
  end

  def jm_getPixels(this, a1, a2, a3, a4, a5, a6, a7), do: JR.scall(PlatformBitmapBase, :jm_getPixels, [this, a1, a2, a3, a4, a5, a6, a7])


  def jm_setPixels(this, p_pixels, p_offset, p_stride, p_x, p_y, p_width, p_height) when is_integer(p_offset) and is_integer(p_stride) and is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :image), :jm_setRGB2, [p_pixels, p_offset, p_height, p_x, p_y, p_width, p_height])
    end)
  end

  def jm_setPixels(this, a1, a2, a3, a4, a5, a6, a7), do: JR.scall(PlatformBitmapBase, :jm_setPixels, [this, a1, a2, a3, a4, a5, a6, a7])


  def jm_getWidth(this) do
    _ = this
    JR.call(JR.get(this, :image), :jm_getWidth, [])
  end


  def jm_getHeight(this) do
    _ = this
    JR.call(JR.get(this, :image), :jm_getHeight, [])
  end


  def jm_recycle(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(DisposalUtil.jm_getInstance(), :jm_disposeImage, [JR.get(this, :image)])
    end)
  end
end


