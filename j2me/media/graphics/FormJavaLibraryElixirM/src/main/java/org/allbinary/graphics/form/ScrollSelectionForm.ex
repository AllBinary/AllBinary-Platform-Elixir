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
# package org.allbinary.graphics.form

defmodule ScrollSelectionForm do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PaintableForm
  def jstatic_method?(:jm_createForm, 6), do: true
  def jstatic_method?(:jm_getNullScrollSelectionForm, 0), do: true
  def jstatic_method?(:jm_getNullScrollSelectionFormHorizontal, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_append), do: ABCustomItem
  def jparam_type(:jm_getSelectedItem), do: GPoint
  def jparam_type(:jm_getItemIndex), do: ABCustomItem
  def jparam_type(:jm_getSelectedIndexForPoint), do: GPoint
  def jparam_type(:jm_isInForm), do: GPoint
  def jparam_type(:jm_getDiffX), do: ABCustomItem
  def jparam_type(:jm_setButtonBasicColor), do: BasicColor
  def jparam_type(_), do: nil

def jstatic_NULL_SCROLL_SELECTION_FORM(), do: JR.static_get(__MODULE__, :NULL_SCROLL_SELECTION_FORM, fn -> nil end)
  def jstatic_set_NULL_SCROLL_SELECTION_FORM(value), do: JR.static_put(__MODULE__, :NULL_SCROLL_SELECTION_FORM, value)
def jstatic_NULL_SCROLL_SELECTION_HORIZONTAL_FORM(), do: JR.static_get(__MODULE__, :NULL_SCROLL_SELECTION_HORIZONTAL_FORM, fn -> nil end)
  def jstatic_set_NULL_SCROLL_SELECTION_HORIZONTAL_FORM(value), do: JR.static_put(__MODULE__, :NULL_SCROLL_SELECTION_HORIZONTAL_FORM, value)
def jstatic_INSIDE_FORM(), do: " inside form"
  def jstatic_set_INSIDE_FORM(value), do: JR.static_put(__MODULE__, :INSIDE_FORM, value)
def jstatic_IS_IN_FORM(), do: "isInForm"
  def jstatic_set_IS_IN_FORM(value), do: JR.static_put(__MODULE__, :IS_IN_FORM, value)
