# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

defmodule ABCustomImageItem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ABCustomItem
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :yOffset, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :yOffset, 0)
    nil
  end


  def jnew(p_label, p_image, p_layout, p_altText, p_basicColor, p_yOffset) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_layout) and (is_binary(p_altText) or is_nil(p_altText)) and is_integer(p_yOffset) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label, p_image, p_layout, p_altText, p_basicColor, p_yOffset)
    this
  end

  def jinit(this, p_label, p_image, p_layout, p_altText, p_basicColor, p_yOffset) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_layout) and (is_binary(p_altText) or is_nil(p_altText)) and is_integer(p_yOffset) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ABCustomItem.jinit(this, p_label, p_basicColor, p_basicColor)
        ABCustomImageItem.jinitfields(this)
    end)
  end


  def jm_getImage(this) do
    _ = this
    NullImage.jstatic_NULL_IMAGE()
  end
end


