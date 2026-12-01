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
# package org.allbinary.animation

defmodule SVGAsJSONSimpleLoader do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_load), do: String
  def jparam_type(:jm_addSeparator), do: BasicArrayList
  def jparam_type(:jm_toPoints), do: BasicArrayList
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> SVGAsJSONSimpleLoader.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :graphicsStrings, nil)
    JR.put(this, :shapeTypeFactory, nil)
    JR.put(this, :KEY_SVG, nil)
    JR.put(this, :KEY_X1, nil)
    JR.put(this, :KEY_Y1, nil)
    JR.put(this, :KEY_X2, nil)
    JR.put(this, :KEY_Y2, nil)
    JR.put(this, :KEY_CX, nil)
    JR.put(this, :KEY_CY, nil)
    JR.put(this, :KEY_R, nil)
    JR.put(this, :KEY_X, nil)
    JR.put(this, :KEY_Y, nil)
    JR.put(this, :ERROR_PARSE_SVG_JSON, nil)
    JR.put(this, :ERROR_MISSING_KEY_PREFIX, nil)
    JR.put(this, :ERROR_INVALID_NUMBER_PREFIX, nil)
    JR.put(this, :ERROR_EXPECTED_OBJECT_PREFIX, nil)
    JR.put(this, :EMPTY_POINTS, nil)
    JR.put(this, :SHAPE_SEPARATOR, nil)
    JR.put(this, :CIRCLE_SEGMENTS, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :graphicsStrings, GraphicsStrings.jm_getInstance())
        JR.put(this, :shapeTypeFactory, ShapeTypeFactory.jm_getInstance())
        JR.put(this, :KEY_SVG, "svg")
        JR.put(this, :KEY_X1, "x1")
        JR.put(this, :KEY_Y1, "y1")
        JR.put(this, :KEY_X2, "x2")
        JR.put(this, :KEY_Y2, "y2")
        JR.put(this, :KEY_CX, "cx")
        JR.put(this, :KEY_CY, "cy")
        JR.put(this, :KEY_R, "r")
        JR.put(this, :KEY_X, JR.get(PositionStrings.jm_getInstance(), :X))
        JR.put(this, :KEY_Y, JR.get(PositionStrings.jm_getInstance(), :Y))
        JR.put(this, :ERROR_PARSE_SVG_JSON, "Unable to parse SVG JSON")
        JR.put(this, :ERROR_MISSING_KEY_PREFIX, "Missing key: ")
        JR.put(this, :ERROR_INVALID_NUMBER_PREFIX, "Invalid number for key: ")
        JR.put(this, :ERROR_EXPECTED_OBJECT_PREFIX, "Expected object for: ")
        JR.put(this, :EMPTY_POINTS, PrimitiveIntUtil.jm_getTwoDimensionalArrayInstance())
        JR.put(this, :SHAPE_SEPARATOR, JR.afrom([1000, 1000]))
        JR.put(this, :CIRCLE_SEGMENTS, 16)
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
        throw({:jreturn, SVGAsJSONSimpleLoader.jstatic_instance()})
    end)
  end


  def jm_load(this, p_svgAsJson) when (is_binary(p_svgAsJson) or is_nil(p_svgAsJson)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :svgAsJson, p_svgAsJson)
        if (JR.lget(f, :svgAsJson) == nil) do
            throw({:jreturn, JR.get(this, :EMPTY_POINTS)})
        end
        try do
            JR.lset(f, :root, JSONObject.jnew(JR.lget(f, :svgAsJson)))
            JR.lset(f, :svgValue, JR.call(JR.lget(f, :root), :jm_opt, [JR.get(this, :KEY_SVG)]))
            JR.lset(f, :svg, (if (JR.lget(f, :svgValue) == nil), do: JR.lget(f, :root), else: JR.call(this, :jm_asObject, [JR.lget(f, :svgValue), JR.get(this, :KEY_SVG)])))
            JR.lset(f, :pointVector, BasicArrayListD.jnew())
            JR.lset(f, :objectArray, JR.call(JR.lget(f, :svg), :jm_keysAsArray, []))
            JR.lset(f, :size, JR.alength(JR.lget(f, :objectArray)))
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                JR.lset(f, :key, JR.aget(JR.lget(f, :objectArray), JR.lget(f, :index)))
                JR.lset(f, :value, JR.call(JR.lget(f, :svg), :jm_opt, [JR.lget(f, :key)]))
                if JR.call(JR.get(JR.get(this, :shapeTypeFactory), :KEY_LINE), :jm_equals, [JR.lget(f, :key)]) do
                    JR.call(this, :jm_addShapes, [JR.lget(f, :pointVector), JR.lget(f, :value), JR.get(JR.get(this, :shapeTypeFactory), :LINE)])
                else
                    if JR.call(JR.get(this, :shapeTypeFactory), :jm_equals, [JR.lget(f, :key)]) do
                    JR.call(this, :jm_addShapes, [JR.lget(f, :pointVector), JR.lget(f, :value), JR.get(JR.get(this, :shapeTypeFactory), :CIRCLE)])
                else
                    if (JR.call(JR.get(JR.get(this, :shapeTypeFactory), :KEY_RECT), :jm_equals, [JR.lget(f, :key)]) || JR.call(JR.get(JR.get(this, :shapeTypeFactory), :KEY_RECTANGLE), :jm_equals, [JR.lget(f, :key)])) do
                    JR.call(this, :jm_addShapes, [JR.lget(f, :pointVector), JR.lget(f, :value), JR.get(JR.get(this, :shapeTypeFactory), :RECTANGLE)])
                end
                end
                end
            end)
            throw({:jreturn, JR.call(this, :jm_toPoints, [JR.lget(f, :pointVector)])})
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            throw({:jexception, JR.exception("IllegalArgumentException", JR.get(this, :ERROR_PARSE_SVG_JSON), JR.lget(f, :e))})
        end
    end)
  end


  def jm_addShapes(this, p_pointVector, p_value, p_shapeType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pointVector, p_pointVector)
      JR.lset(f, :value, p_value)
      JR.lset(f, :shapeType, p_shapeType)
        if JR.instance_of(JR.lget(f, :value), JSONArray) do
            JR.lset(f, :array, JR.lget(f, :value))
            JR.lset(f, :size, JR.call(JR.lget(f, :array), :jm_length, []))
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                JR.call(this, :jm_addShape, [JR.lget(f, :pointVector), JR.call(JR.lget(f, :array), :jm_opt, [JR.lget(f, :index)]), JR.lget(f, :shapeType)])
            end)
        else
            JR.call(this, :jm_addShape, [JR.lget(f, :pointVector), JR.lget(f, :value), JR.lget(f, :shapeType)])
        end
    end)
  end


  def jm_addShape(this, p_pointVector, p_value, p_shapeType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pointVector, p_pointVector)
      JR.lset(f, :value, p_value)
      JR.lset(f, :shapeType, p_shapeType)
        JR.lset(f, :shape, JR.call(this, :jm_asObject, [JR.lget(f, :value), JR.call(JR.lget(f, :shapeType), :jm_getName, [])]))
        if (JR.lget(f, :shapeType) == JR.get(JR.get(this, :shapeTypeFactory), :LINE)) do
            JR.call(this, :jm_addLine, [JR.lget(f, :pointVector), JR.lget(f, :shape)])
        else
            if (JR.lget(f, :shapeType) == JR.get(JR.get(this, :shapeTypeFactory), :CIRCLE)) do
            JR.call(this, :jm_addCircle, [JR.lget(f, :pointVector), JR.lget(f, :shape)])
        else
            JR.call(this, :jm_addRectangle, [JR.lget(f, :pointVector), JR.lget(f, :shape)])
        end
        end
    end)
  end


  def jm_addLine(this, p_pointVector, p_line) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pointVector, p_pointVector)
      JR.lset(f, :line, p_line)
        JR.call(this, :jm_addPoint, [JR.lget(f, :pointVector), JR.call(this, :jm_readInt, [JR.lget(f, :line), JR.get(this, :KEY_X1)]), JR.call(this, :jm_readInt, [JR.lget(f, :line), JR.get(this, :KEY_Y1)])])
        JR.call(this, :jm_addPoint, [JR.lget(f, :pointVector), JR.call(this, :jm_readInt, [JR.lget(f, :line), JR.get(this, :KEY_X2)]), JR.call(this, :jm_readInt, [JR.lget(f, :line), JR.get(this, :KEY_Y2)])])
        JR.call(this, :jm_addSeparator, [JR.lget(f, :pointVector)])
    end)
  end


  def jm_addCircle(this, p_pointVector, p_circle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pointVector, p_pointVector)
      JR.lset(f, :circle, p_circle)
        JR.lset(f, :cx, JR.call(this, :jm_readInt, [JR.lget(f, :circle), JR.get(this, :KEY_CX)]))
        JR.lset(f, :cy, JR.call(this, :jm_readInt, [JR.lget(f, :circle), JR.get(this, :KEY_CY)]))
        JR.lset(f, :radius, JR.call(this, :jm_readInt, [JR.lget(f, :circle), JR.get(this, :KEY_R)]))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) <= JR.get(this, :CIRCLE_SEGMENTS)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :angle, JR.divide((((J.Math.jstatic_PI() * 2.0) * JR.lget(f, :index))), JR.get(this, :CIRCLE_SEGMENTS)))
            JR.lset(f, :x, JR.int32(round(JR.add((JR.lget(f, :cx) * 1.0), ((:math.cos(JR.lget(f, :angle)) * (JR.lget(f, :radius) * 1.0)))))))
            JR.lset(f, :y, JR.int32(round(JR.add((JR.lget(f, :cy) * 1.0), ((:math.sin(JR.lget(f, :angle)) * (JR.lget(f, :radius) * 1.0)))))))
            JR.call(this, :jm_addPoint, [JR.lget(f, :pointVector), JR.lget(f, :x), JR.lget(f, :y)])
        end)
        JR.call(this, :jm_addSeparator, [JR.lget(f, :pointVector)])
    end)
  end


  def jm_addRectangle(this, p_pointVector, p_rectangle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pointVector, p_pointVector)
      JR.lset(f, :rectangle, p_rectangle)
        JR.lset(f, :x, JR.call(this, :jm_readInt, [JR.lget(f, :rectangle), JR.get(this, :KEY_X), 0]))
        JR.lset(f, :y, JR.call(this, :jm_readInt, [JR.lget(f, :rectangle), JR.get(this, :KEY_Y), 0]))
        JR.lset(f, :width, JR.call(this, :jm_readInt, [JR.lget(f, :rectangle), JR.get(JR.get(this, :graphicsStrings), :WIDTH)]))
        JR.lset(f, :height, JR.call(this, :jm_readInt, [JR.lget(f, :rectangle), JR.get(JR.get(this, :graphicsStrings), :HEIGHT)]))
        JR.call(this, :jm_addPoint, [JR.lget(f, :pointVector), JR.lget(f, :x), JR.lget(f, :y)])
        JR.call(this, :jm_addPoint, [JR.lget(f, :pointVector), JR.int32(JR.lget(f, :x) + JR.lget(f, :width)), JR.lget(f, :y)])
        JR.call(this, :jm_addPoint, [JR.lget(f, :pointVector), JR.int32(JR.lget(f, :x) + JR.lget(f, :width)), JR.int32(JR.lget(f, :y) + JR.lget(f, :height))])
        JR.call(this, :jm_addPoint, [JR.lget(f, :pointVector), JR.lget(f, :x), JR.int32(JR.lget(f, :y) + JR.lget(f, :height))])
        JR.call(this, :jm_addPoint, [JR.lget(f, :pointVector), JR.lget(f, :x), JR.lget(f, :y)])
        JR.call(this, :jm_addSeparator, [JR.lget(f, :pointVector)])
    end)
  end


  def jm_addPoint(this, p_pointVector, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pointVector, p_pointVector)
      JR.lset(f, :x, p_x)
      JR.lset(f, :y, p_y)
        JR.call(JR.lget(f, :pointVector), :jm_add, [JR.afrom([JR.lget(f, :x), JR.lget(f, :y)])])
    end)
  end


  def jm_addSeparator(this, p_pointVector) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pointVector, p_pointVector)
        JR.call(JR.lget(f, :pointVector), :jm_add, [JR.afrom([JR.aget(JR.get(this, :SHAPE_SEPARATOR), 0), JR.aget(JR.get(this, :SHAPE_SEPARATOR), 1)])])
    end)
  end


  def jm_readInt(this, p_anyType, p_key) when (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :anyType, p_anyType)
      JR.lset(f, :key, p_key)
        JR.lset(f, :value, JR.call(JR.lget(f, :anyType), :jm_get, [JR.lget(f, :key)]))
        if (JR.lget(f, :value) == nil) do
            throw({:jexception, JR.exception("IllegalArgumentException", JR.get(this, :ERROR_MISSING_KEY_PREFIX) <> JR.lget(f, :key))})
        end
        throw({:jreturn, JR.call(this, :jm_toInt, [JR.lget(f, :value), JR.lget(f, :key)])})
    end)
  end


  def jm_readInt(this, p_anyType, p_key, p_defaultValue) when (is_binary(p_key) or is_nil(p_key)) and is_integer(p_defaultValue) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :anyType, p_anyType)
      JR.lset(f, :key, p_key)
      JR.lset(f, :defaultValue, p_defaultValue)
        try do
            if JR.call(JR.lget(f, :anyType), :jm_has, [JR.lget(f, :key)]) do
                JR.lset(f, :value, JR.call(JR.lget(f, :anyType), :jm_get, [JR.lget(f, :key)]))
                throw({:jreturn, JR.call(this, :jm_toInt, [JR.lget(f, :value), JR.lget(f, :key)])})
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.lget(f, :e), :jm_printStackTrace, [])
        end
        throw({:jreturn, JR.lget(f, :defaultValue)})
    end)
  end


  def jm_toInt(this, p_value, p_key) when (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :value, p_value)
      JR.lset(f, :key, p_key)
        if JR.instance_of(JR.lget(f, :value), Number) do
            throw({:jreturn, JR.int32(round(JR.call((JR.lget(f, :value)), :jm_doubleValue, [])))})
        end
        if JR.instance_of(JR.lget(f, :value), String) do
            throw({:jreturn, JR.int32(round(String.to_float(String.trim(JR.lget(f, :value)))))})
        end
        throw({:jexception, JR.exception("IllegalArgumentException", JR.get(this, :ERROR_INVALID_NUMBER_PREFIX) <> JR.lget(f, :key))})
    end)
  end


  def jm_asObject(this, p_value, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :value, p_value)
      JR.lset(f, :name, p_name)
        if JR.instance_of(JR.lget(f, :value), JSONObject) do
            throw({:jreturn, JR.lget(f, :value)})
        end
        throw({:jexception, JR.exception("IllegalArgumentException", JR.get(this, :ERROR_EXPECTED_OBJECT_PREFIX) <> JR.lget(f, :name))})
    end)
  end


  def jm_toPoints(this, p_pointVector) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pointVector, p_pointVector)
        if (JR.call(JR.lget(f, :pointVector), :jm_size, []) == 0) do
            throw({:jreturn, JR.get(this, :EMPTY_POINTS)})
        end
        JR.lset(f, :points, JR.anew_of(JR.call(JR.lget(f, :pointVector), :jm_size, []), fn -> JR.anew(2, 0) end))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.call(JR.lget(f, :pointVector), :jm_size, [])) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :point, JR.call(JR.lget(f, :pointVector), :jm_get, [JR.lget(f, :index)]))
            JR.aset(JR.lget(f, :points), JR.lget(f, :index), JR.lget(f, :point))
        end)
        throw({:jreturn, JR.lget(f, :points)})
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :args, p_args)
        JR.lset(f, :svgAsJson, "{\"svg\": {\n" <> "    \"rect\": {\n" <> "        \"width\": 20,\n" <> "        \"fill\": \"\#008c00\",\n" <> "        \"height\": 20\n" <> "    },\n" <> "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n" <> "    \"width\": 20,\n" <> "    \"height\": 20\n" <> "}}\n")
        JR.lset(f, :points, JR.call(SVGAsJSONSimpleLoader.jm_getInstance(), :jm_load, [JR.lget(f, :svgAsJson)]))
        JR.lset(f, :stringBuilder, StringMaker.jnew())
        JR.lset(f, :size, JR.alength(JR.lget(f, :points)))
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
            JR.lset(f, :size2, JR.alength(JR.aget(JR.lget(f, :points), JR.lget(f, :index))))
            JR.lset(f, :index2, 0)
            JR.jfor(fn -> (JR.lget(f, :index2) < JR.lget(f, :size2)) end, fn -> JR.lpostinc(f, :index2, 1) end, fn ->
                JR.call(JR.lget(f, :stringBuilder), :jm_appendint, [JR.int32(JR.aget(JR.aget(JR.lget(f, :points), JR.lget(f, :index)), JR.lget(f, :index2)))])
                JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COMMA)])
            end)
        end)
        IO.puts(JR.str(JR.call(JR.lget(f, :stringBuilder), :jm_toString, [])))
    end)
  end
end


