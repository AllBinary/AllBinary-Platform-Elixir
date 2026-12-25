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

defmodule ScrollCurrentSelectionForm do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ScrollSelectionForm
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_getDiffX), do: ABCustomItem
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :moveForSmallScreen, false)
    JR.put(this, :updateMyFontProcessor, nil)
    JR.put(this, :myFontProcessor, nil)
    JR.put(this, :processor, nil)
    JR.put(this, :preItemIndexDx, nil)
    JR.put(this, :dx, 0)
    JR.put(this, :dy, 0)
    JR.put(this, :maxWidth, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :updateMyFontProcessor, UpdateMyFontProcessor.jnew(this))
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
        JR.rput(this, :processor, Processor.jm_getInstance())
        JR.rput(this, :preItemIndexDx, ItemIndexDx.jm_getInstance())
        
        
        JR.put(this, :maxWidth, 0)
    nil
  end


  def jnew(p_title, p_items, p_formPaintableFactory, p_border, p_adjustedExtraBorder, p_moveForSmallScreen, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) and is_integer(p_border) and is_integer(p_adjustedExtraBorder) and is_boolean(p_moveForSmallScreen) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_title, p_items, p_formPaintableFactory, p_border, p_adjustedExtraBorder, p_moveForSmallScreen, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_title, p_items, p_formPaintableFactory, p_border, p_adjustedExtraBorder, p_moveForSmallScreen, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) and is_integer(p_border) and is_integer(p_adjustedExtraBorder) and is_boolean(p_moveForSmallScreen) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ScrollSelectionForm.jinit(this, p_title, p_items, p_formPaintableFactory, p_border, p_adjustedExtraBorder, p_backgroundBasicColor, p_foregroundBasicColor)
        ScrollCurrentSelectionForm.jinitfields(this)
        JR.put(this, :moveForSmallScreen, p_moveForSmallScreen)
    end)
  end


  def jm_init(this, p_rectangle, p_formType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ScrollSelectionForm, :jm_init, [this, p_rectangle, p_formType])
        l_formTypeFactory = FormTypeFactory.jm_getInstance()
        if (p_formType == JR.get(l_formTypeFactory, :TEMP_HORIZONTAL_FORM)) do
            JR.rput(this, :processor, TempHorizontalFormProcessor.jnew(this))
            JR.rput(this, :preItemIndexDx, TempHorizontalItemIndexDx.jnew(this))
        else
            if (p_formType == JR.get(l_formTypeFactory, :HORIZONTAL_FORM)) do
            JR.rput(this, :processor, HorizontalFormProcessor.jnew(this))
            JR.rput(this, :preItemIndexDx, HorizontalItemIndexDx.jnew(this))
        else
            if (p_formType == JR.get(l_formTypeFactory, :VERTICAL_CENTER_FORM)) do
            JR.rput(this, :processor, VerticalFormProcessor.jnew(this))
            JR.rput(this, :preItemIndexDx, VerticalItemIndexDx.jnew(this))
        else
            if (p_formType == JR.get(l_formTypeFactory, :NULL_FORM_TYPE)) do
            nil
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_formTypeFactory, :UNK), this, JR.get(JR.get(this, :commonStrings), :INIT)])
        end
        end
        end
        end
        JR.rput(this, :myFontProcessor, JR.get(this, :updateMyFontProcessor))
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :myFontProcessor, MyFontProcessor.jm_getInstance())
    end)
  end


  def jm_processTempHorizontalForm(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :dx, JR.add((JR.get(this, :x) - 30), (Bitwise.bsr(JR.call(JR.get(this, :rectangle), :jm_getWidth, []), 1))))
        JR.put(this, :dy, JR.get(this, :y))
    end)
  end


  def jm_processHorizontalForm(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.call(this, :jm_size, [])
        JR.lset(f, :totalWidth, 0)
        JR.lset(f, :item, nil)
        (jloop_n75500 = fn jloop_n75500, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :item, JR.call(this, :jm_get, [l_index]))
            JR.lset(f, :totalWidth, JR.int32(JR.lget(f, :totalWidth) + JR.add(JR.call(JR.lget(f, :item), :jm_getMinimumWidth, []), JR.get(this, :border))))
            jloop_n75500.(jloop_n75500, JR.int32(l_index + 1))
          end
        end
        jloop_n75500.(jloop_n75500, 0))
        JR.put(this, :dx, (JR.add(JR.get(this, :x), (Bitwise.bsr(JR.call(JR.get(this, :rectangle), :jm_getWidth, []), 1))) - (Bitwise.bsr(JR.lget(f, :totalWidth), 1))))
        JR.put(this, :dy, JR.add(JR.get(this, :y), (Bitwise.bsr(JR.call(JR.get(this, :rectangle), :jm_getHeight, []), 1))))
        if JR.get(this, :moveForSmallScreen) do
            l_maxTitleHeight = 175
            if (JR.get(this, :dy) < l_maxTitleHeight) do
                JR.put(this, :dy, l_maxTitleHeight)
            end
        end
    end)
  end


  def jm_processVerticalForm(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :totalHeight, 0)
        l_size = JR.call(this, :jm_size, [])
        JR.lset(f, :item2, nil)
        (jloop_n76057 = fn jloop_n76057, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :item2, JR.call(this, :jm_get, [l_index]))
            if (JR.get(this, :maxWidth) < JR.call(JR.lget(f, :item2), :jm_getMinimumWidth, [])) do
                JR.put(this, :maxWidth, JR.call(JR.lget(f, :item2), :jm_getMinimumWidth, []))
            end
            JR.lset(f, :totalHeight, JR.int32(JR.lget(f, :totalHeight) + JR.add(JR.call(JR.lget(f, :item2), :jm_getMinimumHeight, []), JR.get(this, :border))))
            jloop_n76057.(jloop_n76057, JR.int32(l_index + 1))
          end
        end
        jloop_n76057.(jloop_n76057, 0))
        JR.put(this, :dx, (div((JR.int32(JR.call(JR.get(this, :rectangle), :jm_getWidth, []) - JR.get(this, :maxWidth))), 2)))
        if (JR.call(this, :jm_size, []) > 0) do
            JR.put(this, :dy, JR.add(JR.get(this, :y), (div((JR.int32(JR.call(JR.get(this, :rectangle), :jm_getHeight, []) - JR.lget(f, :totalHeight))), 2))))
            if JR.get(this, :moveForSmallScreen) do
                l_maxTitleHeight = 175
                if (JR.get(this, :dy) < l_maxTitleHeight) do
                    JR.put(this, :dy, l_maxTitleHeight)
                end
            end
        else
            JR.put(this, :dy, JR.get(this, :y))
        end
    end)
  end


  def jm_getXTempHorizontalForm(this, p_index, p_item, p_dx, p_dy) when is_integer(p_index) and is_integer(p_dx) and is_integer(p_dy) do
    _ = this
    JR.call(this, :jm_getDiffX, [p_item])
  end

  def jm_getXTempHorizontalForm(this, a1, a2, a3, a4), do: JR.scall(ScrollSelectionForm, :jm_getXTempHorizontalForm, [this, a1, a2, a3, a4])


  def jm_getXHorizontalForm(this, p_index, p_item, p_dx, p_dy) when is_integer(p_index) and is_integer(p_dx) and is_integer(p_dy) do
    _ = this
    0
  end

  def jm_getXHorizontalForm(this, a1, a2, a3, a4), do: JR.scall(ScrollSelectionForm, :jm_getXHorizontalForm, [this, a1, a2, a3, a4])


  def jm_getXVerticalForm(this, p_index, p_item, p_dx, p_dy) when is_integer(p_index) and is_integer(p_dx) and is_integer(p_dy) do
    _ = this
    JR.add(JR.call(this, :jm_getDiffX, [p_item]), JR.get(this, :halfBorder))
  end

  def jm_getXVerticalForm(this, a1, a2, a3, a4), do: JR.scall(ScrollSelectionForm, :jm_getXVerticalForm, [this, a1, a2, a3, a4])


  def jm_getDiffX(this, p_item) do
    _ = this
    (Bitwise.bsr((JR.int32(JR.get(this, :maxWidth) - JR.call(p_item, :jm_getMinimumWidth, []))), 1))
  end


  def jm_getDx(this) do
    _ = this
    JR.get(this, :dx)
  end


  def jm_getDy(this) do
    _ = this
    JR.get(this, :dy)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :processor), :jm_process, [])
            JR.lset(f, :delta, 0)
            JR.lset(f, :deltaX, JR.call(this, :jm_getDx, []))
            JR.lset(f, :deltaY, JR.call(this, :jm_getDy, []))
            l_size = JR.call(this, :jm_size, [])
            l_formTypeFactory = FormTypeFactory.jm_getInstance()
            JR.lset(f, :item, nil)
            (jloop_n77513 = fn jloop_n77513, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :item, JR.call(this, :jm_get, [l_index]))
                l_diffX = JR.call(JR.get(this, :preItemIndexDx), :jm_getDx, [l_index, JR.lget(f, :item), JR.get(this, :dx), JR.get(this, :dy)])
                if (l_index == JR.call(this, :jm_getSelectedIndex, [])) do
                    JR.lset(f, :delta, JR.call(this, :jm_paintItem, [p_graphics, l_index, JR.lget(f, :item), JR.int32(JR.lget(f, :deltaX) + l_diffX), JR.lget(f, :deltaY)]))
                    JR.call(JR.get(this, :paintable), :jm_paint, [p_graphics, l_index, JR.int32(JR.lget(f, :deltaX) + l_diffX), JR.lget(f, :deltaY)])
                else
                    JR.lset(f, :delta, JR.call(this, :jm_paintUnselectedItem, [p_graphics, l_index, JR.lget(f, :item), JR.int32(JR.lget(f, :deltaX) + l_diffX), JR.lget(f, :deltaY)]))
                    JR.call(JR.get(this, :paintable), :jm_paint, [p_graphics, l_index, JR.int32(JR.lget(f, :deltaX) + l_diffX), JR.lget(f, :deltaY)])
                end
                if (JR.get(this, :formType) == JR.get(l_formTypeFactory, :TEMP_HORIZONTAL_FORM)) do
                    nil
                else
                    if (JR.get(this, :formType) == JR.get(l_formTypeFactory, :HORIZONTAL_FORM)) do
                    JR.lset(f, :deltaX, JR.lget(f, :delta))
                else
                    if (JR.get(this, :formType) == JR.get(l_formTypeFactory, :VERTICAL_CENTER_FORM)) do
                    JR.lset(f, :deltaY, JR.lget(f, :delta))
                else
                    throw({:jexception, JR.exception("Exception", JR.get(l_formTypeFactory, :UNK))})
                end
                end
                end
                jloop_n77513.(jloop_n77513, JR.int32(l_index + 1))
              end
            end
            jloop_n77513.(jloop_n77513, 0))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :canvasStrings), :PAINT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


