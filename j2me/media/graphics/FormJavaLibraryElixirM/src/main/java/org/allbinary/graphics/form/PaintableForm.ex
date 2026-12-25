# Generated Code Do Not Modify
# package org.allbinary.graphics.form

defmodule PaintableForm do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ABCustomForm
  def jstatic_method?(:jm_getNullPaintableForm, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_PAINTABLE_FORM(), do: JR.static_get(__MODULE__, :NULL_PAINTABLE_FORM, fn -> nil end)
  def jstatic_set_NULL_PAINTABLE_FORM(value), do: JR.static_put(__MODULE__, :NULL_PAINTABLE_FORM, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_PAINTABLE_FORM, fn -> jstatic_set_NULL_PAINTABLE_FORM(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :canvasStrings, nil)
    JR.put(this, :rectangle, nil)
    JR.put(this, :x, 0)
    JR.put(this, :y, 0)
    JR.put(this, :formType, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :canvasStrings, CanvasStrings.jm_getInstance())
        JR.rput(this, :rectangle, RectangleFactory.jstatic_SINGLETON())
        
        
        JR.rput(this, :formType, JR.get(FormTypeFactory.jm_getInstance(), :NULL_FORM_TYPE))
    nil
  end


  def jm_getNullPaintableForm() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (PaintableForm.jstatic_NULL_PAINTABLE_FORM() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            PaintableForm.jstatic_set_NULL_PAINTABLE_FORM(PaintableForm.jnew(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.anew(0, nil), JR.get(BasicColorFactory.jm_getInstance(), :BLACK), JR.get(BasicColorFactory.jm_getInstance(), :WHITE)))
        end
        throw({:jreturn, PaintableForm.jstatic_NULL_PAINTABLE_FORM()})
    end)
  end


  def jnew(p_title, p_items, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_title, p_items, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_title, p_items, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ABCustomForm.jinit(this, p_title, p_items, p_backgroundBasicColor, p_foregroundBasicColor)
        PaintableForm.jinitfields(this)
        JR.call(this, :jm_setSelectedIndex, [0])
    end)
  end


  def jm_init(this, p_rectangle, p_formType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :rectangle, p_rectangle)
        l_point = JR.call(JR.get(this, :rectangle), :jm_getPoint, [])
        JR.put(this, :x, JR.call(l_point, :jm_getX, []))
        JR.put(this, :y, JR.call(l_point, :jm_getY, []))
        JR.rput(this, :formType, p_formType)
    end)
  end


  def jm_getWidth(this) do
    _ = this
    JR.call(JR.get(this, :rectangle), :jm_getWidth, [])
  end
end


