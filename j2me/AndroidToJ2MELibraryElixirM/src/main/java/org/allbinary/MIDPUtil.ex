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
# package org.allbinary

#like microemu-playn, so the languages without overloading can be generated. The J2ME version uses the MIDP overloads.
defmodule MIDPUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_createImageFromInputStream), do: J.InputStream
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(MIDPUtil.jnew()) end)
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

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    MIDPUtil.jstatic_instance()
  end


  def jm_createImageWH(this, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    _ = this
    MidpImage.jm_createImageWH(p_width, p_height)
  end


  def jm_createImageFromByteArray(this, p_imageData, p_imageOffset, p_imageLength) when is_integer(p_imageOffset) and is_integer(p_imageLength) do
    _ = this
    MidpImage.jm_createImageFromByteArray(p_imageData, p_imageOffset, p_imageLength)
  end


  def jm_createImageFromInputStream(this, p_inputStream) do
    _ = this
    MidpImage.jm_createImageFromInputStream(p_inputStream)
  end


  def jm_createPlayerFromInputStream(this, p_inputStream, p_type) when (is_binary(p_type) or is_nil(p_type)) do
    _ = this
    Manager.jm_createPlayerFromInputStream(p_inputStream, p_type)
  end


  def jm_appendItem(this, p_form, p_item) do
    _ = this
    JR.call(p_form, :jm_appendItem, [p_item])
  end
end


