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
# package org.allbinary.graphics.opengles

defmodule OpenGLESStrings do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_set), do: GL10
  def jparam_type(:jm_stringWidth), do: String
  def jparam_type(_), do: nil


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


  def jm_set(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_initFont(this, p_gl, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_update(this, p_gl, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_drawChar(this, p_gl, p_graphics, p_character, p_x, p_y, p_anchor) when is_integer(p_character) and is_integer(p_x) and is_integer(p_y) and is_integer(p_anchor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :graphics, p_graphics)
      JR.lset(f, :character, p_character)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :anchor, p_anchor)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_drawChars(this, p_gl, p_graphics, p_data, p_offset, p_length, p_x, p_y, p_anchor) when is_integer(p_offset) and is_integer(p_length) and is_integer(p_x) and is_integer(p_y) and is_integer(p_anchor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :graphics, p_graphics)
      JR.lset(f, :data, p_data)
      JR.lset(f, :offset, p_offset)
      JR.lset(f, :length, p_length)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :anchor, p_anchor)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_drawString(this, p_gl, p_graphics, p_string, p_x, p_y, p_anchor) when (is_binary(p_string) or is_nil(p_string)) and is_integer(p_x) and is_integer(p_y) and is_integer(p_anchor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :graphics, p_graphics)
      JR.lset(f, :string, p_string)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :anchor, p_anchor)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_drawSubstring(this, p_gl, p_graphics, p_string, p_offset, p_len, p_x, p_y, p_anchor) when (is_binary(p_string) or is_nil(p_string)) and is_integer(p_offset) and is_integer(p_len) and is_integer(p_x) and is_integer(p_y) and is_integer(p_anchor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :graphics, p_graphics)
      JR.lset(f, :string, p_string)
      JR.lset(f, :offset, p_offset)
      JR.lset(f, :len, p_len)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
      JR.lset(f, :anchor, p_anchor)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_charWidth(this, p_ch) when is_integer(p_ch) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :ch, p_ch)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_charsWidth(this, p_ch, p_offset, p_length) when is_integer(p_offset) and is_integer(p_length) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :ch, p_ch)
      JR.lset(f, :offset, p_offset)
      JR.lset(f, :length, p_length)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_stringWidth(this, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :string, p_string)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_stringWidth(this, p_string, p_offset, p_len) when (is_binary(p_string) or is_nil(p_string)) and is_integer(p_offset) and is_integer(p_len) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :string, p_string)
      JR.lset(f, :offset, p_offset)
      JR.lset(f, :len, p_len)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end
end


