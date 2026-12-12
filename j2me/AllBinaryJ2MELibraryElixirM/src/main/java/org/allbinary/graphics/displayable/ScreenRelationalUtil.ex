# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable

defmodule ScreenRelationalUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getScaleImage), do: MidpImage
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> ScreenRelationalUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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
    ScreenRelationalUtil.jstatic_instance()
  end


  def jm_getScaleImage(this, p_image) do
    _ = this
    JR.call(this, :jm_getScaleWH, [JR.call(p_image, :jm_getWidth, []), JR.call(p_image, :jm_getHeight, [])])
  end


  def jm_getScaleWH(this, p_aWidth, p_aHeight) when is_integer(p_aWidth) and is_integer(p_aHeight) do
    _ = this
    JR.call(this, :jm_getScaleWHA, [p_aWidth, p_aHeight, 20])
  end


  def jm_getScaleWHA(this, p_aWidth, p_aHeight, p_add) when is_integer(p_aWidth) and is_integer(p_aHeight) and is_integer(p_add) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_displayInfoSingleton = DisplayInfoSingleton.jm_getInstance()
        l_last = JR.call(l_displayInfoSingleton, :jm_getLast, [])
        l_width = (JR.aget(l_last, JR.get(l_displayInfoSingleton, :WIDTH)) * 1.0)
        l_height = (JR.aget(l_last, JR.get(l_displayInfoSingleton, :HEIGHT)) * 1.0)
        JR.lset(f, :largestSize, l_width)
        if (JR.lget(f, :largestSize) < l_height) do
            JR.lset(f, :largestSize, l_height)
        end
        l_scale = ((JR.lget(f, :largestSize)) / (p_aWidth * 1.0))
        throw({:jreturn, l_scale})
    end)
  end


  def jm_getScaledHeight(this, p_aWidth, p_aHeight) when is_integer(p_aWidth) and is_integer(p_aHeight) do
    _ = this
    JR.int32(JR.d2i(((JR.call(this, :jm_getScaleWH, [p_aWidth, p_aHeight]) * (p_aHeight * 1.0)))))
  end


  def jm_getScaledHeightAdd(this, p_aWidth, p_aHeight, p_add) when is_integer(p_aWidth) and is_integer(p_aHeight) and is_integer(p_add) do
    _ = this
    JR.int32(JR.d2i(((JR.call(this, :jm_getScaleWHA, [p_aWidth, p_aHeight, p_add]) * (p_aHeight * 1.0)))))
  end
end


