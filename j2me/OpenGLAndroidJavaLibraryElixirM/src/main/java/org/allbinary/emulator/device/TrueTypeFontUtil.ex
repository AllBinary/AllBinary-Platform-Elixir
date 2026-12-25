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
    JR.put(this, :logUtil, nil)
    JR.put(this, :preResourceImageUtil, nil)
    JR.put(this, :realFontSize, 0)
    JR.put(this, :fontImage, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :preResourceImageUtil, PreResourceImageUtil.jm_getInstance())
        JR.put(this, :realFontSize, 18)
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
        TrueTypeFontUtilBase.jinit(this, 1)
        TrueTypeFontUtil.jinitfields(this)
    end)
  end


  def jm_saveFontAtlasAsFile(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            l_file = JR.call(JR.call(ResourceUtil.jm_getInstance(), :jm_getContext, []), :jm_getFilesDir, [])
            l_path = JR.str(JR.call(l_file, :jm_getAbsolutePath, [])) <> JR.str(JR.get(CanvasStrings.jm_getInstance(), :FONT_ATLAS))
            JR.call(JR.get(this, :logUtil), :jm_putF, [l_path, this, JR.get(JR.lget(f, :commonStrings), :CONSTRUCTOR)])
            l_fos = FileOutputStream.jnew(l_path)
            l_bitmap = JR.call((JR.call(JR.get(JR.get(this, :fontImage), :openGLBitmap), :jm_getImage, [])), :jm_getBitmap, [])
            JR.call(l_bitmap, :jm_compress, [JR.get(Bitmap.jstatic_CompressFormat(), :PNG), 100, l_fos])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            PreLogUtil.jm_putOE(JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, JR.get(JR.lget(f, :commonStrings), :EXCEPTION), JR.lget(f, :e))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getFontBitmapGL(this, p_gl, p_filename, p_cellSize, p_basicColor) when (is_binary(p_filename) or is_nil(p_filename)) and is_integer(p_cellSize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.get(this, :fontImage) == OpenGLESImage.jstatic_NULL_OPENGL_IMAGE()) do
            l_cellsPerRow2 = (JR.get(this, :CELLS_PER_ROW) * 2)
            l_cellsPerRow3 = (JR.get(this, :CELLS_PER_ROW) * 3)
            l_cellsPerRow4 = (JR.get(this, :CELLS_PER_ROW) * 4)
            l_cellsPerRow5 = (JR.get(this, :CELLS_PER_ROW) * 5)
            l_cellsPerRow6 = (JR.get(this, :CELLS_PER_ROW) * 6)
            l_cellsPerRow7 = (JR.get(this, :CELLS_PER_ROW) * 7)
            l_typeface = Typeface.jstatic_DEFAULT()
            l_textureSize = JR.call(this, :jm_getAsTextureSize, [(JR.get(this, :CELLS_PER_ROW) * p_cellSize)])
            l_bitmap = Bitmap.jm_createBitmap(l_textureSize, l_textureSize, JR.get(Bitmap.jstatic_Config(), :ARGB_8888))
            l_canvas = Canvas.jnew(l_bitmap)
            l_paint = Paint.jnew()
            JR.call(l_paint, :jm_setTypeface, [l_typeface])
            JR.call(l_paint, :jm_setTextSize, [JR.i2f(JR.get(this, :realFontSize))])
            JR.call(l_paint, :jm_setAlpha, [JR.int32(JR.get(p_basicColor, :alpha))])
            JR.call(l_paint, :jm_setColor, [JR.call(p_basicColor, :jm_intValue, [])])
            JR.lset(f, :biggestHeight, 0)
            l_bounds = Rect.jnew()
            JR.lset(f, :x, 0)
            JR.lset(f, :y, 0)
            (jloop_n85254 = fn jloop_n85254, l_index ->
              if (l_index < JR.get(this, :size)) do
                JR.aset(JR.get(this, :characterArray), 0, JR.call(JR.get(this, :pattern), :jm_charAt, [l_index]))
                JR.call(l_paint, :jm_getTextBounds, [JR.get(this, :characterArray), 0, 1, l_bounds])
                JR.aset(JR.get(this, :_characterWidth), l_index, JR.get(l_bounds, :right))
                if ((JR.get(l_bounds, :bottom) - JR.get(l_bounds, :top)) > JR.lget(f, :biggestHeight)) do
                    JR.lset(f, :biggestHeight, (JR.get(l_bounds, :bottom) - JR.get(l_bounds, :top)))
                end
                JR.lset(f, :x, ((JR.jrem(l_index, JR.get(this, :CELLS_PER_ROW))) * p_cellSize))
                JR.lset(f, :x, JR.int32(JR.lget(f, :x) + (Bitwise.bsr(p_cellSize, 1))))
                JR.lset(f, :x, JR.int32(JR.lget(f, :x) - (Bitwise.bsr(JR.aget(JR.get(this, :_characterWidth), l_index), 1))))
                JR.lset(f, :y, 0)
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
                JR.call(l_canvas, :jm_drawText, [JR.get(this, :characterArray), 0, 1, (JR.i2f(JR.lget(f, :x)) - 3.0), (JR.i2f(JR.lget(f, :y)) - 6.0), l_paint])
                jloop_n85254.(jloop_n85254, JR.int32(l_index + 1))
              end
            end
            jloop_n85254.(jloop_n85254, 0))
            JR.call(l_canvas, :jm_save, [])
            l_image = AndroidImmutableImage.jm_create(l_bitmap)
            JR.rput(this, :fontImage, JR.call(JR.get(this, :preResourceImageUtil), :jm_encapsulate, [l_image]))
            throw({:jreturn, JR.get(this, :fontImage)})
        else
            throw({:jreturn, JR.get(this, :fontImage)})
        end
    end)
  end

  def jm_getFontBitmapGL(this, a1, a2, a3, a4), do: JR.scall(TrueTypeFontUtilBase, :jm_getFontBitmapGL, [this, a1, a2, a3, a4])


  def jm_getFontWidths(this, p_filename, p_fontSize) when (is_binary(p_filename) or is_nil(p_filename)) and is_integer(p_fontSize) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_typeface = Typeface.jstatic_DEFAULT()
        l_paint = Paint.jnew()
        JR.call(l_paint, :jm_setTypeface, [l_typeface])
        JR.call(l_paint, :jm_setTextSize, [JR.i2f(p_fontSize)])
        JR.call(l_paint, :jm_setARGB, [255, 255, 255, 255])
        l_bounds = Rect.jnew()
        (jloop_n86884 = fn jloop_n86884, l_index ->
          if (l_index < JR.get(this, :size)) do
            JR.aset(JR.get(this, :characterArray), 0, JR.call(JR.get(this, :pattern), :jm_charAt, [l_index]))
            JR.call(l_paint, :jm_getTextBounds, [JR.get(this, :characterArray), 0, 1, l_bounds])
            if (l_index < JR.get(this, :lastCapIndex)) do
                if (JR.aget(JR.get(this, :characterArray), 0) == ?1) do
                    JR.aset(JR.get(this, :_characterWidth), l_index, JR.add(JR.get(l_bounds, :right), 3))
                else
                    if (((((((JR.aget(JR.get(this, :characterArray), 0) == ?J) || (JR.aget(JR.get(this, :characterArray), 0) == ?V)) || (JR.aget(JR.get(this, :characterArray), 0) == ?2)) || (JR.aget(JR.get(this, :characterArray), 0) == ?9)) || (JR.aget(JR.get(this, :characterArray), 0) == ?I)) || (JR.aget(JR.get(this, :characterArray), 0) == ?N)) || (JR.aget(JR.get(this, :characterArray), 0) == ?U)) do
                    JR.aset(JR.get(this, :_characterWidth), l_index, JR.add(JR.get(l_bounds, :right), 1))
                else
                    if ((((JR.aget(JR.get(this, :characterArray), 0) == ?4) || (JR.aget(JR.get(this, :characterArray), 0) == ?C)) || (JR.aget(JR.get(this, :characterArray), 0) == ?E)) || (JR.aget(JR.get(this, :characterArray), 0) == ?O)) do
                    JR.aset(JR.get(this, :_characterWidth), l_index, (JR.get(l_bounds, :right) - 2))
                else
                    if ((((((JR.aget(JR.get(this, :characterArray), 0) == ?B) || (JR.aget(JR.get(this, :characterArray), 0) == ?D)) || (JR.aget(JR.get(this, :characterArray), 0) == ?G)) || (JR.aget(JR.get(this, :characterArray), 0) == ?H)) || (JR.aget(JR.get(this, :characterArray), 0) == ?T)) || (JR.aget(JR.get(this, :characterArray), 0) == ?W)) do
                    JR.aset(JR.get(this, :_characterWidth), l_index, (JR.get(l_bounds, :right) - 3))
                else
                    if (((JR.aget(JR.get(this, :characterArray), 0) == ?A) || (JR.aget(JR.get(this, :characterArray), 0) == ?Q)) || (JR.aget(JR.get(this, :characterArray), 0) == ?R)) do
                    JR.aset(JR.get(this, :_characterWidth), l_index, (JR.get(l_bounds, :right) - 5))
                else
                    if (JR.aget(JR.get(this, :characterArray), 0) == ?M) do
                    JR.aset(JR.get(this, :_characterWidth), l_index, (JR.get(l_bounds, :right) - 6))
                else
                    if (JR.aget(JR.get(this, :characterArray), 0) == ?m) do
                    JR.aset(JR.get(this, :_characterWidth), l_index, (JR.get(l_bounds, :right) - 8))
                else
                    JR.aset(JR.get(this, :_characterWidth), l_index, JR.get(l_bounds, :right))
                end
                end
                end
                end
                end
                end
                end
            else
                if (JR.aget(JR.get(this, :characterArray), 0) == ?\s) do
                    JR.aset(JR.get(this, :_characterWidth), l_index, JR.add(JR.get(l_bounds, :right), 10))
                else
                    if ((((((JR.aget(JR.get(this, :characterArray), 0) == ?l) || (JR.aget(JR.get(this, :characterArray), 0) == ?i)) || (JR.aget(JR.get(this, :characterArray), 0) == ?j)) || (JR.aget(JR.get(this, :characterArray), 0) == ?.)) || (JR.aget(JR.get(this, :characterArray), 0) == ?!)) || (JR.aget(JR.get(this, :characterArray), 0) == ?|)) do
                    JR.aset(JR.get(this, :_characterWidth), l_index, JR.add(JR.get(l_bounds, :right), 6))
                else
                    if ((((JR.aget(JR.get(this, :characterArray), 0) == ?f) || (JR.aget(JR.get(this, :characterArray), 0) == ?t)) || (JR.aget(JR.get(this, :characterArray), 0) == ?u)) || (JR.aget(JR.get(this, :characterArray), 0) == ?v)) do
                    JR.aset(JR.get(this, :_characterWidth), l_index, JR.add(JR.get(l_bounds, :right), 1))
                else
                    if (JR.aget(JR.get(this, :characterArray), 0) == ?r) do
                    JR.aset(JR.get(this, :_characterWidth), l_index, JR.add(JR.get(l_bounds, :right), 2))
                else
                    if ((((JR.aget(JR.get(this, :characterArray), 0) == ?a) || (JR.aget(JR.get(this, :characterArray), 0) == ?b)) || (JR.aget(JR.get(this, :characterArray), 0) == ?g)) || (JR.aget(JR.get(this, :characterArray), 0) == ?u)) do
                    JR.aset(JR.get(this, :_characterWidth), l_index, (JR.get(l_bounds, :right) - 1))
                else
                    if ((JR.aget(JR.get(this, :characterArray), 0) == ?o) || (JR.aget(JR.get(this, :characterArray), 0) == ?e)) do
                    JR.aset(JR.get(this, :_characterWidth), l_index, (JR.get(l_bounds, :right) - 2))
                else
                    if (JR.aget(JR.get(this, :characterArray), 0) == ?m) do
                    JR.aset(JR.get(this, :_characterWidth), l_index, (JR.get(l_bounds, :right) - 7))
                else
                    JR.aset(JR.get(this, :_characterWidth), l_index, JR.get(l_bounds, :right))
                end
                end
                end
                end
                end
                end
                end
            end
            jloop_n86884.(jloop_n86884, JR.int32(l_index + 1))
          end
        end
        jloop_n86884.(jloop_n86884, 0))
        JR.aset(JR.get(this, :_characterWidth), 0, JR.int32((Bitwise.bsr(p_fontSize, 1)) - 2))
        throw({:jreturn, JR.get(this, :_characterWidth)})
    end)
  end

  def jm_getFontWidths(this, a1, a2), do: JR.scall(TrueTypeFontUtilBase, :jm_getFontWidths, [this, a1, a2])
end


