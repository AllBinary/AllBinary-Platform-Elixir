# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

defmodule ABCustomItem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getNullInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setOwner), do: Screen
  def jparam_type(:jm_setLabel), do: String
  def jparam_type(:jm_preMeasurement), do: Graphics
  def jparam_type(_), do: nil

def jstatic_NULL_CUSTOM_ITEM(), do: JR.static_get(__MODULE__, :NULL_CUSTOM_ITEM, fn -> nil end)
  def jstatic_set_NULL_CUSTOM_ITEM(value), do: JR.static_put(__MODULE__, :NULL_CUSTOM_ITEM, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_CUSTOM_ITEM, fn -> jstatic_set_NULL_CUSTOM_ITEM(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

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


  def jm_getNullInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (ABCustomItem.jstatic_NULL_CUSTOM_ITEM() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            ABCustomItem.jstatic_set_NULL_CUSTOM_ITEM(ABCustomItem.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.get(BasicColorFactory.jm_getInstance(), :BLACK), JR.get(BasicColorFactory.jm_getInstance(), :WHITE)))
        end
        throw({:jreturn, ABCustomItem.jstatic_NULL_CUSTOM_ITEM()})
    end)
  end


  def jnew(p_label, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_label) or is_nil(p_label)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_label, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_label) or is_nil(p_label)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_setOwner(this, p_owner) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_paintUnselected(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isFocusable(this) do
    _ = this
    false
  end


  def jm_getLabel(this) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end


  def jm_setLabel(this, p_label) when (is_binary(p_label) or is_nil(p_label)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getHeight(this) do
    _ = this
    0
  end


  def jm_setHeight(this, p_height) when is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getValue(this) do
    _ = this
    0.0
  end


  def jm_setValue(this, p_value) when is_number(p_value) do
    p_value = JR.f32(p_value)
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getMinimumWidth(this) do
    _ = this
    0
  end


  def jm_getMinimumHeight(this) do
    _ = this
    0
  end


  def jm_preMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


