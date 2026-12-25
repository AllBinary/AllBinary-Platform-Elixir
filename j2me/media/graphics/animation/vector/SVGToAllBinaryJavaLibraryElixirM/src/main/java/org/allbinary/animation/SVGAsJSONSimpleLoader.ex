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

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_load), do: String
  def jparam_type(:jm_addSeparator), do: BasicArrayList
  def jparam_type(:jm_toPoints), do: BasicArrayList
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(SVGAsJSONSimpleLoader.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :graphicsStrings, GraphicsStrings.jm_getInstance())
        JR.rput(this, :shapeTypeFactory, ShapeTypeFactory.jm_getInstance())
        JR.rput(this, :KEY_SVG, "svg")
        JR.rput(this, :KEY_X1, "x1")
        JR.rput(this, :KEY_Y1, "y1")
        JR.rput(this, :KEY_X2, "x2")
        JR.rput(this, :KEY_Y2, "y2")
        JR.rput(this, :KEY_CX, "cx")
        JR.rput(this, :KEY_CY, "cy")
        JR.rput(this, :KEY_R, "r")
        JR.rput(this, :KEY_X, JR.get(PositionStrings.jm_getInstance(), :X))
        JR.rput(this, :KEY_Y, JR.get(PositionStrings.jm_getInstance(), :Y))
        JR.rput(this, :ERROR_PARSE_SVG_JSON, "Unable to parse SVG JSON")
        JR.rput(this, :ERROR_MISSING_KEY_PREFIX, "Missing key: ")
        JR.rput(this, :ERROR_INVALID_NUMBER_PREFIX, "Invalid number for key: ")
        JR.rput(this, :ERROR_EXPECTED_OBJECT_PREFIX, "Expected object for: ")
        JR.rput(this, :EMPTY_POINTS, PrimitiveIntUtil.jm_getTwoDimensionalArrayInstance())
        JR.rput(this, :SHAPE_SEPARATOR, JR.afrom([1000, 1000]))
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
    JR.class_init(__MODULE__)
    SVGAsJSONSimpleLoader.jstatic_instance()
  end


  def jm_load(this, p_svgAsJson) when (is_binary(p_svgAsJson) or is_nil(p_svgAsJson)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (p_svgAsJson == nil) do
            throw({:jreturn, JR.get(this, :EMPTY_POINTS)})
        end
        try do
            l_root = JSONObject.jnew(p_svgAsJson)
            l_svgValue = JR.call(l_root, :jm_opt, [JR.get(this, :KEY_SVG)])
            l_svg = (if (l_svgValue == nil), do: l_root, else: __MODULE__.jm_asObject(this, l_svgValue, JR.get(this, :KEY_SVG)))
            l_pointVector = BasicArrayListD.jnew()
            l_objectArray = JR.call(l_svg, :jm_keysAsArray, [])
            l_size = JR.alength(l_objectArray)
            (jloop_n71219 = fn jloop_n71219, l_index ->
              if (l_index < l_size) do
                l_key = JR.aget(l_objectArray, l_index)
                l_value = JR.call(l_svg, :jm_opt, [l_key])
                if JR.call(JR.get(JR.get(this, :shapeTypeFactory), :KEY_LINE), :jm_equals, [l_key]) do
                    __MODULE__.jm_addShapes(this, l_pointVector, l_value, JR.get(JR.get(this, :shapeTypeFactory), :LINE))
                else
                    if JR.call(JR.get(this, :shapeTypeFactory), :jm_equals, [l_key]) do
                    __MODULE__.jm_addShapes(this, l_pointVector, l_value, JR.get(JR.get(this, :shapeTypeFactory), :CIRCLE))
                else
                    if (JR.call(JR.get(JR.get(this, :shapeTypeFactory), :KEY_RECT), :jm_equals, [l_key]) || JR.call(JR.get(JR.get(this, :shapeTypeFactory), :KEY_RECTANGLE), :jm_equals, [l_key])) do
                    __MODULE__.jm_addShapes(this, l_pointVector, l_value, JR.get(JR.get(this, :shapeTypeFactory), :RECTANGLE))
                end
                end
                end
                jloop_n71219.(jloop_n71219, JR.int32(l_index + 1))
              end
            end
            jloop_n71219.(jloop_n71219, 0))
            throw({:jreturn, __MODULE__.jm_toPoints(this, l_pointVector)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "JSONException", JSONException) ->
                        JR.lset(f, :e, jexception)
            throw({:jexception, JR.exception("IllegalArgumentException", JR.get(this, :ERROR_PARSE_SVG_JSON), JR.lget(f, :e))})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_addShapes(this, p_pointVector, p_value, p_shapeType) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.instance_of(p_value, JSONArray) do
            l_array = p_value
            l_size = JR.call(l_array, :jm_length, [])
            (jloop_n72114 = fn jloop_n72114, l_index ->
              if (l_index < l_size) do
                __MODULE__.jm_addShape(this, p_pointVector, JR.call(l_array, :jm_opt, [l_index]), p_shapeType)
                jloop_n72114.(jloop_n72114, JR.int32(l_index + 1))
              end
            end
            jloop_n72114.(jloop_n72114, 0))
        else
            __MODULE__.jm_addShape(this, p_pointVector, p_value, p_shapeType)
        end
    end)
  end


  def jm_addShape(this, p_pointVector, p_value, p_shapeType) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_shape = __MODULE__.jm_asObject(this, p_value, JR.call(p_shapeType, :jm_getName, []))
        if (p_shapeType == JR.get(JR.get(this, :shapeTypeFactory), :LINE)) do
            __MODULE__.jm_addLine(this, p_pointVector, l_shape)
        else
            if (p_shapeType == JR.get(JR.get(this, :shapeTypeFactory), :CIRCLE)) do
            __MODULE__.jm_addCircle(this, p_pointVector, l_shape)
        else
            __MODULE__.jm_addRectangle(this, p_pointVector, l_shape)
        end
        end
    end)
  end


  def jm_addLine(this, p_pointVector, p_line) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_addPoint(this, p_pointVector, __MODULE__.jm_readInt(this, p_line, JR.get(this, :KEY_X1)), __MODULE__.jm_readInt(this, p_line, JR.get(this, :KEY_Y1)))
        __MODULE__.jm_addPoint(this, p_pointVector, __MODULE__.jm_readInt(this, p_line, JR.get(this, :KEY_X2)), __MODULE__.jm_readInt(this, p_line, JR.get(this, :KEY_Y2)))
        __MODULE__.jm_addSeparator(this, p_pointVector)
    end)
  end


  def jm_addCircle(this, p_pointVector, p_circle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_cx = __MODULE__.jm_readInt(this, p_circle, JR.get(this, :KEY_CX))
        l_cy = __MODULE__.jm_readInt(this, p_circle, JR.get(this, :KEY_CY))
        l_radius = __MODULE__.jm_readInt(this, p_circle, JR.get(this, :KEY_R))
        (jloop_n73206 = fn jloop_n73206, l_index ->
          if (l_index <= JR.get(this, :CIRCLE_SEGMENTS)) do
            l_angle = JR.fdiv((((J.Math.jstatic_PI() * 2.0) * (l_index * 1.0))), (JR.get(this, :CIRCLE_SEGMENTS) * 1.0))
            l_x = JR.int32(JR.jround(((l_cx * 1.0) + ((:math.cos(l_angle) * (l_radius * 1.0))))))
            l_y = JR.int32(JR.jround(((l_cy * 1.0) + ((:math.sin(l_angle) * (l_radius * 1.0))))))
            __MODULE__.jm_addPoint(this, p_pointVector, l_x, l_y)
            jloop_n73206.(jloop_n73206, JR.int32(l_index + 1))
          end
        end
        jloop_n73206.(jloop_n73206, 0))
        __MODULE__.jm_addSeparator(this, p_pointVector)
    end)
  end


  def jm_addRectangle(this, p_pointVector, p_rectangle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_x = __MODULE__.jm_readInt(this, p_rectangle, JR.get(this, :KEY_X), 0)
        l_y = __MODULE__.jm_readInt(this, p_rectangle, JR.get(this, :KEY_Y), 0)
        l_width = __MODULE__.jm_readInt(this, p_rectangle, JR.get(JR.get(this, :graphicsStrings), :WIDTH))
        l_height = __MODULE__.jm_readInt(this, p_rectangle, JR.get(JR.get(this, :graphicsStrings), :HEIGHT))
        __MODULE__.jm_addPoint(this, p_pointVector, l_x, l_y)
        __MODULE__.jm_addPoint(this, p_pointVector, JR.int32(l_x + l_width), l_y)
        __MODULE__.jm_addPoint(this, p_pointVector, JR.int32(l_x + l_width), JR.int32(l_y + l_height))
        __MODULE__.jm_addPoint(this, p_pointVector, l_x, JR.int32(l_y + l_height))
        __MODULE__.jm_addPoint(this, p_pointVector, l_x, l_y)
        __MODULE__.jm_addSeparator(this, p_pointVector)
    end)
  end


  def jm_addPoint(this, p_pointVector, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_pointVector, :jm_add, [JR.afrom([p_x, p_y])])
    end)
  end


  def jm_addSeparator(this, p_pointVector) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_pointVector, :jm_add, [JR.afrom([JR.aget(JR.get(this, :SHAPE_SEPARATOR), 0), JR.aget(JR.get(this, :SHAPE_SEPARATOR), 1)])])
    end)
  end


  def jm_readInt(this, p_anyType, p_key) when (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_value = JR.call(p_anyType, :jm_get, [p_key])
        if (l_value == nil) do
            throw({:jexception, JR.exception("IllegalArgumentException", JR.str(JR.get(this, :ERROR_MISSING_KEY_PREFIX)) <> JR.str(p_key))})
        end
        throw({:jreturn, __MODULE__.jm_toInt(this, l_value, p_key)})
    end)
  end


  def jm_readInt(this, p_anyType, p_key, p_defaultValue) when (is_binary(p_key) or is_nil(p_key)) and is_integer(p_defaultValue) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.call(p_anyType, :jm_has, [p_key]) do
                l_value = JR.call(p_anyType, :jm_get, [p_key])
                throw({:jreturn, __MODULE__.jm_toInt(this, l_value, p_key)})
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.lget(f, :e), :jm_printStackTrace, [])
                    true -> throw({:jexception, jexception})
                end
        end
        throw({:jreturn, p_defaultValue})
    end)
  end


  def jm_toInt(this, p_value, p_key) when (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.instance_of(p_value, Number) do
            throw({:jreturn, JR.int32(JR.jround(JR.call((p_value), :jm_doubleValue, [])))})
        end
        if JR.instance_of(p_value, String) do
            throw({:jreturn, JR.int32(JR.jround(String.to_float(String.trim(p_value))))})
        end
        throw({:jexception, JR.exception("IllegalArgumentException", JR.str(JR.get(this, :ERROR_INVALID_NUMBER_PREFIX)) <> JR.str(p_key))})
    end)
  end


  def jm_asObject(this, p_value, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.instance_of(p_value, JSONObject) do
            throw({:jreturn, p_value})
        end
        throw({:jexception, JR.exception("IllegalArgumentException", JR.str(JR.get(this, :ERROR_EXPECTED_OBJECT_PREFIX)) <> JR.str(p_name))})
    end)
  end


  def jm_toPoints(this, p_pointVector) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(p_pointVector, :jm_size, []) == 0) do
            throw({:jreturn, JR.get(this, :EMPTY_POINTS)})
        end
        l_points = JR.anew_of(JR.call(p_pointVector, :jm_size, []), fn -> JR.anew(2, 0) end)
        (jloop_n75836 = fn jloop_n75836, l_index ->
          if (l_index < JR.call(p_pointVector, :jm_size, [])) do
            l_point = JR.call(p_pointVector, :jm_get, [l_index])
            JR.aset(l_points, l_index, l_point)
            jloop_n75836.(jloop_n75836, JR.int32(l_index + 1))
          end
        end
        jloop_n75836.(jloop_n75836, 0))
        throw({:jreturn, l_points})
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_svgAsJson = "{\"svg\": {\n" <> "    \"rect\": {\n" <> "        \"width\": 20,\n" <> "        \"fill\": \"\#008c00\",\n" <> "        \"height\": 20\n" <> "    },\n" <> "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n" <> "    \"width\": 20,\n" <> "    \"height\": 20\n" <> "}}\n"
        l_points = JR.call(SVGAsJSONSimpleLoader.jm_getInstance(), :jm_load, [l_svgAsJson])
        l_stringBuilder = StringMaker.jnew()
        l_size = JR.alength(l_points)
        (jloop_n76395 = fn jloop_n76395, l_index ->
          if (l_index < l_size) do
            l_size2 = JR.alength(JR.aget(l_points, l_index))
            (jloop_n76461 = fn jloop_n76461, l_index2 ->
              if (l_index2 < l_size2) do
                JR.call(l_stringBuilder, :jm_appendint, [JR.int32(JR.aget(JR.aget(l_points, l_index), l_index2))])
                JR.call(l_stringBuilder, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COMMA)])
                jloop_n76461.(jloop_n76461, JR.int32(l_index2 + 1))
              end
            end
            jloop_n76461.(jloop_n76461, 0))
            jloop_n76395.(jloop_n76395, JR.int32(l_index + 1))
          end
        end
        jloop_n76395.(jloop_n76395, 0))
        IO.puts(JR.str(JR.call(l_stringBuilder, :jm_toString, [])))
    end)
  end
end


