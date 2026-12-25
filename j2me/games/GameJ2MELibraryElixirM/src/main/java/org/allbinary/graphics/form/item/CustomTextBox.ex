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
# package org.allbinary.graphics.form.item

defmodule CustomTextBox do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GameCommandCanvas
  def jinterfaces(), do: [RawKeyEventListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :textFieldItem, nil)
    JR.put(this, :inputFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :inputFactory, InputFactory.jm_getInstance())
    nil
  end


  def jnew(p_cmdListener, p_label, p_text, p_maxSize, p_constraints, p_font, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_label) or is_nil(p_label)) and (is_binary(p_text) or is_nil(p_text)) and is_integer(p_maxSize) and is_integer(p_constraints) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_cmdListener, p_label, p_text, p_maxSize, p_constraints, p_font, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_cmdListener, p_label, p_text, p_maxSize, p_constraints, p_font, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_label) or is_nil(p_label)) and (is_binary(p_text) or is_nil(p_text)) and is_integer(p_maxSize) and is_integer(p_constraints) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GameCommandCanvas.jinit(this, p_cmdListener, p_label, p_backgroundBasicColor, p_foregroundBasicColor)
        CustomTextBox.jinitfields(this)
        l_stringUtil = StringUtil.jm_getInstance()
        l_textFieldItem = ABTextFieldItem.jnew(this, TextItemVisitor.jnew(), JR.get(l_stringUtil, :EMPTY_STRING), JR.get(l_stringUtil, :EMPTY_STRING), p_maxSize, 0, JR.get(l_stringUtil, :EMPTY_STRING), p_font, p_backgroundBasicColor, p_foregroundBasicColor)
        JR.call(l_textFieldItem, :jm_setString, [p_text])
        JR.rput(this, :textFieldItem, l_textFieldItem)
        JR.call(this, :jm_setTitle, [p_label])
    end)
  end


  def jm_submit(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onEventRaw(this, p_keyCode, p_deviceId, p_repeated) when is_integer(p_keyCode) and is_integer(p_deviceId) and is_boolean(p_repeated) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :commonStrings), :START)]), :jm_appendint, [p_keyCode]), :jm_toString, []), this, "onEvent"])
        JR.call(this, :jm_keyPressedByDevice, [p_keyCode, p_deviceId])
    end)
  end

  def jm_onEventRaw(this, a1, a2, a3), do: JR.scall(GameCommandCanvas, :jm_onEventRaw, [this, a1, a2, a3])


  def jm_keyPressed(this, p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_keyPressedByDevice, [p_keyCode, 0])
    end)
  end

  def jm_keyPressed(this, a1), do: JR.scall(GameCommandCanvas, :jm_keyPressed, [this, a1])


  def jm_keyReleased(this, p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_keyReleasedByDevice, [p_keyCode, 0])
    end)
  end

  def jm_keyReleased(this, a1), do: JR.scall(GameCommandCanvas, :jm_keyReleased, [this, a1])


  def jm_keyRepeated(this, p_keyCode) when is_integer(p_keyCode) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_keyRepeatedByDevice, [p_keyCode, 0])
    end)
  end

  def jm_keyRepeated(this, a1), do: JR.scall(GameCommandCanvas, :jm_keyRepeated, [this, a1])


  def jm_keyPressedByDevice(this, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_appendint, [p_keyCode]), :jm_toString, []), this, JR.get(JR.get(this, :gameInputStrings), :KEY_PRESSED)])
            l_platformKeyFactory = PlatformKeyFactory.jm_getInstance()
            l_input = JR.call(JR.get(this, :inputFactory), :jm_getInstanceById, [p_keyCode])
            if JR.call(l_platformKeyFactory, :jm_isSubmission, [l_input]) do
                JR.call(this, :jm_submit, [])
            else
                JR.call(JR.get(this, :textFieldItem), :jm_keyPressed, [p_keyCode])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :gameInputStrings), :KEY_PRESSED), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_keyPressedByDevice(this, a1, a2), do: JR.scall(GameCommandCanvas, :jm_keyPressedByDevice, [this, a1, a2])


  def jm_keyReleasedByDevice(this, p_keyCode, p_deviceId) when is_integer(p_keyCode) and is_integer(p_deviceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_keyReleasedByDevice(this, a1, a2), do: JR.scall(GameCommandCanvas, :jm_keyReleasedByDevice, [this, a1, a2])


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_graphics, :jm_setColor, [JR.get(this, :backgroundColor)])
        JR.call(p_graphics, :jm_fillRect, [0, 0, JR.call(JR.get(this, :displayInfo), :jm_getLastWidth, []), JR.call(JR.get(this, :displayInfo), :jm_getLastHeight, [])])
        JR.call(p_graphics, :jm_setColor, [JR.get(this, :foregroundColor)])
        if !J2MEUtil.jm_isJ2ME() do
            JR.call(p_graphics, :jm_drawString, [JR.call(this, :jm_getTitle, []), 8, 1, 0])
        end
        JR.call(this, :jm_paintXY, [p_graphics, 8, JR.int32(JR.call(JR.call(p_graphics, :jm_getFont, []), :jm_getHeight, []) + 2)])
        JR.scall(GameCommandCanvas, :jm_paint, [this, p_graphics])
    end)
  end


  def jm_paintXY(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :textFieldItem), :jm_paintXY, [p_graphics, p_x, p_y])
    end)
  end

  def jm_paintXY(this, a1, a2, a3), do: JR.scall(GameCommandCanvas, :jm_paintXY, [this, a1, a2, a3])


  def jm_getTextFieldItem(this) do
    _ = this
    JR.get(this, :textFieldItem)
  end
end


