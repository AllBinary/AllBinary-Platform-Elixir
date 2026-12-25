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
# package org.allbinary.media.image

defmodule ImageUnifierUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(ImageUnifierUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :imageUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :imageUtil, ImageUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    ImageUnifierUtil.jstatic_instance()
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getDefaultConfiguration(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_ge = GraphicsEnvironment.jm_getLocalGraphicsEnvironment()
        l_gd = JR.call(l_ge, :jm_getDefaultScreenDevice, [])
        throw({:jreturn, JR.call(l_gd, :jm_getDefaultConfiguration, [])})
    end)
  end


  def jm_getImage(this, p_bufferedImageArray, p_imageUnifierProperties) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_newBufferedImage = JR.call(JR.get(this, :imageUtil), :jm_create, [JR.call(p_imageUnifierProperties, :jm_getWidth, []), JR.call(p_imageUnifierProperties, :jm_getHeight, [])])
        l_commonLabels = CommonLabels.jm_getInstance()
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Setting Image - " <> JR.str(JR.get(l_commonLabels, :WIDTH_LABEL)) <> JR.str(JR.call(l_newBufferedImage, :jm_getWidth, [])) <> JR.str(JR.get(l_commonLabels, :HEIGHT_LABEL)) <> JR.str(JR.call(l_newBufferedImage, :jm_getHeight, [])), this, "getImage"])
        l_g = JR.call(l_newBufferedImage, :jm_createGraphics, [])
        JR.lset(f, :columnIndex, 0)
        JR.lset(f, :rowIndex, 0)
        (jloop_n70059 = fn jloop_n70059, l_index ->
          if (l_index < JR.alength(p_bufferedImageArray)) do
            l_x = JR.int32(JR.call(JR.call(JR.call(p_imageUnifierProperties, :jm_getImageUnifierCell, []), :jm_getWidth, []), :jm_intValue, []) * JR.lpostinc(f, :columnIndex, 1, :int32))
            l_y = JR.int32(JR.call(JR.call(JR.call(p_imageUnifierProperties, :jm_getImageUnifierCell, []), :jm_getHeight, []), :jm_intValue, []) * JR.lget(f, :rowIndex))
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Adding Image: " <> JR.str(l_index) <> " x: " <> JR.str(l_x) <> " y: " <> JR.str(l_y), this, "getImage"])
            JR.call(l_g, :jm_drawImage, [JR.aget(p_bufferedImageArray, l_index), l_x, l_y, JR.call(JR.call(JR.call(p_imageUnifierProperties, :jm_getImageUnifierCell, []), :jm_getWidth, []), :jm_intValue, []), JR.call(JR.call(JR.call(p_imageUnifierProperties, :jm_getImageUnifierCell, []), :jm_getHeight, []), :jm_intValue, []), nil])
            l_totalColumnsMinusOne = (JR.int32(JR.call(JR.call(p_imageUnifierProperties, :jm_getColumns, []), :jm_intValue, []) - 1))
            if (JR.lget(f, :columnIndex) > l_totalColumnsMinusOne) do
                JR.lpostinc(f, :rowIndex, 1, :int32)
                JR.lset(f, :columnIndex, 0)
            end
            jloop_n70059.(jloop_n70059, JR.int32(l_index + 1))
          end
        end
        jloop_n70059.(jloop_n70059, 0))
        JR.call(l_g, :jm_dispose, [])
        throw({:jreturn, l_newBufferedImage})
    end)
  end
end


