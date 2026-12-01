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
# package org.allbinary.media.image.ImageUtil

defmodule ImageUtil_Anon_drawTransformedImage_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: PaintListener
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paintControl), do: PaintEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :dx, 0)
    JR.put(this, :dy, 0)
    JR.put(this, :image, nil)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_dx, p_dy, p_image, p_width, p_height) when is_integer(p_dx) and is_integer(p_dy) and is_integer(p_width) and is_integer(p_height) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_dx, p_dy, p_image, p_width, p_height)
    this
  end

  def jinit(this, p_dx, p_dy, p_image, p_width, p_height) when is_integer(p_dx) and is_integer(p_dy) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
      JR.lset(f, :image, p_image)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
        PaintListener.jinit(this)
        ImageUtil_Anon_drawTransformedImage_1.jinitfields(this)
        JR.put(this, :dx, JR.lget(f, :dx))
        JR.put(this, :dy, JR.lget(f, :dy))
        JR.put(this, :image, JR.lget(f, :image))
        JR.put(this, :width, JR.lget(f, :width))
        JR.put(this, :height, JR.lget(f, :height))
    end)
  end


  def jm_paintControl(this, p_event) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :event, p_event)
        JR.lset(f, :gc, JR.get(JR.lget(f, :event), :gc))
        JR.lset(f, :affineTransform, Transform.jnew(JR.call(JR.lget(f, :gc), :jm_getDevice, [])))
        JR.call(JR.lget(f, :affineTransform), :jm_translate, [JR.get(this, :dx), JR.get(this, :dy)])
        JR.call(JR.lget(f, :gc), :jm_setAntialias, [SWT.jstatic_ON()])
        JR.call(JR.lget(f, :gc), :jm_setInterpolation, [SWT.jstatic_HIGH()])
        JR.call(JR.lget(f, :gc), :jm_drawImage, [JR.get(this, :image), 0, 0, JR.get(JR.call(JR.get(this, :image), :jm_getBounds, []), :width), JR.get(JR.call(JR.get(this, :image), :jm_getBounds, []), :height), 0, 0, JR.get(this, :width), JR.get(this, :height)])
    end)
  end
end


