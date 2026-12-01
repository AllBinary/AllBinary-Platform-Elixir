# Generated Code Do Not Modify
# package org.allbinary.animation

defmodule PolygonRasterizer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> PolygonRasterizer.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, PolygonRasterizer.jstatic_instance()})
    end)
  end


  def jm_getPixelBuffer(this, p_svgPath, p_pathX, p_pathY, p_pixelBuffer, p_width, p_height) when (is_binary(p_svgPath) or is_nil(p_svgPath)) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :svgPath, p_svgPath)
      JR.lset(f, :pathX, p_pathX)
      JR.lset(f, :pathY, p_pathY)
      JR.lset(f, :pixelBuffer, p_pixelBuffer)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
        JR.lset(f, :pointCount, PathParser.jm_parsePath(JR.lget(f, :svgPath), JR.lget(f, :pathX), JR.lget(f, :pathY), JR.alength(JR.lget(f, :pathX))))
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(JR.lget(f, :pixelBuffer))) end, fn -> JR.lpostinc(f, :i, 1) end, fn ->
            JR.aset(JR.lget(f, :pixelBuffer), JR.lget(f, :i), JR.int32(0xFFFFFFFF))
        end)
        JR.call(PolygonRasterizer.jm_getInstance(), :jm_fillPolygon, [JR.lget(f, :pathX), JR.lget(f, :pathY), JR.lget(f, :pointCount), JR.lget(f, :pixelBuffer), JR.lget(f, :width), JR.lget(f, :height), JR.int32(0xFFFF00FF)])
        throw({:jreturn, JR.lget(f, :pixelBuffer)})
    end)
  end


  def jm_fillPolygon(this, p_polyX, p_polyY, p_numPoints, p_buffer, p_width, p_height, p_colorRGB) when is_integer(p_numPoints) and is_integer(p_width) and is_integer(p_height) and is_integer(p_colorRGB) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :polyX, p_polyX)
      JR.lset(f, :polyY, p_polyY)
      JR.lset(f, :numPoints, p_numPoints)
      JR.lset(f, :buffer, p_buffer)
      JR.lset(f, :width, p_width)
      JR.lset(f, :height, p_height)
      JR.lset(f, :colorRGB, p_colorRGB)
        if (JR.lget(f, :numPoints) < 3) do
            throw({:jreturn, nil})
        end
        JR.lset(f, :fixedPoint, FixedPoint.jm_getInstance())
        JR.lset(f, :x, JR.anew(JR.lget(f, :numPoints), 0, "I"))
        JR.lset(f, :y, JR.anew(JR.lget(f, :numPoints), 0, "I"))
        JR.lset(f, :minY, JR.lget(f, :height))
        JR.lset(f, :maxY, 0)
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.lget(f, :numPoints)) end, fn -> JR.lpostinc(f, :i, 1) end, fn ->
            JR.aset(JR.lget(f, :x), JR.lget(f, :i), JR.call(JR.lget(f, :fixedPoint), :jm_toInt, [JR.aget(JR.lget(f, :polyX), JR.lget(f, :i))]))
            JR.aset(JR.lget(f, :y), JR.lget(f, :i), JR.call(JR.lget(f, :fixedPoint), :jm_toInt, [JR.aget(JR.lget(f, :polyY), JR.lget(f, :i))]))
            if (JR.aget(JR.lget(f, :y), JR.lget(f, :i)) < JR.lget(f, :minY)) do
                JR.lset(f, :minY, JR.aget(JR.lget(f, :y), JR.lget(f, :i)))
            end
            if (JR.aget(JR.lget(f, :y), JR.lget(f, :i)) > JR.lget(f, :maxY)) do
                JR.lset(f, :maxY, JR.aget(JR.lget(f, :y), JR.lget(f, :i)))
            end
        end)
        if (JR.lget(f, :minY) < 0) do
            JR.lset(f, :minY, 0)
        end
        if (JR.lget(f, :maxY) >= JR.lget(f, :height)) do
            JR.lset(f, :maxY, JR.int32(JR.lget(f, :height) - 1))
        end
        JR.lset(f, :scanlineX, JR.anew(JR.lget(f, :numPoints), 0, "I"))
        JR.lset(f, :scanY, JR.lget(f, :minY))
        JR.jfor(fn -> (JR.lget(f, :scanY) <= JR.lget(f, :maxY)) end, fn -> JR.lpostinc(f, :scanY, 1) end, fn ->
            JR.lset(f, :intersectCount, 0)
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.lget(f, :numPoints)) end, fn -> JR.lpostinc(f, :i, 1) end, fn ->
                JR.lset(f, :next, rem((JR.int32(JR.lget(f, :i) + 1)), JR.lget(f, :numPoints)))
                JR.lset(f, :x1, JR.aget(JR.lget(f, :x), JR.lget(f, :i)))
                JR.lset(f, :y1, JR.aget(JR.lget(f, :y), JR.lget(f, :i)))
                JR.lset(f, :x2, JR.aget(JR.lget(f, :x), JR.lget(f, :next)))
                JR.lset(f, :y2, JR.aget(JR.lget(f, :y), JR.lget(f, :next)))
                if ((((JR.lget(f, :y1) < JR.lget(f, :scanY)) && (JR.lget(f, :y2) >= JR.lget(f, :scanY)))) || (((JR.lget(f, :y2) < JR.lget(f, :scanY)) && (JR.lget(f, :y1) >= JR.lget(f, :scanY))))) do
                    if (JR.lget(f, :y2) != JR.lget(f, :y1)) do
                        JR.lset(f, :interX, JR.int32(JR.lget(f, :x1) + div(JR.int32((JR.int32(JR.lget(f, :scanY) - JR.lget(f, :y1))) * (JR.int32(JR.lget(f, :x2) - JR.lget(f, :x1)))), (JR.int32(JR.lget(f, :y2) - JR.lget(f, :y1))))))
                        JR.aset(JR.lget(f, :scanlineX), JR.lpostinc(f, :intersectCount, 1), JR.lget(f, :interX))
                    end
                end
            end)
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.int32(JR.lget(f, :intersectCount) - 1)) end, fn -> JR.lpostinc(f, :i, 1) end, fn ->
                JR.lset(f, :j, JR.int32(JR.lget(f, :i) + 1))
                JR.jfor(fn -> (JR.lget(f, :j) < JR.lget(f, :intersectCount)) end, fn -> JR.lpostinc(f, :j, 1) end, fn ->
                    if (JR.aget(JR.lget(f, :scanlineX), JR.lget(f, :i)) > JR.aget(JR.lget(f, :scanlineX), JR.lget(f, :j))) do
                        JR.lset(f, :temp, JR.aget(JR.lget(f, :scanlineX), JR.lget(f, :i)))
                        JR.aset(JR.lget(f, :scanlineX), JR.lget(f, :i), JR.aget(JR.lget(f, :scanlineX), JR.lget(f, :j)))
                        JR.aset(JR.lget(f, :scanlineX), JR.lget(f, :j), JR.lget(f, :temp))
                    end
                end)
            end)
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.lget(f, :intersectCount)) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 2)) end, fn ->
                if (JR.int32(JR.lget(f, :i) + 1) >= JR.lget(f, :intersectCount)) do
                    throw(:jbreak)
                end
                JR.lset(f, :startX, JR.aget(JR.lget(f, :scanlineX), JR.lget(f, :i)))
                JR.lset(f, :endX, JR.aget(JR.lget(f, :scanlineX), JR.int32(JR.lget(f, :i) + 1)))
                if (JR.lget(f, :startX) < 0) do
                    JR.lset(f, :startX, 0)
                end
                if (JR.lget(f, :endX) >= JR.lget(f, :width)) do
                    JR.lset(f, :endX, JR.int32(JR.lget(f, :width) - 1))
                end
                JR.lset(f, :rowOffset, JR.int32(JR.lget(f, :scanY) * JR.lget(f, :width)))
                JR.lset(f, :pixelX, JR.lget(f, :startX))
                JR.jfor(fn -> (JR.lget(f, :pixelX) <= JR.lget(f, :endX)) end, fn -> JR.lpostinc(f, :pixelX, 1) end, fn ->
                    JR.aset(JR.lget(f, :buffer), JR.int32(JR.lget(f, :rowOffset) + JR.lget(f, :pixelX)), JR.lget(f, :colorRGB))
                end)
            end)
        end)
    end)
  end


  def jm_main(this, p_args) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :args, p_args)
        JR.lset(f, :width, 100)
        JR.lset(f, :height, 100)
        JR.lset(f, :pathX, JR.anew(200, 0, "I"))
        JR.lset(f, :pathY, JR.anew(200, 0, "I"))
        JR.lset(f, :pixelBuffer, JR.anew(JR.int32(JR.lget(f, :width) * JR.lget(f, :height)), 0, "I"))
        JR.lset(f, :svgPath, "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z")
        JR.call(PolygonRasterizer.jm_getInstance(), :jm_getPixelBuffer, [JR.lget(f, :svgPath), JR.lget(f, :pathX), JR.lget(f, :pathY), JR.lget(f, :pixelBuffer), JR.lget(f, :width), JR.lget(f, :height)])
    end)
  end
end


