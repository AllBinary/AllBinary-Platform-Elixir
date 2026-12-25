# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

defmodule ABCustomGaugeItem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ABCustomItem
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_GAUGE_ITEM(), do: JR.static_get(__MODULE__, :NULL_GAUGE_ITEM, fn -> nil end)
  def jstatic_set_NULL_GAUGE_ITEM(value), do: JR.static_put(__MODULE__, :NULL_GAUGE_ITEM, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_GAUGE_ITEM, fn -> jstatic_set_NULL_GAUGE_ITEM(ABCustomGaugeItem.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), 1, 0, JR.get(BasicColorFactory.jm_getInstance(), :BLACK), JR.get(BasicColorFactory.jm_getInstance(), :WHITE))) end)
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


  def jnew(p_label, p_maxValue, p_initialValue, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_maxValue) and is_integer(p_initialValue) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_label, p_maxValue, p_initialValue, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_label, p_maxValue, p_initialValue, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_label) or is_nil(p_label)) and is_integer(p_maxValue) and is_integer(p_initialValue) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ABCustomItem.jinit(this, p_label, p_backgroundBasicColor, p_foregroundBasicColor)
        ABCustomGaugeItem.jinitfields(this)
    end)
  end
end


