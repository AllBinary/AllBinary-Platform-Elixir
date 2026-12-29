# Generated Code Do Not Modify
# package org.allbinary.graphics.form

defmodule MultipleScrollSelectionHorizontalForm do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ScrollSelectionForm
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(:jm_createForm, 7), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_fillRect), do: Graphics
  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :rectPaintable, nil)
    JR.put(this, :multipleScrollSelectionHorizontalFormTypeItemIndexPaintable, nil)
    JR.put(this, :backgroundColor, 0)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :logged, false)
    JR.put(this, :fontHeight, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :rectPaintable, NullPaintable.jm_getInstance())
        JR.rput(this, :multipleScrollSelectionHorizontalFormTypeItemIndexPaintable, ItemIndexPaintable.jm_getInstance())
        JR.put(this, :backgroundColor, JR.call(JR.get(BasicColorFactory.jm_getInstance(), :TRANSPARENT_GREY), :jm_intValue, []))
        JR.rput(this, :myFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.put(this, :logged, false)
        JR.put(this, :fontHeight, 0)
    nil
  end


  def jm_createForm(p_title, p_items, p_rectangle, p_formType, p_border, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) and is_integer(p_border) do
    JR.method(fn ->
      _ = nil
        l_scrollSelectionForm = MultipleScrollSelectionHorizontalForm.jnew(p_title, p_items, ItemPaintableFactory.jm_getInstance(), p_border, p_backgroundBasicColor, p_foregroundBasicColor)
        JR.call(l_scrollSelectionForm, :jm_init, [p_rectangle, p_formType])
        throw({:jreturn, l_scrollSelectionForm})
    end)
  end

  def jm_createForm(a1, a2, a3, a4, a5, a6, a7), do: JR.scall(ScrollSelectionForm, :jm_createForm, [a1, a2, a3, a4, a5, a6, a7])


  def jnew(p_title, p_items, p_formPaintableFactory, p_border, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) and is_integer(p_border) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_title, p_items, p_formPaintableFactory, p_border, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_title, p_items, p_formPaintableFactory, p_border, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) and is_integer(p_border) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ScrollSelectionForm.jinit(this, p_title, p_items, p_formPaintableFactory, p_border, 3, p_backgroundBasicColor, p_foregroundBasicColor)
        MultipleScrollSelectionHorizontalForm.jinitfields(this)
        if (J2MEUtil.jm_isJ2ME() || J2MEUtil.jm_isHTML()) do
            nil
        else
            JR.rput(this, :rectPaintable, MultipleScrollSelectionFormRectPaintable.jnew(this))
        end
    end)
  end


  def jm_fillRect(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_graphics, :jm_setColor, [JR.get(this, :backgroundColor)])
        JR.call(p_graphics, :jm_fillRect, [JR.get(this, :x), JR.get(this, :y), JR.call(JR.get(this, :rectangle), :jm_getWidth, []), JR.call(JR.get(this, :rectangle), :jm_getHeight, [])])
    end)
  end


  def jm_init(this, p_rectangle, p_formType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ScrollSelectionForm, :jm_init, [this, p_rectangle, p_formType])
        l_formTypeFactory = FormTypeFactory.jm_getInstance()
        if (p_formType == JR.get(l_formTypeFactory, :HORIZONTAL_FORM)) do
            JR.rput(this, :multipleScrollSelectionHorizontalFormTypeItemIndexPaintable, MultipleScrollSelectionFormHorizontalPaintable.jnew(this))
        else
            if (p_formType == JR.get(l_formTypeFactory, :VERTICAL_CENTER_FORM)) do
            JR.rput(this, :multipleScrollSelectionHorizontalFormTypeItemIndexPaintable, MultipleScrollSelectionFormVerticalPaintable.jnew(this))
        else
            if (p_formType == JR.get(l_formTypeFactory, :NULL_FORM_TYPE)) do
            nil
        else
            throw({:jexception, JR.exception("Exception", JR.get(l_formTypeFactory, :UNK))})
        end
        end
        end
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :fontHeight, JR.call(l_font, :jm_getHeight, []))
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_paintHorizontal(this, p_graphics, p_index, p_item, p_dx, p_dy) when is_integer(p_index) and is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :dx, p_dx)
        l_dx2 = JR.add(JR.call(this, :jm_paintItem, [p_graphics, p_index, p_item, JR.lget(f, :dx), p_dy]), JR.get(this, :border))
        JR.call(JR.get(this, :paintable), :jm_paint, [p_graphics, p_index, JR.lget(f, :dx), p_dy])
        JR.lset(f, :dx, l_dx2)
        throw({:jreturn, JR.lget(f, :dx)})
    end)
  end

  def jm_paintHorizontal(this, a1, a2, a3, a4, a5), do: JR.scall(ScrollSelectionForm, :jm_paintHorizontal, [this, a1, a2, a3, a4, a5])


  def jm_paintVertical(this, p_graphics, p_index, p_item, p_dx, p_dy) when is_integer(p_index) and is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_paintItem, [p_graphics, p_index, p_item, p_dx, p_dy])
        JR.call(JR.get(this, :paintable), :jm_paint, [p_graphics, p_index, p_dx, p_dy])
        throw({:jreturn, p_dx})
    end)
  end

  def jm_paintVertical(this, a1, a2, a3, a4, a5), do: JR.scall(ScrollSelectionForm, :jm_paintVertical, [this, a1, a2, a3, a4, a5])


  def jm_getStartIndex(this) do
    _ = this
    JR.call(this, :jm_getSelectedIndex, [])
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
            l_start = JR.call(this, :jm_getStartIndex, [])
            l_size = JR.call(this, :jm_size, [])
            JR.lset(f, :dx, JR.get(this, :x))
            l_dy = JR.get(this, :y)
            JR.call(JR.get(this, :rectPaintable), :jm_paint, [p_graphics])
            JR.call(p_graphics, :jm_drawString, [JR.call(this, :jm_getTitle, []), JR.get(this, :x), (JR.get(this, :y) - JR.get(this, :fontHeight)), 0])
            JR.lset(f, :item, nil)
            (jloop_n68950 = fn jloop_n68950, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :item, JR.call(this, :jm_get, [l_index]))
                if (JR.lget(f, :dx) >= JR.call(JR.get(this, :rectangle), :jm_getMaxX, [])) do
                    if JR.get(this, :logged) do
                        nil
                    else
                        JR.put(this, :logged, true)
                        PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["painting beyond maxx: "]), :jm_appendint, [JR.int32(JR.call(JR.get(this, :rectangle), :jm_getMaxX, []))]), :jm_toString, []), this, JR.get(JR.get(this, :canvasStrings), :PAINT))
                    end
                end
                JR.lset(f, :dx, JR.call(JR.get(this, :multipleScrollSelectionHorizontalFormTypeItemIndexPaintable), :jm_paint, [p_graphics, l_index, JR.lget(f, :item), JR.lget(f, :dx), l_dy]))
                jloop_n68950.(jloop_n68950, JR.int32(l_index + 1))
              end
            end
            jloop_n68950.(jloop_n68950, l_start))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_put(JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :canvasStrings), :PAINT))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


