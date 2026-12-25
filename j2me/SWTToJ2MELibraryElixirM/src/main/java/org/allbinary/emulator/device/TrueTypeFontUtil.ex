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
# package org.allbinary.emulator.device

#TTF
defmodule TrueTypeFontUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: TrueTypeFontUtilBase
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TrueTypeFontUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :preResourceImageUtil, nil)
    JR.put(this, :widthFloatArray, nil)
    JR.put(this, :fontImage, nil)
    JR.put(this, :widthScale, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :preResourceImageUtil, PreResourceImageUtil.jm_getInstance())
        
        JR.rput(this, :fontImage, OpenGLESImage.jstatic_NULL_OPENGL_IMAGE())
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    TrueTypeFontUtil.jstatic_instance()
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
        TrueTypeFontUtilBase.jinit(this, 2)
        TrueTypeFontUtil.jinitfields(this)
        if AvianUtil.jm_isAvian() do
            JR.rput(this, :widthFloatArray, JR.afloats([1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 961.0, 961.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 952.0, 952.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0]))
        else
            JR.rput(this, :widthFloatArray, JR.afloats([1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0]))
        end
        JR.put(this, :widthScale, JR.f32((if ((JR.get(this, :scale) == 2)), do: JR.f32(1.2), else: 1.0)))
    end)
  end


  def jm_getFontBitmapGL(this, p_gl, p_filename, p_cellSize, p_basicColor) when (is_binary(p_filename) or is_nil(p_filename)) and is_integer(p_cellSize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.get(this, :fontImage) == OpenGLESImage.jstatic_NULL_OPENGL_IMAGE()) do
                l_canvasStrings = CanvasStrings.jm_getInstance()
                l_openGLCapabilities = OpenGLCapabilities.jm_getInstance()
                if (JR.call(l_openGLCapabilities, :jm_isTextureSizeValid, [1024]) && (JR.get(this, :scale) == 2)) do
                    l_FONT_ATLAS_1024 = "/font_1024.png"
                    JR.lset(f, :image, MidpImage.jm_createImageFromInputStream(JR.call(ResourceUtil.jm_getInstance(), :jm_getResourceAsStream, [l_FONT_ATLAS_1024])))
                    JR.call(JR.lget(f, :image), :jm_setName, [JR.get(l_canvasStrings, :FONT_ATLAS)])
                    JR.rput(this, :fontImage, JR.call(JR.get(this, :preResourceImageUtil), :jm_encapsulate, [JR.lget(f, :image)]))
                else
                    if JR.call(l_openGLCapabilities, :jm_isTextureSizeValid, [512]) do
                    JR.lset(f, :FONT_ATLAS_512, "/font_512.png")
                    JR.lset(f, :image, MidpImage.jm_createImageFromInputStream(JR.call(ResourceUtil.jm_getInstance(), :jm_getResourceAsStream, [JR.lget(f, :FONT_ATLAS_512)])))
                    JR.call(JR.lget(f, :image), :jm_setName, [JR.get(l_canvasStrings, :FONT_ATLAS)])
                    JR.rput(this, :fontImage, JR.call(JR.get(this, :preResourceImageUtil), :jm_encapsulate, [JR.lget(f, :image)]))
                else
                    JR.lset(f, :FONT_ATLAS_512, "/font_512.png")
                    JR.lset(f, :image, MidpImage.jm_createImageFromInputStream(JR.call(ResourceUtil.jm_getInstance(), :jm_getResourceAsStream, [JR.lget(f, :FONT_ATLAS_512)])))
                    JR.call(JR.lget(f, :image), :jm_setName, [JR.get(l_canvasStrings, :FONT_ATLAS)])
                    JR.rput(this, :fontImage, JR.call(JR.get(this, :preResourceImageUtil), :jm_encapsulate, [JR.lget(f, :image)]))
                end
                end
                throw({:jreturn, JR.get(this, :fontImage)})
            else
                throw({:jreturn, JR.get(this, :fontImage)})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            PreLogUtil.jm_putOE(JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :EXCEPTION), JR.lget(f, :e))
            throw({:jexception, JR.exception("RuntimeException", "")})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_getFontBitmapGL(this, a1, a2, a3, a4), do: JR.scall(TrueTypeFontUtilBase, :jm_getFontBitmapGL, [this, a1, a2, a3, a4])


  def jm_saveFontAtlasAsFile(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_image = JR.call(this, :jm_getFontBitmap, [nil, JR.get(this, :cellSize), JR.get(BasicColorFactory.jm_getInstance(), :WHITE)])
        l_imageLoader = ImageLoader.jnew()
        l_width = JR.call(l_image, :jm_getWidth, [])
        l_height = JR.call(l_image, :jm_getHeight, [])
        l_pixels = JR.anew(JR.int32(l_width * l_height), 0, "I")
        JR.call(l_image, :jm_getRGB, [l_pixels, 0, l_width, 0, 0, l_width, l_height])
        l_imageData = ImageData.jnew(l_width, l_height, 32, PaletteData.jnew(JR.int32(0xFF0000), JR.int32(0xFF00), JR.int32(0xFF)))
        (jloop_n82465 = fn jloop_n82465, l_index ->
          if (l_index < JR.alength(l_pixels)) do
            JR.aset(l_pixels, l_index, Bitwise.band(JR.aget(l_pixels, l_index), JR.int32(0xFFFFFF)))
            jloop_n82465.(jloop_n82465, JR.int32(l_index + 1))
          end
        end
        jloop_n82465.(jloop_n82465, 0))
        (jloop_n82580 = fn jloop_n82580, l_row ->
          if (l_row < l_height) do
            JR.call(l_imageData, :jm_setPixels, [0, l_row, l_width, l_pixels, JR.int32(l_row * l_width)])
            jloop_n82580.(jloop_n82580, JR.int32(l_row + 1))
          end
        end
        jloop_n82580.(jloop_n82580, 0))
        JR.put(l_imageData, :transparentPixel, JR.call(l_imageData, :jm_getPixel, [0, 0]))
        JR.rput(l_imageLoader, :data, JR.afrom([l_imageData]))
        JR.call(l_imageLoader, :jm_save, [JR.str(JR.get(CommonSeps.jm_getInstance(), :PERIOD)) <> JR.str(JR.get(CanvasStrings.jm_getInstance(), :FONT_ATLAS)), SWT.jstatic_IMAGE_PNG()])
    end)
  end


  def jm_getFontBitmap(this, p_filename, p_cellSize, p_basicColor) when (is_binary(p_filename) or is_nil(p_filename)) and is_integer(p_cellSize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_cellsPerRow2 = (JR.get(this, :CELLS_PER_ROW) * 2)
        l_cellsPerRow3 = (JR.get(this, :CELLS_PER_ROW) * 3)
        l_cellsPerRow4 = (JR.get(this, :CELLS_PER_ROW) * 4)
        l_cellsPerRow5 = (JR.get(this, :CELLS_PER_ROW) * 5)
        l_cellsPerRow6 = (JR.get(this, :CELLS_PER_ROW) * 6)
        l_cellsPerRow7 = (JR.get(this, :CELLS_PER_ROW) * 7)
        l_image = MidpImage.jm_createImage(JR.get(this, :textureSize), JR.get(this, :textureSize))
        l_graphics = JR.call(l_image, :jm_getGraphics, [])
        JR.call(l_graphics, :jm_setColor, [JR.call(p_basicColor, :jm_intValue, [])])
        JR.lset(f, :biggestHeight, 0)
        l_bounds = GameRectangle.jnew(JR.call(PointFactory.jm_getInstance(), :jm_createXY, [0, 0]), p_cellSize, p_cellSize)
        JR.lset(f, :x, 0)
        JR.lset(f, :y, 0)
        (jloop_n83604 = fn jloop_n83604, l_index ->
          if (l_index < JR.get(this, :size)) do
            JR.aset(JR.get(this, :characterArray), 0, JR.call(JR.get(this, :pattern), :jm_charAt, [l_index]))
            JR.aset(JR.get(this, :_characterWidth), l_index, JR.call(l_bounds, :jm_getMaxX, []))
            if (JR.int32(JR.call(l_bounds, :jm_getMaxY, []) - JR.call(JR.call(l_bounds, :jm_getPoint, []), :jm_getX, [])) > JR.lget(f, :biggestHeight)) do
                JR.lset(f, :biggestHeight, JR.int32(JR.call(l_bounds, :jm_getMaxY, []) - JR.call(JR.call(l_bounds, :jm_getPoint, []), :jm_getX, [])))
            end
            JR.lset(f, :x, ((JR.jrem(l_index, JR.get(this, :CELLS_PER_ROW))) * p_cellSize))
            JR.lset(f, :x, JR.int32(JR.lget(f, :x) + (Bitwise.bsr(p_cellSize, 1))))
            JR.lset(f, :x, JR.int32(JR.lget(f, :x) - (Bitwise.bsr(JR.aget(JR.get(this, :_characterWidth), l_index), 1))))
            JR.lset(f, :y, JR.int32(-(Bitwise.bsr(p_cellSize, 1))))
            if (l_index >= JR.get(this, :CELLS_PER_ROW)) do
                JR.lset(f, :y, JR.int32(JR.lget(f, :y) + p_cellSize))
            end
            if (l_index >= l_cellsPerRow2) do
                JR.lset(f, :y, JR.int32(JR.lget(f, :y) + p_cellSize))
            end
            if (l_index >= l_cellsPerRow3) do
                JR.lset(f, :y, JR.int32(JR.lget(f, :y) + p_cellSize))
            end
            if (l_index >= l_cellsPerRow4) do
                JR.lset(f, :y, JR.int32(JR.lget(f, :y) + p_cellSize))
            end
            if (l_index >= l_cellsPerRow5) do
                JR.lset(f, :y, JR.int32(JR.lget(f, :y) + p_cellSize))
            end
            if (l_index >= l_cellsPerRow6) do
                JR.lset(f, :y, JR.int32(JR.lget(f, :y) + p_cellSize))
            end
            if (l_index >= l_cellsPerRow7) do
                JR.lset(f, :y, JR.int32(JR.lget(f, :y) + p_cellSize))
            end
            JR.lset(f, :y, JR.int32(JR.lget(f, :y) + p_cellSize))
            JR.lset(f, :y, JR.int32(JR.lget(f, :y) - (Bitwise.bsr(p_cellSize, 2))))
            JR.call(l_graphics, :jm_drawChar, [JR.aget(JR.get(this, :characterArray), 0), JR.lget(f, :x), JR.lget(f, :y), 0])
            jloop_n83604.(jloop_n83604, JR.int32(l_index + 1))
          end
        end
        jloop_n83604.(jloop_n83604, 0))
        throw({:jreturn, l_image})
    end)
  end

  def jm_getFontBitmap(this, a1, a2, a3), do: JR.scall(TrueTypeFontUtilBase, :jm_getFontBitmap, [this, a1, a2, a3])


  def jm_getFontWidths(this, p_filename, p_fontSize) when (is_binary(p_filename) or is_nil(p_filename)) and is_integer(p_fontSize) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        (jloop_n84753 = fn jloop_n84753, l_index ->
          if (l_index < JR.get(this, :size)) do
            JR.aset(JR.get(this, :characterArray), 0, JR.call(JR.get(this, :pattern), :jm_charAt, [l_index]))
            if (JR.aget(JR.get(this, :characterArray), 0) == ?\s) do
                JR.aset(JR.get(this, :_characterWidth), l_index, (div(p_fontSize, 4)))
            else
                l_shortPatternIndex = JR.call(JR.get(this, :shortPattern), :jm_indexOf, [JR.aget(JR.get(this, :characterArray), 0)])
                l_w = JR.int32(JR.int32(JR.d2i(((JR.aget(JR.get(this, :widthFloatArray), l_shortPatternIndex) / 75.0)))) + 19)
                JR.aset(JR.get(this, :_characterWidth), l_index, l_w)
                if ((JR.aget(JR.get(this, :characterArray), 0) == ?.) || (JR.aget(JR.get(this, :characterArray), 0) == ?1)) do
                    JR.aupdate(JR.get(this, :_characterWidth), l_index, fn jold -> JR.like(jold, JR.add(jold, 4)) end)
                end
                if ((JR.aget(JR.get(this, :characterArray), 0) >= ?a) && (JR.aget(JR.get(this, :characterArray), 0) < ?k)) do
                    JR.aupdate(JR.get(this, :_characterWidth), l_index, fn jold -> JR.like(jold, (jold - 2)) end)
                end
                if ((JR.aget(JR.get(this, :characterArray), 0) >= ?k) && (JR.aget(JR.get(this, :characterArray), 0) < ?v)) do
                    JR.aupdate(JR.get(this, :_characterWidth), l_index, fn jold -> JR.like(jold, (jold - 4)) end)
                end
                if ((JR.aget(JR.get(this, :characterArray), 0) >= ?v) && (JR.aget(JR.get(this, :characterArray), 0) < ?z)) do
                    JR.aupdate(JR.get(this, :_characterWidth), l_index, fn jold -> JR.like(jold, (jold - 8)) end)
                end
                if (JR.aget(JR.get(this, :characterArray), 0) == ?D) do
                    JR.aupdate(JR.get(this, :_characterWidth), l_index, fn jold -> JR.like(jold, (jold - 4)) end)
                end
                if ((JR.aget(JR.get(this, :characterArray), 0) >= ?A) && (JR.aget(JR.get(this, :characterArray), 0) <= ?Z)) do
                    JR.aupdate(JR.get(this, :_characterWidth), l_index, fn jold -> JR.like(jold, (jold - 2)) end)
                end
            end
            JR.aset(JR.get(this, :_characterWidth), l_index, JR.int32(((JR.aget(JR.get(this, :_characterWidth), l_index) * JR.get(this, :widthScale)))))
            jloop_n84753.(jloop_n84753, JR.int32(l_index + 1))
          end
        end
        jloop_n84753.(jloop_n84753, 0))
        throw({:jreturn, JR.get(this, :_characterWidth)})
    end)
  end

  def jm_getFontWidths(this, a1, a2), do: JR.scall(TrueTypeFontUtilBase, :jm_getFontWidths, [this, a1, a2])
end


