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
# package org.allbinary.graphics.draw

defmodule DrawVerticalStringUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(DrawVerticalStringUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :EMPTY_STRING, nil)
    JR.put(this, :anchor, 0)
    JR.put(this, :charHeight, 0)
    JR.put(this, :offsetY, 0)
    JR.put(this, :offsetXArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :EMPTY_STRING, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.put(this, :anchor, Anchor.jstatic_TOP_LEFT())
        
        
        JR.rput(this, :offsetXArray, JR.get(NullUtil.jm_getInstance(), :NULL_INT_ARRAY))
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
    DrawVerticalStringUtil.jstatic_instance()
  end


  def jm_updateMeasurement(this, p_graphics, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_openGLFeatureUtil = OpenGLFeatureUtil.jm_getInstance()
        l_font = JR.call(p_graphics, :jm_getFont, [])
        JR.put(this, :charHeight, JR.call(l_font, :jm_getHeight, []))
        JR.put(this, :offsetY, 0)
        l_isExact = !TextAnimation.jm_isFontTextureOffset()
        if l_isExact do
            nil
        else
            if J2MEUtil.jm_isHTML() do
            JR.put(this, :charHeight, JR.int32(JR.get(this, :charHeight) + 1))
        else
            if JR.call(l_openGLFeatureUtil, :jm_isAnyThreed, []) do
            JR.put(this, :charHeight, JR.int32(JR.get(this, :charHeight) + 2))
            if AndroidUtil.jm_isAndroid() do
                nil
            else
                JR.put(this, :offsetY, JR.int32(2 + (div(JR.int32(JR.get(this, :charHeight) * 2), 3))))
            end
        end
        end
        end
        l_size = JR.string_length(p_string)
        JR.lset(f, :aChar, 0)
        l_offsetXArray = JR.anew(l_size, 0, "I")
        (jloop_n69878 = fn jloop_n69878, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :aChar, JR.char_at(p_string, l_index))
            if l_isExact do
                JR.aset(l_offsetXArray, l_index, JR.int32(-(Bitwise.bsr(JR.call(l_font, :jm_charWidth, [JR.lget(f, :aChar)]), 1))))
            else
                if JR.call(l_openGLFeatureUtil, :jm_isAnyThreed, []) do
                JR.aset(l_offsetXArray, l_index, div(JR.call(l_font, :jm_charWidth, [JR.lget(f, :aChar)]), 2))
            end
            end
            jloop_n69878.(jloop_n69878, JR.int32(l_index - 1))
          end
        end
        jloop_n69878.(jloop_n69878, JR.int32(l_size - 1)))
        JR.rput(this, :offsetXArray, l_offsetXArray)
    end)
  end


  def jm_paintVerticle(this, p_graphics, p_string, p_x, p_y, p_anchor) when (is_binary(p_string) or is_nil(p_string)) and is_integer(p_x) and is_integer(p_y) and is_integer(p_anchor) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.string_length(p_string)
        JR.lset(f, :aChar, 0)
        (jloop_n70367 = fn jloop_n70367, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :aChar, JR.char_at(p_string, l_index))
            JR.call(p_graphics, :jm_drawChar, [JR.lget(f, :aChar), JR.int32(p_x + JR.aget(JR.get(this, :offsetXArray), l_index)), JR.int32(JR.int32(p_y + (JR.int32(JR.get(this, :charHeight) * l_index))) + JR.get(this, :offsetY)), p_anchor])
            jloop_n70367.(jloop_n70367, JR.int32(l_index - 1))
          end
        end
        jloop_n70367.(jloop_n70367, JR.int32(l_size - 1)))
    end)
  end


  def jm_drawCenterString(this, p_graphics, p_string, p_offset, p_length, p_x, p_y) when (is_binary(p_string) or is_nil(p_string)) and is_integer(p_offset) and is_integer(p_length) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_width = (Bitwise.bsr(JR.call(JR.call(p_graphics, :jm_getFont, []), :jm_substringWidth, [p_string, p_offset, p_length]), 1))
        try do
            JR.call(p_graphics, :jm_drawSubstring, [p_string, p_offset, p_length, JR.int32(p_x - l_width), p_y, JR.get(this, :anchor)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Exception: stringLength: "]), :jm_appendint, [JR.string_length(p_string)]), :jm_append, [" offset: "]), :jm_appendint, [p_offset]), :jm_append, [" currentLength: "]), :jm_appendint, [p_length]), :jm_toString, []), this, "drawCenterString")
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_drawCenterStrings(this, p_graphics, p_stringArray, p_maxWidth, p_x, p_y) when is_integer(p_maxWidth) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :extraLines, 0)
        (jloop_n71311 = fn jloop_n71311, l_index ->
          if (l_index < JR.alength(p_stringArray)) do
            l_string = JR.aget(p_stringArray, l_index)
            if (l_string != JR.get(this, :EMPTY_STRING)) do
                l_width = JR.call(JR.call(p_graphics, :jm_getFont, []), :jm_stringWidth, [l_string])
                JR.lset(f, :minTotalLines, 1)
                if (l_width > p_maxWidth) do
                    JR.lset(f, :minTotalLines, JR.int32((JR.idiv(l_width, p_maxWidth)) + 1))
                end
                l_linePortion = JR.idiv(JR.string_length(l_string), JR.lget(f, :minTotalLines))
                JR.lset(f, :offset, 0)
                JR.lset(f, :currentLength, l_linePortion)
                l_size = JR.string_length(l_string)
                JR.jwhile(fn -> (JR.lget(f, :offset) < l_size) end, fn ->
                    if (JR.int32(JR.lget(f, :offset) + JR.lget(f, :currentLength)) > l_size) do
                        JR.lset(f, :currentLength, JR.int32(l_size - JR.lget(f, :offset)))
                    end
                    if (JR.int32(JR.lget(f, :offset) + JR.lget(f, :currentLength)) != l_size) do
                        JR.jwhile(fn -> ((JR.lget(f, :currentLength) > 0) && (JR.call(JR.aget(p_stringArray, l_index), :jm_charAt, [JR.int32(JR.lget(f, :offset) + JR.lget(f, :currentLength))]) != ?\s)) end, fn ->
                            JR.lpostinc(f, :currentLength, -1, :int32)
                        end)
                        if (JR.lget(f, :currentLength) <= 4) do
                            JR.lset(f, :currentLength, l_linePortion)
                        end
                    end
                    JR.call(this, :jm_drawCenterString, [p_graphics, l_string, JR.lget(f, :offset), JR.lget(f, :currentLength), p_x, JR.int32(p_y + (JR.int32((JR.int32(l_index + JR.lpostinc(f, :extraLines, 1, :int32))) * JR.get(this, :charHeight))))])
                    JR.lset(f, :offset, JR.int32(JR.lget(f, :offset) + JR.lget(f, :currentLength)))
                    JR.lset(f, :currentLength, l_linePortion)
                end)
                JR.lpostinc(f, :extraLines, -1, :int32)
            end
            jloop_n71311.(jloop_n71311, JR.int32(l_index + 1))
          end
        end
        jloop_n71311.(jloop_n71311, 0))
    end)
  end
end