def jstatic_GET_SELECTED_INDEX(), do: "getSelectedIndexForPoint"
  def jstatic_set_GET_SELECTED_INDEX(value), do: JR.static_put(__MODULE__, :GET_SELECTED_INDEX, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_SCROLL_SELECTION_FORM, fn -> jstatic_set_NULL_SCROLL_SELECTION_FORM(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_SCROLL_SELECTION_HORIZONTAL_FORM, fn -> jstatic_set_NULL_SCROLL_SELECTION_HORIZONTAL_FORM(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :rectangleCollisionUtil, nil)
    JR.put(this, :border, 0)
    JR.put(this, :halfBorder, 0)
    JR.put(this, :buttonBasicColor, nil)
    JR.put(this, :scrollSelectionFormFormTypeItemIndexPaintable, nil)
    JR.put(this, :formTypeItemIndexDx, nil)
    JR.put(this, :paintable, nil)
    JR.put(this, :adjustedExtraBorder, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :rectangleCollisionUtil, RectangleCollisionUtil.jm_getInstance())
        
        
        
        JR.rput(this, :scrollSelectionFormFormTypeItemIndexPaintable, ItemIndexPaintable.jm_getInstance())
        JR.rput(this, :formTypeItemIndexDx, ItemIndexDx.jm_getInstance())
        JR.rput(this, :paintable, ItemPaintableFactory.jm_getInstance())
        
    nil
  end


  def jm_createForm(p_title, p_items, p_formPaintableFactory, p_border, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) and is_integer(p_border) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        try do
            if (p_formPaintableFactory == ItemPaintableFactory.jm_getInstance()) do
                throw({:jreturn, ScrollSelectionForm.jnew(p_title, p_items, p_formPaintableFactory, p_border, -3, p_backgroundBasicColor, p_foregroundBasicColor)})
            else
                JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
                JR.lset(f, :logUtil, LogUtil.jm_getInstance())
                JR.call(JR.lget(f, :logUtil), :jm_putF, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), JR.lget(f, :logUtil), JR.get(JR.lget(f, :commonStrings), :EXCEPTION)])
                throw({:jreturn, PaintableForm.jm_getNullPaintableForm()})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.lset(f, :logUtil, LogUtil.jm_getInstance())
            JR.call(JR.lget(f, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), JR.lget(f, :logUtil), JR.get(JR.lget(f, :commonStrings), :EXCEPTION), JR.lget(f, :e)])
            throw({:jreturn, PaintableForm.jm_getNullPaintableForm()})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_createForm(a1, a2, a3, a4, a5, a6), do: JR.scall(PaintableForm, :jm_createForm, [a1, a2, a3, a4, a5, a6])


  def jm_getNullScrollSelectionForm() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_FORM() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            ScrollSelectionForm.jstatic_set_NULL_SCROLL_SELECTION_FORM(ScrollSelectionForm.jm_createForm(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.anew(0, nil), ItemPaintableFactory.jm_getInstance(), 0, JR.get(BasicColorFactory.jm_getInstance(), :BLACK), JR.get(BasicColorFactory.jm_getInstance(), :WHITE)))
        end
        throw({:jreturn, ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_FORM()})
    end)
  end


  def jm_getNullScrollSelectionFormHorizontal() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_HORIZONTAL_FORM() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            ScrollSelectionForm.jstatic_set_NULL_SCROLL_SELECTION_HORIZONTAL_FORM(ScrollSelectionForm.jm_createForm(JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), JR.anew(0, nil), ItemPaintableFactory.jm_getInstance(), 0, JR.get(BasicColorFactory.jm_getInstance(), :BLACK), JR.get(BasicColorFactory.jm_getInstance(), :WHITE)))
        end
        throw({:jreturn, ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_HORIZONTAL_FORM()})
    end)
  end


  def jnew(p_title, p_items, p_formPaintableFactory, p_border, p_adjustedExtraBorder, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) and is_integer(p_border) and is_integer(p_adjustedExtraBorder) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_title, p_items, p_formPaintableFactory, p_border, p_adjustedExtraBorder, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_title, p_items, p_formPaintableFactory, p_border, p_adjustedExtraBorder, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) and is_integer(p_border) and is_integer(p_adjustedExtraBorder) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        PaintableForm.jinit(this, p_title, p_items, p_backgroundBasicColor, p_foregroundBasicColor)
        ScrollSelectionForm.jinitfields(this)
        JR.put(this, :adjustedExtraBorder, p_adjustedExtraBorder)
        JR.rput(this, :buttonBasicColor, p_foregroundBasicColor)
        JR.put(this, :border, p_border)
        JR.put(this, :halfBorder, (Bitwise.bsr(p_border, 1)))
        JR.rput(this, :paintable, JR.call(p_formPaintableFactory, :jm_getInstanceItemPaintable, [this]))
    end)
  end


  def jm_init(this, p_rectangle, p_formType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(PaintableForm, :jm_init, [this, p_rectangle, p_formType])
        l_formTypeFactory = FormTypeFactory.jm_getInstance()
        if (p_formType == JR.get(l_formTypeFactory, :HORIZONTAL_FORM)) do
            JR.rput(this, :scrollSelectionFormFormTypeItemIndexPaintable, ScrollSelectionFormHorizontalPaintable.jnew(this))
            JR.rput(this, :formTypeItemIndexDx, ScrollSelectionFormHorizontalDx.jnew(this))
        else
            if (p_formType == JR.get(l_formTypeFactory, :VERTICAL_CENTER_FORM)) do
            JR.rput(this, :scrollSelectionFormFormTypeItemIndexPaintable, ScrollSelectionFormVerticalPaintable.jnew(this))
            JR.rput(this, :formTypeItemIndexDx, ScrollSelectionFormVericalDx.jnew(this))
        else
            if (p_formType == JR.get(l_formTypeFactory, :TEMP_HORIZONTAL_FORM)) do
            JR.rput(this, :scrollSelectionFormFormTypeItemIndexPaintable, ScrollSelectionFormTempHorizontalPaintable.jnew(this))
            JR.rput(this, :formTypeItemIndexDx, ScrollSelectionFormTempHorizontalDx.jnew(this))
        else
            if (p_formType == JR.get(l_formTypeFactory, :NULL_FORM_TYPE)) do
            nil
        else
            throw({:jexception, JR.exception("Exception", JR.get(l_formTypeFactory, :UNK))})
        end
        end
        end
        end
    end)
  end


  def jm_paintItemHorizontal(this, p_graphics, p_index, p_item, p_x, p_y) when is_integer(p_index) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_width = JR.call(p_item, :jm_getMinimumWidth, [])
        throw({:jreturn, JR.int32(JR.int32(p_x + l_width) + JR.get(this, :border))})
    end)
  end

  def jm_paintItemHorizontal(this, a1, a2, a3, a4, a5), do: JR.scall(PaintableForm, :jm_paintItemHorizontal, [this, a1, a2, a3, a4, a5])


  def jm_paintItemVertical(this, p_graphics, p_index, p_item, p_x, p_y) when is_integer(p_index) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_height = JR.call(p_item, :jm_getMinimumHeight, [])
        throw({:jreturn, JR.int32(JR.int32(p_y + l_height) + JR.get(this, :border))})
    end)
  end

  def jm_paintItemVertical(this, a1, a2, a3, a4, a5), do: JR.scall(PaintableForm, :jm_paintItemVertical, [this, a1, a2, a3, a4, a5])


  def jm_paintItemTempHorizontal(this, p_graphics, p_index, p_item, p_x, p_y) when is_integer(p_index) and is_integer(p_x) and is_integer(p_y) do
    _ = this
    0
  end

  def jm_paintItemTempHorizontal(this, a1, a2, a3, a4, a5), do: JR.scall(PaintableForm, :jm_paintItemTempHorizontal, [this, a1, a2, a3, a4, a5])


  def jm_getSelectedIndexForPointHorizontalDx(this, p_index, p_item, p_dx, p_dy) when is_integer(p_index) and is_integer(p_dx) and is_integer(p_dy) do
    _ = this
    JR.int32(p_dx - JR.get(this, :halfBorder))
  end

  def jm_getSelectedIndexForPointHorizontalDx(this, a1, a2, a3, a4), do: JR.scall(PaintableForm, :jm_getSelectedIndexForPointHorizontalDx, [this, a1, a2, a3, a4])


  def jm_getSelectedIndexForPointVerticalDx(this, p_index, p_item, p_dx, p_dy) when is_integer(p_index) and is_integer(p_dx) and is_integer(p_dy) do
    _ = this
    JR.int32(p_dx + JR.call(this, :jm_getDiffX, [p_item]))
  end

  def jm_getSelectedIndexForPointVerticalDx(this, a1, a2, a3, a4), do: JR.scall(PaintableForm, :jm_getSelectedIndexForPointVerticalDx, [this, a1, a2, a3, a4])


  def jm_getSelectedIndexForPointTempHorizontalDx(this, p_index, p_item, p_dx, p_dy) when is_integer(p_index) and is_integer(p_dx) and is_integer(p_dy) do
    _ = this
    JR.int32(p_dx + JR.call(this, :jm_getDiffX, [p_item]))
  end

  def jm_getSelectedIndexForPointTempHorizontalDx(this, a1, a2, a3, a4), do: JR.scall(PaintableForm, :jm_getSelectedIndexForPointTempHorizontalDx, [this, a1, a2, a3, a4])


  def jm_append(this, p_item) do
    _ = this
    JR.scall(PaintableForm, :jm_append, [this, p_item])
  end


  def jm_getSelectedItem(this, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_index = JR.call(this, :jm_getSelectedIndexForPoint, [p_point])
        if (l_index != -1) do
            throw({:jreturn, JR.call(this, :jm_get, [l_index])})
        else
            throw({:jreturn, ABCustomItem.jm_getNullInstance()})
        end
    end)
  end


  def jm_getItemIndex(this, p_item) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :nextItem, nil)
        l_size = JR.call(this, :jm_size, [])
        (jloop_n79538 = fn jloop_n79538, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :nextItem, JR.call(this, :jm_get, [l_index]))
            if (JR.lget(f, :nextItem) == p_item) do
                throw({:jreturn, l_index})
            end
            jloop_n79538.(jloop_n79538, JR.int32(l_index + 1))
          end
        end
        jloop_n79538.(jloop_n79538, 0))
        throw({:jreturn, -1})
    end)
  end


  def jm_getStartIndex(this) do
    _ = this
    0
  end


  def jm_getSelectedIndexForPoint(this, p_point) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_start = JR.call(this, :jm_getStartIndex, [])
        l_size = JR.call(this, :jm_size, [])
        JR.lset(f, :dx, JR.call(this, :jm_getDx, []))
        JR.lset(f, :dy, JR.call(this, :jm_getDy, []))
        l_formTypeFactory = FormTypeFactory.jm_getInstance()
        l_commonLabels = CommonLabels.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonLabels, :START_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [l_start])
        JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonLabels, :TOTAL_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [l_size])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, ScrollSelectionForm.jstatic_GET_SELECTED_INDEX()])
        JR.lset(f, :item, nil)
        JR.lset(f, :width, 0)
        JR.lset(f, :height, 0)
        JR.lset(f, :diffX, 0)
        JR.lset(f, :index, l_start)
        JR.jfor(fn -> (JR.lget(f, :index) < l_size) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            JR.lset(f, :item, JR.call(this, :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :width, JR.call(JR.lget(f, :item), :jm_getMinimumWidth, []))
            JR.lset(f, :height, JR.call(JR.lget(f, :item), :jm_getMinimumHeight, []))
            JR.lset(f, :diffX, JR.call(JR.get(this, :formTypeItemIndexDx), :jm_getDx, [JR.lget(f, :index), JR.lget(f, :item), JR.lget(f, :dx), JR.lget(f, :dy)]))
            if JR.call(JR.get(this, :rectangleCollisionUtil), :jm_isInside, [JR.lget(f, :diffX), JR.int32(JR.lget(f, :dy) - JR.get(this, :halfBorder)), JR.int32(JR.int32(JR.lget(f, :diffX) + JR.lget(f, :width)) + JR.get(this, :border)), JR.int32(JR.int32(JR.int32(JR.lget(f, :dy) + JR.lget(f, :height)) + JR.get(this, :halfBorder)) + 1), JR.call(p_point, :jm_getX, []), JR.call(p_point, :jm_getY, [])]) do
                JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonLabels, :ITEM_LABEL)])
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.lget(f, :item), :jm_getLabel, [])])
                JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
                JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonLabels, :INDEX_LABEL)])
                JR.call(l_stringBuffer, :jm_appendint, [JR.lget(f, :index)])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, ScrollSelectionForm.jstatic_GET_SELECTED_INDEX()])
                throw({:jreturn, JR.lget(f, :index)})
            end
            if (JR.get(this, :formType) == JR.get(l_formTypeFactory, :HORIZONTAL_FORM)) do
                JR.lset(f, :dx, JR.int32(JR.int32(JR.lget(f, :dx) + JR.lget(f, :width)) + JR.get(this, :border)))
                if (JR.lget(f, :dx) > JR.call(JR.get(this, :rectangle), :jm_getMaxX, [])) do
                    throw(:jbreak)
                end
            else
                if (JR.get(this, :formType) == JR.get(l_formTypeFactory, :VERTICAL_CENTER_FORM)) do
                JR.lset(f, :dy, JR.int32(JR.int32(JR.lget(f, :dy) + JR.lget(f, :height)) + JR.get(this, :border)))
                if (JR.lget(f, :dy) > JR.call(JR.get(this, :rectangle), :jm_getMaxY, [])) do
                    throw(:jbreak)
                end
            else
                if (JR.get(this, :formType) == JR.get(l_formTypeFactory, :NULL_FORM_TYPE)) do
                nil
            else
                throw({:jexception, JR.exception("Exception", JR.get(l_formTypeFactory, :UNK))})
            end
            end
            end
        end)
        throw({:jreturn, -1})
    end)
  end


  def jm_processInputKey(this, p_gameKeyCode) when is_integer(p_gameKeyCode) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_formTypeFactory = FormTypeFactory.jm_getInstance()
        if (JR.call(this, :jm_size, []) == 0) do
            throw({:jreturn, -1})
        end
        JR.lset(f, :index, JR.call(this, :jm_getSelectedIndex, []))
        if ((JR.get(this, :formType) == JR.get(l_formTypeFactory, :HORIZONTAL_FORM)) || (JR.get(this, :formType) == JR.get(l_formTypeFactory, :TEMP_HORIZONTAL_FORM))) do
            if (p_gameKeyCode == MidpCanvas.jstatic_RIGHT()) do
                JR.lpostinc(f, :index, 1, :int32)
            else
                if (p_gameKeyCode == MidpCanvas.jstatic_LEFT()) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            end
        else
            if (JR.get(this, :formType) == JR.get(l_formTypeFactory, :VERTICAL_CENTER_FORM)) do
            if (p_gameKeyCode == MidpCanvas.jstatic_DOWN()) do
                JR.lpostinc(f, :index, 1, :int32)
            else
                if (p_gameKeyCode == MidpCanvas.jstatic_UP()) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            end
        else
            if (JR.get(this, :formType) == JR.get(l_formTypeFactory, :NULL_FORM_TYPE)) do
            nil
        else
            throw({:jexception, JR.exception("Exception", JR.get(l_formTypeFactory, :UNK))})
        end
        end
        end
        l_max = JR.int32(JR.call(this, :jm_size, []) - 1)
        if (JR.lget(f, :index) < 0) do
            JR.call(this, :jm_setSelectedIndex, [0])
        else
            if (JR.lget(f, :index) > l_max) do
            JR.call(this, :jm_setSelectedIndex, [l_max])
        else
            JR.call(this, :jm_setSelectedIndex, [JR.lget(f, :index)])
        end
        end
        throw({:jreturn, -1})
    end)
  end

  def jm_processInputKey(this, a1), do: JR.scall(PaintableForm, :jm_processInputKey, [this, a1])


  def jm_isInForm(this, p_point) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :rectangleCollisionUtil), :jm_isInside, [JR.get(this, :x), (JR.get(this, :y) - JR.get(this, :halfBorder)), JR.int32(JR.call(JR.get(this, :rectangle), :jm_getMaxX, []) + JR.get(this, :border)), JR.int32(JR.call(JR.get(this, :rectangle), :jm_getMaxY, []) + JR.get(this, :border)), JR.call(p_point, :jm_getX, []), JR.call(p_point, :jm_getY, [])]) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_point])]), :jm_append, [ScrollSelectionForm.jstatic_INSIDE_FORM()]), :jm_toString, []), this, ScrollSelectionForm.jstatic_IS_IN_FORM()])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_paintItem(this, p_graphics, p_index, p_item, p_x, p_y) when is_integer(p_index) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_item, :jm_paintXY, [p_graphics, p_x, p_y])
        l_width = JR.call(p_item, :jm_getMinimumWidth, [])
        l_height = JR.call(p_item, :jm_getMinimumHeight, [])
        JR.call(p_graphics, :jm_setColor, [JR.call(__MODULE__.jm_getButtonBasicColor(this), :jm_intValue, [])])
        l_adjustedBorder = 3
        JR.call(p_graphics, :jm_drawRect, [JR.int32(JR.int32(p_x - JR.get(this, :halfBorder)) - l_adjustedBorder), JR.int32(JR.int32(p_y - JR.get(this, :halfBorder)) - l_adjustedBorder), JR.int32(JR.int32(l_width + JR.get(this, :border)) + JR.get(this, :adjustedExtraBorder)), JR.int32(JR.int32(l_height + JR.get(this, :border)) + JR.get(this, :adjustedExtraBorder))])
        throw({:jreturn, JR.call(JR.get(this, :scrollSelectionFormFormTypeItemIndexPaintable), :jm_paint, [p_graphics, p_index, p_item, p_x, p_y])})
    end)
  end

  def jm_paintItem(this, a1, a2, a3, a4, a5), do: JR.scall(PaintableForm, :jm_paintItem, [this, a1, a2, a3, a4, a5])


  def jm_paintUnselectedItem(this, p_graphics, p_index, p_item, p_x, p_y) when is_integer(p_index) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_graphics, :jm_setColor, [JR.call(__MODULE__.jm_getButtonBasicColor(this), :jm_intValue, [])])
        JR.call(p_item, :jm_paintUnselected, [p_graphics, p_x, p_y])
        throw({:jreturn, JR.call(JR.get(this, :scrollSelectionFormFormTypeItemIndexPaintable), :jm_paint, [p_graphics, p_index, p_item, p_x, p_y])})
    end)
  end

  def jm_paintUnselectedItem(this, a1, a2, a3, a4, a5), do: JR.scall(PaintableForm, :jm_paintUnselectedItem, [this, a1, a2, a3, a4, a5])


  def jm_getDiffX(this, p_item) do
    _ = this
    0
  end


  def jm_getDx(this) do
    _ = this
    JR.get(this, :x)
  end


  def jm_getDy(this) do
    _ = this
    JR.get(this, :y)
  end


  def jm_setButtonBasicColor(this, p_buttonBasicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :buttonBasicColor, p_buttonBasicColor)
    end)
  end


  def jm_getButtonBasicColor(this) do
    _ = this
    JR.get(this, :buttonBasicColor)
  end
end


