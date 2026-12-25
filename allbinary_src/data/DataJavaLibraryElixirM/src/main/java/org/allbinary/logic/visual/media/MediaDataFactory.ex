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
# package org.allbinary.logic.visual.media

defmodule MediaDataFactory do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(MediaDataFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :AVI, nil)
    JR.put(this, :BMP, nil)
    JR.put(this, :CEL, nil)
    JR.put(this, :FITS, nil)
    JR.put(this, :FLI, nil)
    JR.put(this, :GBR, nil)
    JR.put(this, :GIF, nil)
    JR.put(this, :GIH, nil)
    JR.put(this, :JPG, nil)
    JR.put(this, :PIX, nil)
    JR.put(this, :PNG, nil)
    JR.put(this, :PNM, nil)
    JR.put(this, :PSD, nil)
    JR.put(this, :PSP, nil)
    JR.put(this, :PS, nil)
    JR.put(this, :SGI, nil)
    JR.put(this, :SWF, nil)
    JR.put(this, :TGA, nil)
    JR.put(this, :TIFF, nil)
    JR.put(this, :WMF, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :AVI, MediaData.jnew("avi"))
        JR.rput(this, :BMP, MediaData.jnew("bmp"))
        JR.rput(this, :CEL, MediaData.jnew("cel"))
        JR.rput(this, :FITS, MediaData.jnew("fits"))
        JR.rput(this, :FLI, MediaData.jnew("fli"))
        JR.rput(this, :GBR, MediaData.jnew("gbr"))
        JR.rput(this, :GIF, MediaData.jnew("gif"))
        JR.rput(this, :GIH, MediaData.jnew("gih"))
        JR.rput(this, :JPG, MediaData.jnew("jpg"))
        JR.rput(this, :PIX, MediaData.jnew("pix"))
        JR.rput(this, :PNG, MediaData.jnew("png"))
        JR.rput(this, :PNM, MediaData.jnew("pnm"))
        JR.rput(this, :PSD, MediaData.jnew("psd"))
        JR.rput(this, :PSP, MediaData.jnew("psp"))
        JR.rput(this, :PS, MediaData.jnew("ps"))
        JR.rput(this, :SGI, MediaData.jnew("SGI"))
        JR.rput(this, :SWF, MediaData.jnew("swf"))
        JR.rput(this, :TGA, MediaData.jnew("tga"))
        JR.rput(this, :TIFF, MediaData.jnew("tiff"))
        JR.rput(this, :WMF, MediaData.jnew("wmf"))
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
    MediaDataFactory.jstatic_instance()
  end
end


