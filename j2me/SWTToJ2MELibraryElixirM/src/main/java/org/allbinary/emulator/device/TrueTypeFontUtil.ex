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

  def jsuper(), do: TrueTypeFontUtilBase
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> TrueTypeFontUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
        JR.put(this, :preResourceImageUtil, PreResourceImageUtil.jm_getInstance())
        
        JR.put(this, :fontImage, OpenGLESImage.jstatic_NULL_OPENGL_IMAGE())
        
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, TrueTypeFontUtil.jstatic_instance()})
    end)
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
            JR.put(this, :widthFloatArray, JR.afrom([1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 961.0, 961.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 952.0, 952.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0]))
        else
            JR.put(this, :widthFloatArray, JR.afrom([1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0]))
        end
        JR.put(this, :widthScale, (if ((JR.get(this, :scale) == 2)), do: 1.2, else: 1.0))
    end)
  end


  def jm_getFontBitmapGL(this, p_gl, p_filename, p_cellSize, p_basicColor) when (is_binary(p_filename) or is_nil(p_filename)) and is_integer(p_cellSize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :filename, p_filename)
      JR.lset(f, :cellSize, p_cellSize)
      JR.lset(f, :basicColor, p_basicColor)
        try do
            if (JR.get(this, :fontImage) == OpenGLESImage.jstatic_NULL_OPENGL_IMAGE()) do
                JR.lset(f, :canvasStrings, CanvasStrings.jm_getInstance())
                JR.lset(f, :openGLCapabilities, OpenGLCapabilities.jm_getInstance())
                if (JR.call(JR.lget(f, :openGLCapabilities), :jm_isTextureSizeValid, [1024]) && (JR.get(this, :scale) == 2)) do
                    JR.lset(f, :FONT_ATLAS_1024, "/font_1024.png")
                    JR.lset(f, :image, Image.jm_createImageFromInputStream(JR.call(ResourceUtil.jm_getInstance(), :jm_getResourceAsStream, [JR.lget(f, :FONT_ATLAS_1024)])))
                    JR.call(JR.lget(f, :image), :jm_setName, [JR.get(JR.lget(f, :canvasStrings), :FONT_ATLAS)])
                    JR.put(this, :fontImage, JR.call(JR.get(this, :preResourceImageUtil), :jm_encapsulate, [JR.lget(f, :image)]))
                else
                    if JR.call(JR.lget(f, :openGLCapabilities), :jm_isTextureSizeValid, [512]) do
                    JR.lset(f, :FONT_ATLAS_512, "/font_512.png")
                    JR.lset(f, :image, Image.jm_createImageFromInputStream(JR.call(ResourceUtil.jm_getInstance(), :jm_getResourceAsStream, [JR.lget(f, :FONT_ATLAS_512)])))
                    JR.call(JR.lget(f, :image), :jm_setName, [JR.get(JR.lget(f, :canvasStrings), :FONT_ATLAS)])
                    JR.put(this, :fontImage, JR.call(JR.get(this, :preResourceImageUtil), :jm_encapsulate, [JR.lget(f, :image)]))
                else
                    JR.lset(f, :FONT_ATLAS_512, "/font_512.png")
                    JR.lset(f, :image, Image.jm_createImageFromInputStream(JR.call(ResourceUtil.jm_getInstance(), :jm_getResourceAsStream, [JR.lget(f, :FONT_ATLAS_512)])))
                    JR.call(JR.lget(f, :image), :jm_setName, [JR.get(JR.lget(f, :canvasStrings), :FONT_ATLAS)])
                    JR.put(this, :fontImage, JR.call(JR.get(this, :preResourceImageUtil), :jm_encapsulate, [JR.lget(f, :image)]))
                end
                end
                throw({:jreturn, JR.get(this, :fontImage)})
            else
                throw({:jreturn, JR.get(this, :fontImage)})
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            PreLogUtil.jm_putOE(JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, JR.get(JR.lget(f, :commonStrings), :EXCEPTION), JR.lget(f, :e))
            throw({:jexception, JR.exception("RuntimeException", "")})
        end
    end)
  end

  def jm_getFontBitmapGL(this, a1, a2, a3, a4), do: JR.scall(TrueTypeFontUtilBase, :jm_getFontBitmapGL, [this, a1, a2, a3, a4])


  def jm_saveFontAtlasAsFile(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :image, JR.call(this, :jm_getFontBitmap, [nil, JR.get(this, :cellSize), JR.get(BasicColorFactory.jm_getInstance(), :WHITE)]))
        JR.lset(f, :imageLoader, ImageLoader.jnew())
        JR.lset(f, :width, JR.call(JR.lget(f, :image), :jm_getWidth, []))
        JR.lset(f, :height, JR.call(JR.lget(f, :image), :jm_getHeight, []))
        JR.lset(f, :pixels, JR.anew(JR.int32(JR.lget(f, :width) * JR.lget(f, :height)), 0, "I"))
        JR.call(JR.lget(f, :image), :jm_getRGB, [JR.lget(f, :pixels), 0, JR.lget(f, :width), 0, 0, JR.lget(f, :width), JR.lget(f, :height)])
        JR.lset(f, :imageData, ImageData.jnew(JR.lget(f, :width), JR.lget(f, :height), 32, PaletteData.jnew(JR.int32(0xFF0000), JR.int32(0xFF00), JR.int32(0xFF))))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.alength(JR.lget(f, :pixels))) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.aset(JR.lget(f, :pixels), JR.lget(f, :index), Bitwise.band(JR.aget(JR.lget(f, :pixels), JR.lget(f, :index)), JR.int32(0xFFFFFF)))
        end)
        JR.lset(f, :row, 0)
        JR.jfor(fn -> (JR.lget(f, :row) < JR.lget(f, :height)) end, fn -> JR.lpostinc(f, :row, 1) end, fn ->
            JR.call(JR.lget(f, :imageData), :jm_setPixels, [0, JR.lget(f, :row), JR.lget(f, :width), JR.lget(f, :pixels), JR.int32(JR.lget(f, :row) * JR.lget(f, :width))])
        end)
        JR.put(JR.lget(f, :imageData), :transparentPixel, JR.call(JR.lget(f, :imageData), :jm_getPixel, [0, 0]))
        JR.put(JR.lget(f, :imageLoader), :data, JR.afrom([JR.lget(f, :imageData)]))
        JR.call(JR.lget(f, :imageLoader), :jm_save, [JR.add(JR.get(CommonSeps.jm_getInstance(), :PERIOD), JR.get(CanvasStrings.jm_getInstance(), :FONT_ATLAS)), SWT.jstatic_IMAGE_PNG()])
    end)
  end


  def jm_getFontBitmap(this, p_filename, p_cellSize, p_basicColor) when (is_binary(p_filename) or is_nil(p_filename)) and is_integer(p_cellSize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :filename, p_filename)
      JR.lset(f, :cellSize, p_cellSize)
      JR.lset(f, :basicColor, p_basicColor)
        JR.lset(f, :cellsPerRow2, (JR.get(this, :CELLS_PER_ROW) * 2))
        JR.lset(f, :cellsPerRow3, (JR.get(this, :CELLS_PER_ROW) * 3))
        JR.lset(f, :cellsPerRow4, (JR.get(this, :CELLS_PER_ROW) * 4))
        JR.lset(f, :cellsPerRow5, (JR.get(this, :CELLS_PER_ROW) * 5))
        JR.lset(f, :cellsPerRow6, (JR.get(this, :CELLS_PER_ROW) * 6))
        JR.lset(f, :cellsPerRow7, (JR.get(this, :CELLS_PER_ROW) * 7))
        JR.lset(f, :image, Image.jm_createImage(JR.get(this, :textureSize), JR.get(this, :textureSize)))
        JR.lset(f, :graphics, JR.call(JR.lget(f, :image), :jm_getGraphics, []))
        JR.call(JR.lget(f, :graphics), :jm_setColor, [JR.call(JR.lget(f, :basicColor), :jm_intValue, [])])
        JR.lset(f, :biggestHeight, 0)
        JR.lset(f, :bounds, Rectangle.jnew(JR.call(PointFactory.jm_getInstance(), :jm_createXY, [0, 0]), JR.lget(f, :cellSize), JR.lget(f, :cellSize)))
        JR.lset(f, :x, 0)
        JR.lset(f, :y, 0)
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.get(this, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.aset(JR.get(this, :characterArray), 0, JR.call(JR.get(this, :pattern), :jm_charAt, [JR.lget(f, :index)]))
            JR.aset(JR.get(this, :_characterWidth), JR.lget(f, :index), JR.call(JR.lget(f, :bounds), :jm_getMaxX, []))
            if ((JR.call(JR.lget(f, :bounds), :jm_getMaxY, []) - JR.call(JR.call(JR.lget(f, :bounds), :jm_getPoint, []), :jm_getX, [])) > JR.lget(f, :biggestHeight)) do
                JR.lset(f, :biggestHeight, (JR.call(JR.lget(f, :bounds), :jm_getMaxY, []) - JR.call(JR.call(JR.lget(f, :bounds), :jm_getPoint, []), :jm_getX, [])))
            end
            JR.lset(f, :x, ((JR.jrem(JR.lget(f, :index), JR.get(this, :CELLS_PER_ROW))) * JR.lget(f, :cellSize)))
            JR.lset(f, :x, JR.int32(JR.lget(f, :x) + (Bitwise.bsr(JR.lget(f, :cellSize), 1))))
            JR.lset(f, :x, JR.int32(JR.lget(f, :x) - (Bitwise.bsr(JR.aget(JR.get(this, :_characterWidth), JR.lget(f, :index)), 1))))
            JR.lset(f, :y, -(Bitwise.bsr(JR.lget(f, :cellSize), 1)))
            if (JR.lget(f, :index) >= JR.get(this, :CELLS_PER_ROW)) do
                JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :cellSize)))
            end
            if (JR.lget(f, :index) >= JR.lget(f, :cellsPerRow2)) do
                JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :cellSize)))
            end
            if (JR.lget(f, :index) >= JR.lget(f, :cellsPerRow3)) do
                JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :cellSize)))
            end
            if (JR.lget(f, :index) >= JR.lget(f, :cellsPerRow4)) do
                JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :cellSize)))
            end
            if (JR.lget(f, :index) >= JR.lget(f, :cellsPerRow5)) do
                JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :cellSize)))
            end
            if (JR.lget(f, :index) >= JR.lget(f, :cellsPerRow6)) do
                JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :cellSize)))
            end
            if (JR.lget(f, :index) >= JR.lget(f, :cellsPerRow7)) do
                JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :cellSize)))
            end
            JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.lget(f, :cellSize)))
            JR.lset(f, :y, JR.int32(JR.lget(f, :y) - (Bitwise.bsr(JR.lget(f, :cellSize), 2))))
            JR.call(JR.lget(f, :graphics), :jm_drawChar, [JR.aget(JR.get(this, :characterArray), 0), JR.lget(f, :x), JR.lget(f, :y), 0])
        end)
        throw({:jreturn, JR.lget(f, :image)})
    end)
  end

  def jm_getFontBitmap(this, a1, a2, a3), do: JR.scall(TrueTypeFontUtilBase, :jm_getFontBitmap, [this, a1, a2, a3])


  def jm_getFontWidths(this, p_filename, p_fontSize) when (is_binary(p_filename) or is_nil(p_filename)) and is_integer(p_fontSize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :filename, p_filename)
      JR.lset(f, :fontSize, p_fontSize)
        JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.get(this, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.aset(JR.get(this, :characterArray), 0, JR.call(JR.get(this, :pattern), :jm_charAt, [JR.lget(f, :index)]))
            if (JR.aget(JR.get(this, :characterArray), 0) == ?\s) do
                JR.aset(JR.get(this, :_characterWidth), JR.lget(f, :index), (div(JR.lget(f, :fontSize), 4)))
            else
                JR.lset(f, :shortPatternIndex, JR.call(JR.get(this, :shortPattern), :jm_indexOf, [JR.aget(JR.get(this, :characterArray), 0)]))
                JR.lset(f, :w, JR.int32(JR.int32(JR.d2i(((JR.aget(JR.get(this, :widthFloatArray), JR.lget(f, :shortPatternIndex)) / 75.0)))) + 19))
                JR.aset(JR.get(this, :_characterWidth), JR.lget(f, :index), JR.lget(f, :w))
                if ((JR.aget(JR.get(this, :characterArray), 0) == ?.) || (JR.aget(JR.get(this, :characterArray), 0) == ?1)) do
                    JR.aset(JR.get(this, :_characterWidth), JR.lget(f, :index), JR.add(JR.aget(JR.get(this, :_characterWidth), JR.lget(f, :index)), 4))
                end
                if ((JR.aget(JR.get(this, :characterArray), 0) >= ?a) && (JR.aget(JR.get(this, :characterArray), 0) < ?k)) do
                    JR.aset(JR.get(this, :_characterWidth), JR.lget(f, :index), (JR.aget(JR.get(this, :_characterWidth), JR.lget(f, :index)) - 2))
                end
                if ((JR.aget(JR.get(this, :characterArray), 0) >= ?k) && (JR.aget(JR.get(this, :characterArray), 0) < ?v)) do
                    JR.aset(JR.get(this, :_characterWidth), JR.lget(f, :index), (JR.aget(JR.get(this, :_characterWidth), JR.lget(f, :index)) - 4))
                end
                if ((JR.aget(JR.get(this, :characterArray), 0) >= ?v) && (JR.aget(JR.get(this, :characterArray), 0) < ?z)) do
                    JR.aset(JR.get(this, :_characterWidth), JR.lget(f, :index), (JR.aget(JR.get(this, :_characterWidth), JR.lget(f, :index)) - 8))
                end
                if (JR.aget(JR.get(this, :characterArray), 0) == ?D) do
                    JR.aset(JR.get(this, :_characterWidth), JR.lget(f, :index), (JR.aget(JR.get(this, :_characterWidth), JR.lget(f, :index)) - 4))
                end
                if ((JR.aget(JR.get(this, :characterArray), 0) >= ?A) && (JR.aget(JR.get(this, :characterArray), 0) <= ?Z)) do
                    JR.aset(JR.get(this, :_characterWidth), JR.lget(f, :index), (JR.aget(JR.get(this, :_characterWidth), JR.lget(f, :index)) - 2))
                end
            end
            JR.aset(JR.get(this, :_characterWidth), JR.lget(f, :index), JR.int32(((JR.aget(JR.get(this, :_characterWidth), JR.lget(f, :index)) * JR.get(this, :widthScale)))))
        end)
        throw({:jreturn, JR.get(this, :_characterWidth)})
    end)
  end

  def jm_getFontWidths(this, a1, a2), do: JR.scall(TrueTypeFontUtilBase, :jm_getFontWidths, [this, a1, a2])
end


