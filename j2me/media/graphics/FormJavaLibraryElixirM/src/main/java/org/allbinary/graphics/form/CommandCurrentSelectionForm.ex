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

defmodule CommandCurrentSelectionForm do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ScrollCurrentSelectionForm
  def jinterfaces(), do: [UpdateMyFontInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_updateMeasurement), do: Graphics
  def jparam_type(:jm_append), do: ABCustomItem
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil

def jstatic_BUTTON_GAP(), do: 3
  def jstatic_set_BUTTON_GAP(value), do: JR.static_put(__MODULE__, :BUTTON_GAP, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :commandFormColors, nil)
    JR.put(this, :selectedAnimationArray, nil)
    JR.put(this, :unSelectedAnimationArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commandFormColors, CommandFormColors.jm_getInstance())
        JR.rput(this, :selectedAnimationArray, JR.anew(16, nil))
        JR.rput(this, :unSelectedAnimationArray, JR.anew(16, nil))
    nil
  end


  def jm_centeredLeft(this, p_width) when is_integer(p_width) do
    _ = this
    div((JR.int32(JR.call(JR.get(this, :rectangle), :jm_getMaxX, []) - p_width)), 2)
  end

  def jm_centeredLeft(this, a1), do: JR.scall(ScrollCurrentSelectionForm, :jm_centeredLeft, [this, a1])


  def jm_getXVerticalForm(this, p_index, p_item, p_dx, p_dy) when is_integer(p_index) and is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_buttonWidth = (JR.add(JR.call(p_item, :jm_getMinimumWidth, []), JR.get(this, :border)) - CommandCurrentSelectionForm.jstatic_BUTTON_GAP())
        throw({:jreturn, JR.add(JR.add(JR.int32(__MODULE__.jm_centeredLeft(this, l_buttonWidth) - p_dx), JR.get(this, :halfBorder)), CommandCurrentSelectionForm.jstatic_BUTTON_GAP())})
    end)
  end

  def jm_getXVerticalForm(this, a1, a2, a3, a4), do: JR.scall(ScrollCurrentSelectionForm, :jm_getXVerticalForm, [this, a1, a2, a3, a4])


  def jm_getSelectedIndexForPointVerticalDx(this, p_index, p_item, p_dx, p_dy) when is_integer(p_index) and is_integer(p_dx) and is_integer(p_dy) do
    _ = this
    __MODULE__.jm_centeredLeft(this, JR.add(JR.call(p_item, :jm_getMinimumWidth, []), JR.get(this, :border)))
  end

  def jm_getSelectedIndexForPointVerticalDx(this, a1, a2, a3, a4), do: JR.scall(ScrollCurrentSelectionForm, :jm_getSelectedIndexForPointVerticalDx, [this, a1, a2, a3, a4])


  def jnew(p_title, p_items, p_border, p_moveForSmallScreen, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) and is_integer(p_border) and is_boolean(p_moveForSmallScreen) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_title, p_items, p_border, p_moveForSmallScreen, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_title, p_items, p_border, p_moveForSmallScreen, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) and is_integer(p_border) and is_boolean(p_moveForSmallScreen) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ScrollCurrentSelectionForm.jinit(this, p_title, p_items, ItemPaintableFactory.jm_getInstance(), p_border, -3, p_moveForSmallScreen, p_backgroundBasicColor, p_foregroundBasicColor)
        CommandCurrentSelectionForm.jinitfields(this)
        __MODULE__.jm_initAnimations(this)
        __MODULE__.jm_addAll(this, p_items)
    end)
  end


  def jm_updateMeasurement(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_updateAll(this, p_graphics, JR.call(this, :jm_getAllitems, []))
        JR.scall(ScrollCurrentSelectionForm, :jm_updateMeasurement, [this, p_graphics])
    end)
  end


  def jm_initAnimations(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_nullAnimation = JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0])
        JR.lset(f, :index, JR.alength(JR.get(this, :selectedAnimationArray)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.aset(JR.get(this, :selectedAnimationArray), JR.lget(f, :index), l_nullAnimation)
        end)
        JR.lset(f, :index, JR.alength(JR.get(this, :unSelectedAnimationArray)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.aset(JR.get(this, :unSelectedAnimationArray), JR.lget(f, :index), l_nullAnimation)
        end)
    end)
  end


  def jm_addAll(this, p_items) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.alength(p_items))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            __MODULE__.jm_addAt(this, JR.lget(f, :index), JR.aget(p_items, JR.lget(f, :index)))
        end)
    end)
  end


  def jm_addAt(this, p_index, p_item) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_basicColorFactory = BasicColorFactory.jm_getInstance()
        l_buttonColor = JR.get(l_basicColorFactory, :TRANSPARENT_GREY)
        l_selectedButtonColor = JR.get(l_basicColorFactory, :TRANSPARENT_RED)
        l_width = JR.call(p_item, :jm_getMinimumWidth, [])
        l_height = JR.call(p_item, :jm_getMinimumHeight, [])
        JR.lset(f, :adjustedBorder, CommandCurrentSelectionForm.jstatic_BUTTON_GAP())
        l_offset = -(JR.add(JR.get(this, :halfBorder), JR.lget(f, :adjustedBorder)))
        l_rectWidth = (JR.add(l_width, JR.get(this, :border)) - JR.lget(f, :adjustedBorder))
        l_rectHeight = (JR.add(l_height, JR.get(this, :border)) - JR.lget(f, :adjustedBorder))
        if (J2MEUtil.jm_isJ2ME() || J2MEUtil.jm_isHTML()) do
            JR.aset(JR.get(this, :selectedAnimationArray), p_index, RectangleAdjustedAnimation.jnew(l_rectWidth, l_rectHeight, l_offset, l_offset, l_selectedButtonColor))
        else
            JR.aset(JR.get(this, :selectedAnimationArray), p_index, RectangleFilledAdjustedAnimation.jnew(l_rectWidth, l_rectHeight, l_offset, l_offset, l_selectedButtonColor))
        end
        JR.lset(f, :adjustedBorder, 4)
        if (J2MEUtil.jm_isJ2ME() || J2MEUtil.jm_isHTML()) do
            JR.aset(JR.get(this, :unSelectedAnimationArray), p_index, RectangleAdjustedAnimation.jnew(l_rectWidth, l_rectHeight, l_offset, l_offset, l_buttonColor))
        else
            JR.aset(JR.get(this, :unSelectedAnimationArray), p_index, RectangleFilledAdjustedAnimation.jnew(l_rectWidth, l_rectHeight, l_offset, l_offset, l_buttonColor))
        end
    end)
  end

  def jm_addAt(this, a1, a2), do: JR.scall(ScrollCurrentSelectionForm, :jm_addAt, [this, a1, a2])


  def jm_updateAll(this, p_graphics, p_items) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.alength(p_items))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.call(JR.aget(p_items, JR.lget(f, :index)), :jm_preMeasurement, [p_graphics])
            __MODULE__.jm_updateAt(this, JR.lget(f, :index), JR.aget(p_items, JR.lget(f, :index)))
        end)
    end)
  end


  def jm_updateAt(this, p_index, p_item) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_basicColorFactory = BasicColorFactory.jm_getInstance()
        l_buttonColor = JR.get(l_basicColorFactory, :TRANSPARENT_GREY)
        l_selectedButtonColor = JR.get(l_basicColorFactory, :TRANSPARENT_RED)
        l_width = JR.call(p_item, :jm_getMinimumWidth, [])
        l_height = JR.call(p_item, :jm_getMinimumHeight, [])
        JR.lset(f, :adjustedBorder, CommandCurrentSelectionForm.jstatic_BUTTON_GAP())
        l_offset = -(JR.add(JR.get(this, :halfBorder), JR.lget(f, :adjustedBorder)))
        l_rectWidth = (JR.add(l_width, JR.get(this, :border)) - JR.lget(f, :adjustedBorder))
        l_rectHeight = (JR.add(l_height, JR.get(this, :border)) - JR.lget(f, :adjustedBorder))
        if (J2MEUtil.jm_isJ2ME() || J2MEUtil.jm_isHTML()) do
            JR.lset(f, :rectangleAdjustedAnimation, JR.aget(JR.get(this, :selectedAnimationArray), p_index))
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setWidth, [l_rectWidth])
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setHeight, [l_rectHeight])
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setOffsetX, [l_offset])
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setOffsetY, [l_offset])
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setBasicColorP, [l_selectedButtonColor])
        else
            JR.lset(f, :rectangleAdjustedAnimation, JR.aget(JR.get(this, :selectedAnimationArray), p_index))
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setWidth, [l_rectWidth])
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setHeight, [l_rectHeight])
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setOffsetX, [l_offset])
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setOffsetY, [l_offset])
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setBasicColorP, [l_selectedButtonColor])
        end
        JR.lset(f, :adjustedBorder, 4)
        if (J2MEUtil.jm_isJ2ME() || J2MEUtil.jm_isHTML()) do
            JR.lset(f, :rectangleAdjustedAnimation, JR.aget(JR.get(this, :unSelectedAnimationArray), p_index))
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setWidth, [l_rectWidth])
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setHeight, [l_rectHeight])
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setOffsetX, [l_offset])
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setOffsetY, [l_offset])
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setBasicColorP, [l_buttonColor])
        else
            JR.lset(f, :rectangleAdjustedAnimation, JR.aget(JR.get(this, :unSelectedAnimationArray), p_index))
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setWidth, [l_rectWidth])
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setHeight, [l_rectHeight])
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setOffsetX, [l_offset])
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setOffsetY, [l_offset])
            JR.call(JR.lget(f, :rectangleAdjustedAnimation), :jm_setBasicColorP, [l_buttonColor])
        end
    end)
  end

  def jm_updateAt(this, a1, a2), do: JR.scall(ScrollCurrentSelectionForm, :jm_updateAt, [this, a1, a2])


  def jm_getSelectedCommand(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_index = JR.scall(ScrollCurrentSelectionForm, :jm_getSelectedIndex, [this])
        l_commandTextItem = JR.call(this, :jm_get, [l_index])
        throw({:jreturn, JR.call(l_commandTextItem, :jm_getCommand, [])})
    end)
  end


  def jm_append(this, p_item) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_result = JR.scall(ScrollCurrentSelectionForm, :jm_append, [this, p_item])
        __MODULE__.jm_addAt(this, l_result, p_item)
        throw({:jreturn, l_result})
    end)
  end


  def jm_delete(this, p_itemNum) when is_integer(p_itemNum) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ScrollCurrentSelectionForm, :jm_delete, [this, p_itemNum])
    end)
  end

  def jm_delete(this, a1), do: JR.scall(ScrollCurrentSelectionForm, :jm_delete, [this, a1])


  def jm_deleteAll(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_initAnimations(this)
        JR.scall(ScrollCurrentSelectionForm, :jm_deleteAll, [this])
    end)
  end


  def jm_insert(this, p_itemNum, p_item) when is_integer(p_itemNum) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ScrollCurrentSelectionForm, :jm_insert, [this, p_itemNum, p_item])
    end)
  end

  def jm_insert(this, a1, a2), do: JR.scall(ScrollCurrentSelectionForm, :jm_insert, [this, a1, a2])


  def jm_set(this, p_itemNum, p_item) when is_integer(p_itemNum) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ScrollCurrentSelectionForm, :jm_set, [this, p_itemNum, p_item])
    end)
  end

  def jm_set(this, a1, a2), do: JR.scall(ScrollCurrentSelectionForm, :jm_set, [this, a1, a2])


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :myFontProcessor), :jm_process, [p_graphics])
        JR.scall(ScrollCurrentSelectionForm, :jm_paint, [this, p_graphics])
    end)
  end


  def jm_paintButton(this, p_graphics, p_index, p_item, p_x, p_y, p_buttonBasicColor) when is_integer(p_index) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_offset = JR.add(JR.get(this, :halfBorder), CommandCurrentSelectionForm.jstatic_BUTTON_GAP())
        l_width = (JR.add(JR.call(p_item, :jm_getMinimumWidth, []), JR.get(this, :border)) - CommandCurrentSelectionForm.jstatic_BUTTON_GAP())
        l_height = (JR.add(JR.call(p_item, :jm_getMinimumHeight, []), JR.get(this, :border)) - CommandCurrentSelectionForm.jstatic_BUTTON_GAP())
        JR.call(p_graphics, :jm_setColor, [JR.call(p_buttonBasicColor, :jm_intValue, [])])
        JR.call(p_graphics, :jm_fillRect, [JR.int32(p_x - l_offset), JR.int32(p_y - l_offset), l_width, l_height])
        JR.call(p_graphics, :jm_setColor, [JR.call(JR.call(JR.get(this, :commandFormColors), :jm_getTextBasicColor, []), :jm_intValue, [])])
        JR.call(p_graphics, :jm_drawRect, [JR.int32(p_x - l_offset), JR.int32(p_y - l_offset), l_width, l_height])
        JR.call(p_item, :jm_paintUnselected, [p_graphics, JR.int32(JR.int32(p_x - l_offset) + (Bitwise.bsr((JR.int32(l_width - JR.call(JR.call(p_graphics, :jm_getFont, []), :jm_stringWidth, [JR.call(p_item, :jm_getLabel, [])]))), 1))), JR.int32(JR.int32(p_y - l_offset) + (Bitwise.bsr((JR.int32(l_height - JR.call(p_item, :jm_getMinimumHeight, []))), 1)))])
        throw({:jreturn, JR.call(JR.get(this, :scrollSelectionFormFormTypeItemIndexPaintable), :jm_paint, [p_graphics, p_index, p_item, p_x, p_y])})
    end)
  end

  def jm_paintButton(this, a1, a2, a3, a4, a5, a6), do: JR.scall(ScrollCurrentSelectionForm, :jm_paintButton, [this, a1, a2, a3, a4, a5, a6])


  def jm_paintItem(this, p_graphics, p_index, p_item, p_x, p_y) when is_integer(p_index) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :commandFormColors), :jm_isSet, []) do
            throw({:jreturn, __MODULE__.jm_paintButton(this, p_graphics, p_index, p_item, p_x, p_y, JR.call(JR.get(this, :commandFormColors), :jm_getSelectedButtonBasicColor, []))})
        end
        JR.call(JR.aget(JR.get(this, :selectedAnimationArray), p_index), :jm_paintXY, [p_graphics, p_x, p_y])
        throw({:jreturn, JR.scall(ScrollCurrentSelectionForm, :jm_paintItem, [this, p_graphics, p_index, p_item, p_x, p_y])})
    end)
  end

  def jm_paintItem(this, a1, a2, a3, a4, a5), do: JR.scall(ScrollCurrentSelectionForm, :jm_paintItem, [this, a1, a2, a3, a4, a5])


  def jm_paintUnselectedItem(this, p_graphics, p_index, p_item, p_x, p_y) when is_integer(p_index) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :commandFormColors), :jm_isSet, []) do
            throw({:jreturn, __MODULE__.jm_paintButton(this, p_graphics, p_index, p_item, p_x, p_y, JR.call(JR.get(this, :commandFormColors), :jm_getButtonBasicColor, []))})
        end
        JR.call(JR.aget(JR.get(this, :unSelectedAnimationArray), p_index), :jm_paintXY, [p_graphics, p_x, p_y])
        throw({:jreturn, JR.scall(ScrollCurrentSelectionForm, :jm_paintUnselectedItem, [this, p_graphics, p_index, p_item, p_x, p_y])})
    end)
  end

  def jm_paintUnselectedItem(this, a1, a2, a3, a4, a5), do: JR.scall(ScrollCurrentSelectionForm, :jm_paintUnselectedItem, [this, a1, a2, a3, a4, a5])
end


