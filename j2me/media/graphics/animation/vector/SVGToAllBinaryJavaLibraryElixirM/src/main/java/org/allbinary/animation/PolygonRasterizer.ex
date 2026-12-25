# Generated Code Do Not Modify
# package org.allbinary.animation

defmodule PolygonRasterizer do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PolygonRasterizer.jnew()) end)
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
    PolygonRasterizer.jstatic_instance()
  end


  def jm_getPixelBuffer(this, p_svgPath, p_pathX, p_pathY, p_pixelBuffer, p_width, p_height) when (is_binary(p_svgPath) or is_nil(p_svgPath)) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_pointCount = PathParser.jm_parsePath(p_svgPath, p_pathX, p_pathY, JR.alength(p_pathX))
        (jloop_n66202 = fn jloop_n66202, l_i ->
          if (l_i < JR.alength(p_pixelBuffer)) do
            JR.aset(p_pixelBuffer, l_i, JR.int32(0xFFFFFFFF))
            jloop_n66202.(jloop_n66202, JR.int32(l_i + 1))
          end
        end
        jloop_n66202.(jloop_n66202, 0))
        JR.call(PolygonRasterizer.jm_getInstance(), :jm_fillPolygon, [p_pathX, p_pathY, l_pointCount, p_pixelBuffer, p_width, p_height, JR.int32(0xFFFF00FF)])
        throw({:jreturn, p_pixelBuffer})
    end)
  end


  def jm_fillPolygon(this, p_polyX, p_polyY, p_numPoints, p_buffer, p_width, p_height, p_colorRGB) when is_integer(p_numPoints) and is_integer(p_width) and is_integer(p_height) and is_integer(p_colorRGB) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (p_numPoints < 3) do
            throw({:jreturn, nil})
        end
        l_fixedPoint = FixedPoint.jm_getInstance()
        l_x = JR.anew(p_numPoints, 0, "I")
        l_y = JR.anew(p_numPoints, 0, "I")
        JR.lset(f, :minY, p_height)
        JR.lset(f, :maxY, 0)
        (jloop_n66812 = fn jloop_n66812, l_i ->
          if (l_i < p_numPoints) do
            JR.aset(l_x, l_i, JR.call(l_fixedPoint, :jm_toInt, [JR.aget(p_polyX, l_i)]))
            JR.aset(l_y, l_i, JR.call(l_fixedPoint, :jm_toInt, [JR.aget(p_polyY, l_i)]))
            if (JR.aget(l_y, l_i) < JR.lget(f, :minY)) do
                JR.lset(f, :minY, JR.aget(l_y, l_i))
            end
            if (JR.aget(l_y, l_i) > JR.lget(f, :maxY)) do
                JR.lset(f, :maxY, JR.aget(l_y, l_i))
            end
            jloop_n66812.(jloop_n66812, JR.int32(l_i + 1))
          end
        end
        jloop_n66812.(jloop_n66812, 0))
        if (JR.lget(f, :minY) < 0) do
            JR.lset(f, :minY, 0)
        end
        if (JR.lget(f, :maxY) >= p_height) do
            JR.lset(f, :maxY, JR.int32(p_height - 1))
        end
        l_scanlineX = JR.anew(p_numPoints, 0, "I")
        JR.lset(f, :scanY, JR.lget(f, :minY))
        JR.jfor(fn -> (JR.lget(f, :scanY) <= JR.lget(f, :maxY)) end, fn -> JR.lpostinc(f, :scanY, 1, :int32) end, fn ->
            JR.lset(f, :intersectCount, 0)
            (jloop_n67365 = fn jloop_n67365, l_i ->
              if (l_i < p_numPoints) do
                l_next = rem((JR.int32(l_i + 1)), p_numPoints)
                l_x1 = JR.aget(l_x, l_i)
                l_y1 = JR.aget(l_y, l_i)
                l_x2 = JR.aget(l_x, l_next)
                l_y2 = JR.aget(l_y, l_next)
                if ((((l_y1 < JR.lget(f, :scanY)) && (l_y2 >= JR.lget(f, :scanY)))) || (((l_y2 < JR.lget(f, :scanY)) && (l_y1 >= JR.lget(f, :scanY))))) do
                    if (l_y2 != l_y1) do
                        l_interX = JR.int32(l_x1 + JR.idiv(JR.int32((JR.int32(JR.lget(f, :scanY) - l_y1)) * (JR.int32(l_x2 - l_x1))), (JR.int32(l_y2 - l_y1))))
                        JR.aset(l_scanlineX, JR.lpostinc(f, :intersectCount, 1, :int32), l_interX)
                    end
                end
                jloop_n67365.(jloop_n67365, JR.int32(l_i + 1))
              end
            end
            jloop_n67365.(jloop_n67365, 0))
            (jloop_n67967 = fn jloop_n67967, l_i ->
              if (l_i < JR.int32(JR.lget(f, :intersectCount) - 1)) do
                (jloop_n67975 = fn jloop_n67975, l_j ->
                  if (l_j < JR.lget(f, :intersectCount)) do
                    if (JR.aget(l_scanlineX, l_i) > JR.aget(l_scanlineX, l_j)) do
                        l_temp = JR.aget(l_scanlineX, l_i)
                        JR.aset(l_scanlineX, l_i, JR.aget(l_scanlineX, l_j))
                        JR.aset(l_scanlineX, l_j, l_temp)
                    end
                    jloop_n67975.(jloop_n67975, JR.int32(l_j + 1))
                  end
                end
                jloop_n67975.(jloop_n67975, JR.int32(l_i + 1)))
                jloop_n67967.(jloop_n67967, JR.int32(l_i + 1))
              end
            end
            jloop_n67967.(jloop_n67967, 0))
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.lget(f, :intersectCount)) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 2)) end, fn ->
                if (JR.int32(JR.lget(f, :i) + 1) >= JR.lget(f, :intersectCount)) do
                    throw(:jbreak)
                end
                JR.lset(f, :startX, JR.aget(l_scanlineX, JR.lget(f, :i)))
                JR.lset(f, :endX, JR.aget(l_scanlineX, JR.int32(JR.lget(f, :i) + 1)))
                if (JR.lget(f, :startX) < 0) do
                    JR.lset(f, :startX, 0)
                end
                if (JR.lget(f, :endX) >= p_width) do
                    JR.lset(f, :endX, JR.int32(p_width - 1))
                end
                l_rowOffset = JR.int32(JR.lget(f, :scanY) * p_width)
                (jloop_n68611 = fn jloop_n68611, l_pixelX ->
                  if (l_pixelX <= JR.lget(f, :endX)) do
                    JR.aset(p_buffer, JR.int32(l_rowOffset + l_pixelX), p_colorRGB)
                    jloop_n68611.(jloop_n68611, JR.int32(l_pixelX + 1))
                  end
                end
                jloop_n68611.(jloop_n68611, JR.lget(f, :startX)))
            end)
        end)
    end)
  end


  def jm_main(this, p_args) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_width = 100
        l_height = 100
        l_pathX = JR.anew(200, 0, "I")
        l_pathY = JR.anew(200, 0, "I")
        l_pixelBuffer = JR.anew(JR.int32(l_width * l_height), 0, "I")
        l_svgPath = "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z"
        JR.call(PolygonRasterizer.jm_getInstance(), :jm_getPixelBuffer, [l_svgPath, l_pathX, l_pathY, l_pixelBuffer, l_width, l_height])
    end)
  end
end


