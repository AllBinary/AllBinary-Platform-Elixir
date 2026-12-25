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
# package org.allbinary.graphics.displayable

defmodule DisplayInfoSingleton do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: String
  def jparam_type(:jm_toStringAppend), do: StringMaker
  def jparam_type(:jm_setScalableListener), do: BaseScalable
  def jparam_type(_), do: nil

def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(DisplayInfoSingleton.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonLabels, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :ORIENTATION, nil)
    JR.put(this, :ADJUSTING_FOR_SCALING_IN_PORTRAIT, nil)
    JR.put(this, :ADJUSTING_FOR_SCALING_IN_LANDSCAPE, nil)
    JR.put(this, :last, nil)
    JR.put(this, :lastHalf, nil)
    JR.put(this, :full, nil)
    JR.put(this, :top, 0)
    JR.put(this, :left, 0)
    JR.put(this, :xOffset, 0)
    JR.put(this, :yOffset, 0)
    JR.put(this, :scaleLargestTo, 0.0)
    JR.put(this, :WIDTH, 0)
    JR.put(this, :HEIGHT, 0)
    JR.put(this, :CUSTOM_WIDTH, 0)
    JR.put(this, :CUSTOM_HEIGHT, 0)
    JR.put(this, :scalableListener, nil)
    JR.put(this, :displayRatio, 0.0)
    JR.put(this, :ratio, 0.0)
    JR.put(this, :SET_LAST_SIZE_METHOD_NAME, nil)
    JR.put(this, :FULL_WIDTH, nil)
    JR.put(this, :FULL_HEIGHT, nil)
    JR.put(this, :LAST_WIDTH, nil)
    JR.put(this, :LAST_HEIGHT, nil)
    JR.put(this, :PORTRAIT, nil)
    JR.put(this, :LANDSCAPE, nil)
    JR.put(this, :displayChangeEvent, nil)
    JR.put(this, :FIRE_METHOD_NAME, nil)
    JR.put(this, :REASON, nil)
    JR.put(this, :UPDATE_FROM_ORIENTATION_CHANGE, nil)
    JR.put(this, :list, nil)
    JR.put(this, :DISPLAY_INFO, nil)
    JR.put(this, :FULL, nil)
    JR.put(this, :LAST, nil)
    JR.put(this, :LAST_HALF, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonLabels, CommonLabels.jm_getInstance())
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :ORIENTATION, "ORIENTATION")
        JR.rput(this, :ADJUSTING_FOR_SCALING_IN_PORTRAIT, "Adjusting for Scaling in portrait display ratio: ")
        JR.rput(this, :ADJUSTING_FOR_SCALING_IN_LANDSCAPE, "Adjusting for Scaling in landscape display ratio: ")
        JR.rput(this, :last, JR.anew(4, 0, "I"))
        JR.rput(this, :lastHalf, JR.anew(4, 0, "I"))
        JR.rput(this, :full, JR.anew(4, 0, "I"))
        
        
        
        
        
        JR.put(this, :WIDTH, 0)
        JR.put(this, :HEIGHT, 1)
        JR.put(this, :CUSTOM_WIDTH, 2)
        JR.put(this, :CUSTOM_HEIGHT, 3)
        JR.rput(this, :scalableListener, BaseScalable.jnew())
        
        JR.put(this, :ratio, 1.0)
        JR.rput(this, :SET_LAST_SIZE_METHOD_NAME, "setLastSize")
        JR.rput(this, :FULL_WIDTH, " FullWidth: ")
        JR.rput(this, :FULL_HEIGHT, " FullHeight: ")
        JR.rput(this, :LAST_WIDTH, "LastWidth: ")
        JR.rput(this, :LAST_HEIGHT, " LastHeight: ")
        JR.rput(this, :PORTRAIT, "Portrait")
        JR.rput(this, :LANDSCAPE, "Landscape")
        JR.rput(this, :displayChangeEvent, DisplayChangeEvent.jnew(this))
        JR.rput(this, :FIRE_METHOD_NAME, "fire")
        JR.rput(this, :REASON, "reason: ")
        JR.rput(this, :UPDATE_FROM_ORIENTATION_CHANGE, "Updating from Orientation Change ")
        JR.rput(this, :list, BasicArrayListD.jnew())
        JR.rput(this, :DISPLAY_INFO, "Display Info: ")
        JR.rput(this, :FULL, "full")
        JR.rput(this, :LAST, "last")
        JR.rput(this, :LAST_HALF, "lastHalf")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    DisplayInfoSingleton.jstatic_SINGLETON()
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
      JObject.jinit(this)
      jinitfields(this)
        l_size = JR.alength(JR.get(this, :last))
        (jloop_n79158 = fn jloop_n79158, l_index ->
          if (l_index < l_size) do
            JR.aset(JR.get(this, :last), l_index, 0)
            JR.aset(JR.get(this, :lastHalf), l_index, 0)
            JR.aset(JR.get(this, :full), l_index, 0)
            jloop_n79158.(jloop_n79158, JR.int32(l_index + 1))
          end
        end
        jloop_n79158.(jloop_n79158, 0))
        if AndroidUtil.jm_isAndroid() do
            JR.put(this, :scaleLargestTo, 640.0)
        else
            JR.put(this, :scaleLargestTo, 1080.0)
        end
    end)
  end


  def jm_getLastHalf(this) do
    _ = this
    JR.get(this, :lastHalf)
  end


  def jm_getLast(this) do
    _ = this
    JR.get(this, :last)
  end


  def jm_getFull(this) do
    _ = this
    JR.get(this, :full)
  end


  def jm_getScaleLargestTo(this) do
    _ = this
    JR.get(this, :scaleLargestTo)
  end


  def jm_setScaleLargestTo(this, p_scaleLargestTo) when is_integer(p_scaleLargestTo) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :scaleLargestTo, JR.i2f(p_scaleLargestTo))
    end)
  end


  def jm_setLastSize(this, p_aLastWidth, p_aLastHeight, p_reason) when is_integer(p_aLastWidth) and is_integer(p_aLastHeight) and (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.aget(JR.get(this, :full), JR.get(this, :WIDTH)) != p_aLastWidth) || (JR.aget(JR.get(this, :full), JR.get(this, :HEIGHT)) != p_aLastHeight)) do
            __MODULE__.jm_setLastSizeForce(this, p_aLastWidth, p_aLastHeight, p_reason)
        end
    end)
  end


  def jm_setLastSizeForce(this, p_aLastWidth, p_aLastHeight, p_reason) when is_integer(p_aLastWidth) and is_integer(p_aLastHeight) and (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :aLastWidth, p_aLastWidth)
      JR.lset(f, :aLastHeight, p_aLastHeight)
        l_stringMaker = StringMaker.jnew()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START_LABEL)]), :jm_append, [p_reason]), :jm_toString, []), this, JR.get(this, :SET_LAST_SIZE_METHOD_NAME)])
        l_aFullWidth = JR.lget(f, :aLastWidth)
        l_aFullHeight = JR.lget(f, :aLastHeight)
        JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(this, :FULL_WIDTH)]), :jm_appendint, [l_aFullWidth]), :jm_append, [JR.get(this, :FULL_HEIGHT)]), :jm_appendint, [l_aFullHeight]), :jm_append, [JR.call(this, :jm_toString, [])]), :jm_toString, []), this, JR.get(this, :SET_LAST_SIZE_METHOD_NAME)])
        l_operatingSystemInterface = JR.call(OperatingSystemFactory.jm_getInstance(), :jm_getOperatingSystemInstance, [])
        if JR.call(l_operatingSystemInterface, :jm_isOverScan, []) do
            JR.lset(f, :aLastWidth, div(JR.int32(JR.lget(f, :aLastWidth) * JR.call(l_operatingSystemInterface, :jm_getOverScanXPercent, [])), 100))
            JR.lset(f, :aLastHeight, div(JR.int32(JR.lget(f, :aLastHeight) * JR.call(l_operatingSystemInterface, :jm_getOverScanYPercent, [])), 100))
        end
        if JR.call(l_operatingSystemInterface, :jm_isScalable, []) do
            if JR.call(this, :jm_isPortraitWH, [JR.lget(f, :aLastWidth), JR.lget(f, :aLastHeight)]) do
                if (JR.i2f(JR.lget(f, :aLastHeight)) > JR.get(this, :scaleLargestTo)) do
                    JR.put(this, :displayRatio, JR.f32(JR.fdiv(JR.get(this, :scaleLargestTo), JR.i2f(JR.lget(f, :aLastHeight)))))
                    JR.put(this, :ratio, JR.f32(JR.fdiv(JR.i2f(JR.lget(f, :aLastHeight)), JR.get(this, :scaleLargestTo))))
                    JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(this, :ADJUSTING_FOR_SCALING_IN_PORTRAIT)]), :jm_appendfloat, [JR.get(this, :displayRatio)]), :jm_toString, []), this, JR.get(this, :SET_LAST_SIZE_METHOD_NAME)])
                    JR.lset(f, :aLastWidth, JR.int32(JR.d2i(((JR.i2f(JR.lget(f, :aLastWidth)) * JR.get(this, :displayRatio))))))
                    JR.lset(f, :aLastHeight, JR.int32(JR.d2i(((JR.i2f(JR.lget(f, :aLastHeight)) * JR.get(this, :displayRatio))))))
                    JR.call(JR.get(this, :scalableListener), :jm_scale, [JR.get(this, :ratio)])
                else
                    JR.put(this, :ratio, 1.0)
                    JR.call(JR.get(this, :scalableListener), :jm_scale, [JR.get(this, :ratio)])
                end
            else
                if (JR.i2f(JR.lget(f, :aLastWidth)) > JR.get(this, :scaleLargestTo)) do
                    JR.put(this, :displayRatio, JR.f32(JR.fdiv(JR.get(this, :scaleLargestTo), JR.i2f(JR.lget(f, :aLastWidth)))))
                    JR.put(this, :ratio, JR.f32(JR.fdiv(JR.i2f(JR.lget(f, :aLastWidth)), JR.get(this, :scaleLargestTo))))
                    JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(this, :ADJUSTING_FOR_SCALING_IN_LANDSCAPE)]), :jm_appendfloat, [JR.get(this, :displayRatio)]), :jm_toString, []), this, JR.get(this, :SET_LAST_SIZE_METHOD_NAME)])
                    JR.lset(f, :aLastWidth, JR.int32(JR.d2i(((JR.i2f(JR.lget(f, :aLastWidth)) * JR.get(this, :displayRatio))))))
                    JR.lset(f, :aLastHeight, JR.int32(JR.d2i(((JR.i2f(JR.lget(f, :aLastHeight)) * JR.get(this, :displayRatio))))))
                    JR.call(JR.get(this, :scalableListener), :jm_scale, [JR.get(this, :ratio)])
                else
                    JR.put(this, :ratio, 1.0)
                    JR.call(JR.get(this, :scalableListener), :jm_scale, [JR.get(this, :ratio)])
                end
            end
        end
        JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(this, :LAST_WIDTH)]), :jm_appendint, [JR.lget(f, :aLastWidth)]), :jm_append, [JR.get(this, :LAST_HEIGHT)]), :jm_appendint, [JR.lget(f, :aLastHeight)]), :jm_toString, []), this, JR.get(this, :SET_LAST_SIZE_METHOD_NAME)])
        JR.put(this, :xOffset, JR.int32(l_aFullWidth - JR.lget(f, :aLastWidth)))
        JR.put(this, :yOffset, JR.int32(l_aFullHeight - JR.lget(f, :aLastHeight)))
        JR.put(this, :left, JR.call(JR.get(this, :scalableListener), :jm_getLeft, [JR.get(this, :xOffset)]))
        JR.put(this, :top, JR.call(JR.get(this, :scalableListener), :jm_getTop, [JR.get(this, :yOffset)]))
        JR.aset(JR.get(this, :full), JR.get(this, :WIDTH), l_aFullWidth)
        JR.aset(JR.get(this, :full), JR.get(this, :HEIGHT), l_aFullHeight)
        JR.aset(JR.get(this, :last), JR.get(this, :WIDTH), JR.lget(f, :aLastWidth))
        JR.aset(JR.get(this, :lastHalf), JR.get(this, :WIDTH), (Bitwise.bsr(JR.aget(JR.get(this, :last), JR.get(this, :WIDTH)), 1)))
        JR.aset(JR.get(this, :last), JR.get(this, :HEIGHT), JR.lget(f, :aLastHeight))
        JR.aset(JR.get(this, :lastHalf), JR.get(this, :HEIGHT), (Bitwise.bsr(JR.aget(JR.get(this, :last), JR.get(this, :HEIGHT)), 1)))
        JR.call(SWTJOGLProcessor.jm_getInstance(), :jm_setCustom, [JR.lget(f, :aLastWidth), JR.lget(f, :aLastHeight), JR.get(this, :ratio)])
        JR.call(this, :jm_add, [JR.get(this, :SET_LAST_SIZE_METHOD_NAME)])
    end)
  end


  def jm_isPortraitWH(this, p_lastWidth, p_lastHeight) when is_integer(p_lastWidth) and is_integer(p_lastHeight) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_lastHeight > p_lastWidth) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isPortrait(this) do
    _ = this
    JR.call(this, :jm_isPortraitWH, [JR.aget(JR.get(this, :last), JR.get(this, :WIDTH)), JR.aget(JR.get(this, :last), JR.get(this, :HEIGHT))])
  end


  def jm_add(this, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringMaker = StringMaker.jnew()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(this, :REASON)]), :jm_append, [p_reason]), :jm_toString, []), this, JR.get(this, :FIRE_METHOD_NAME)])
        JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(this, :jm_toStringAppend, [l_stringMaker]), this, JR.get(this, :FIRE_METHOD_NAME)])
        JR.call(JR.get(this, :list), :jm_add, [p_reason])
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.call(JR.get(this, :list), :jm_size, []) > 0) do
                JR.call(this, :jm_processForced, [])
            end
            JR.call(JR.get(this, :list), :jm_clear, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(this, :FIRE_METHOD_NAME), JR.lget(f, :e))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_processForced(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_swtJOGLProcessor = SWTJOGLProcessor.jm_getInstance()
            JR.call(l_swtJOGLProcessor, :jm_clear, [])
            JR.call(DisplayChangeEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :displayChangeEvent)])
            JR.call(LastDisplayChangeEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :displayChangeEvent)])
            JR.call(l_swtJOGLProcessor, :jm_onSurfaceChanged, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            PreLogUtil.jm_putOE(JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(this, :FIRE_METHOD_NAME), JR.lget(f, :e))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_update(this, p_displayable, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :aLastWidth, JR.call(p_displayable, :jm_getWidth, []))
        JR.lset(f, :aLastHeight, JR.call(p_displayable, :jm_getHeight, []))
        l_aFullWidth = JR.lget(f, :aLastWidth)
        l_aFullHeight = JR.lget(f, :aLastHeight)
        l_stringMaker = StringMaker.jnew()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START_LABEL)]), :jm_append, [p_reason]), :jm_append, [JR.get(this, :LAST_WIDTH)]), :jm_appendint, [JR.lget(f, :aLastWidth)]), :jm_append, [JR.get(this, :LAST_HEIGHT)]), :jm_appendint, [JR.lget(f, :aLastHeight)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)]), :jm_append, [JR.call(this, :jm_toString, [])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :UPDATE)])
        if ((JR.lget(f, :aLastWidth) > 0) && (JR.lget(f, :aLastHeight) > 0)) do
            l_features = Features.jm_getInstance()
            l_openGLFeatureFactory = OpenGLFeatureFactory.jm_getInstance()
            if ((!JR.call(l_features, :jm_isDefault, [JR.get(l_openGLFeatureFactory, :OPENGL)]) || (JR.aget(JR.get(this, :last), JR.get(this, :WIDTH)) != JR.lget(f, :aLastWidth))) || (JR.aget(JR.get(this, :last), JR.get(this, :HEIGHT)) != JR.lget(f, :aLastHeight))) do
                JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(this, :UPDATE_FROM_ORIENTATION_CHANGE)]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :UPDATE)])
                l_operatingSystemInterface = JR.call(OperatingSystemFactory.jm_getInstance(), :jm_getOperatingSystemInstance, [])
                if JR.call(l_operatingSystemInterface, :jm_isOverScan, []) do
                    JR.lset(f, :aLastWidth, div(JR.int32(JR.lget(f, :aLastWidth) * JR.call(l_operatingSystemInterface, :jm_getOverScanXPercent, [])), 100))
                    JR.lset(f, :aLastHeight, div(JR.int32(JR.lget(f, :aLastHeight) * JR.call(l_operatingSystemInterface, :jm_getOverScanYPercent, [])), 100))
                end
                if JR.call(l_operatingSystemInterface, :jm_isScalable, []) do
                    if JR.call(this, :jm_isPortraitWH, [JR.lget(f, :aLastWidth), JR.lget(f, :aLastHeight)]) do
                        if (JR.i2f(JR.lget(f, :aLastHeight)) > JR.get(this, :scaleLargestTo)) do
                            JR.put(this, :displayRatio, JR.f32(JR.fdiv(JR.get(this, :scaleLargestTo), JR.i2f(JR.lget(f, :aLastHeight)))))
                            JR.put(this, :ratio, JR.f32(JR.fdiv(JR.i2f(JR.lget(f, :aLastHeight)), JR.get(this, :scaleLargestTo))))
                            JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(this, :ADJUSTING_FOR_SCALING_IN_PORTRAIT)]), :jm_appendfloat, [JR.get(this, :displayRatio)]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :UPDATE)])
                            JR.lset(f, :aLastWidth, JR.int32(JR.d2i(((JR.i2f(JR.lget(f, :aLastWidth)) * JR.get(this, :displayRatio))))))
                            JR.lset(f, :aLastHeight, JR.int32(JR.d2i(((JR.i2f(JR.lget(f, :aLastHeight)) * JR.get(this, :displayRatio))))))
                            JR.call(JR.get(this, :scalableListener), :jm_scale, [JR.get(this, :ratio)])
                        else
                            JR.put(this, :ratio, 1.0)
                            JR.call(JR.get(this, :scalableListener), :jm_scale, [JR.get(this, :ratio)])
                        end
                    else
                        if (JR.i2f(JR.lget(f, :aLastWidth)) > JR.get(this, :scaleLargestTo)) do
                            JR.put(this, :displayRatio, JR.f32(JR.fdiv(JR.get(this, :scaleLargestTo), JR.i2f(JR.lget(f, :aLastWidth)))))
                            JR.put(this, :ratio, JR.f32(JR.fdiv(JR.i2f(JR.lget(f, :aLastWidth)), JR.get(this, :scaleLargestTo))))
                            JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(this, :ADJUSTING_FOR_SCALING_IN_LANDSCAPE)]), :jm_appendfloat, [JR.get(this, :displayRatio)]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :UPDATE)])
                            JR.lset(f, :aLastWidth, JR.int32(JR.d2i(((JR.i2f(JR.lget(f, :aLastWidth)) * JR.get(this, :displayRatio))))))
                            JR.lset(f, :aLastHeight, JR.int32(JR.d2i(((JR.i2f(JR.lget(f, :aLastHeight)) * JR.get(this, :displayRatio))))))
                            JR.call(JR.get(this, :scalableListener), :jm_scale, [JR.get(this, :ratio)])
                        else
                            JR.put(this, :ratio, 1.0)
                            JR.call(JR.get(this, :scalableListener), :jm_scale, [JR.get(this, :ratio)])
                        end
                    end
                end
                JR.call(l_stringMaker, :jm_delete, [0, JR.call(l_stringMaker, :jm_length, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_append, [JR.get(this, :UPDATE_FROM_ORIENTATION_CHANGE)]), :jm_append, [JR.get(this, :LAST_WIDTH)]), :jm_appendint, [JR.lget(f, :aLastWidth)]), :jm_append, [JR.get(this, :LAST_HEIGHT)]), :jm_appendint, [JR.lget(f, :aLastHeight)]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :UPDATE)])
                JR.put(this, :xOffset, JR.int32(l_aFullWidth - JR.lget(f, :aLastWidth)))
                JR.put(this, :yOffset, JR.int32(l_aFullHeight - JR.lget(f, :aLastHeight)))
                JR.put(this, :left, JR.call(JR.get(this, :scalableListener), :jm_getLeft, [JR.get(this, :xOffset)]))
                JR.put(this, :top, JR.call(JR.get(this, :scalableListener), :jm_getTop, [JR.get(this, :yOffset)]))
                JR.aset(JR.get(this, :full), JR.get(this, :WIDTH), l_aFullWidth)
                JR.aset(JR.get(this, :full), JR.get(this, :HEIGHT), l_aFullHeight)
                JR.aset(JR.get(this, :last), JR.get(this, :WIDTH), JR.lget(f, :aLastWidth))
                JR.aset(JR.get(this, :lastHalf), JR.get(this, :WIDTH), (Bitwise.bsr(JR.aget(JR.get(this, :last), JR.get(this, :WIDTH)), 1)))
                JR.aset(JR.get(this, :last), JR.get(this, :HEIGHT), JR.lget(f, :aLastHeight))
                JR.aset(JR.get(this, :lastHalf), JR.get(this, :HEIGHT), (Bitwise.bsr(JR.aget(JR.get(this, :last), JR.get(this, :HEIGHT)), 1)))
                JR.call(SWTJOGLProcessor.jm_getInstance(), :jm_setCustom, [JR.lget(f, :aLastWidth), JR.lget(f, :aLastHeight), JR.get(this, :ratio)])
                JR.call(this, :jm_add, [JR.get(JR.get(this, :commonStrings), :UPDATE)])
            end
        end
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        throw({:jreturn, JR.call(this, :jm_toStringAppend, [l_stringBuffer])})
    end)
  end


  def jm_toStringAppend(this, p_stringBuffer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_stringBuffer, :jm_append, [JR.get(this, :DISPLAY_INFO)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(this, :FULL)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonLabels), :WIDTH_LABEL)])
        JR.call(p_stringBuffer, :jm_appendint, [JR.aget(JR.get(this, :full), JR.get(this, :WIDTH))])
        JR.call(p_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(this, :FULL)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonLabels), :HEIGHT_LABEL)])
        JR.call(p_stringBuffer, :jm_appendint, [JR.aget(JR.get(this, :full), JR.get(this, :HEIGHT))])
        JR.call(p_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(this, :LAST)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonLabels), :WIDTH_LABEL)])
        JR.call(p_stringBuffer, :jm_appendint, [JR.aget(JR.get(this, :last), JR.get(this, :WIDTH))])
        JR.call(p_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(this, :LAST)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonLabels), :HEIGHT_LABEL)])
        JR.call(p_stringBuffer, :jm_appendint, [JR.aget(JR.get(this, :last), JR.get(this, :HEIGHT))])
        JR.call(p_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(this, :LAST_HALF)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonLabels), :WIDTH_LABEL)])
        JR.call(p_stringBuffer, :jm_appendint, [JR.aget(JR.get(this, :lastHalf), JR.get(this, :WIDTH))])
        JR.call(p_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(this, :LAST_HALF)])
        JR.call(p_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonLabels), :HEIGHT_LABEL)])
        JR.call(p_stringBuffer, :jm_appendint, [JR.aget(JR.get(this, :lastHalf), JR.get(this, :HEIGHT))])
        JR.call(p_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(p_stringBuffer, :jm_append, [(if JR.call(this, :jm_isPortrait, []), do: JR.get(this, :PORTRAIT), else: JR.get(this, :LANDSCAPE))])
        throw({:jreturn, JR.call(p_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getTop(this) do
    _ = this
    JR.get(this, :top)
  end


  def jm_getLeft(this) do
    _ = this
    JR.get(this, :left)
  end


  def jm_getLastWidth(this) do
    _ = this
    JR.aget(JR.get(this, :last), JR.get(this, :WIDTH))
  end


  def jm_getLastHeight(this) do
    _ = this
    JR.aget(JR.get(this, :last), JR.get(this, :HEIGHT))
  end


  def jm_getLastHalfWidth(this) do
    _ = this
    JR.aget(JR.get(this, :lastHalf), JR.get(this, :WIDTH))
  end


  def jm_getLastHalfHeight(this) do
    _ = this
    JR.aget(JR.get(this, :lastHalf), JR.get(this, :HEIGHT))
  end


  def jm_getCustomLastWidth(this) do
    _ = this
    JR.aget(JR.get(this, :last), JR.get(this, :CUSTOM_WIDTH))
  end


  def jm_getCustomLastHeight(this) do
    _ = this
    JR.aget(JR.get(this, :last), JR.get(this, :CUSTOM_HEIGHT))
  end


  def jm_getRawLastWidth(this) do
    _ = this
    JR.aget(JR.get(this, :last), JR.get(this, :WIDTH))
  end


  def jm_getRawLastHeight(this) do
    _ = this
    JR.aget(JR.get(this, :last), JR.get(this, :HEIGHT))
  end


  def jm_setCustom(this, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.aset(JR.get(this, :last), JR.get(this, :CUSTOM_WIDTH), p_width)
        JR.aset(JR.get(this, :lastHalf), JR.get(this, :CUSTOM_WIDTH), (Bitwise.bsr(JR.aget(JR.get(this, :last), JR.get(this, :CUSTOM_WIDTH)), 1)))
        JR.aset(JR.get(this, :last), JR.get(this, :CUSTOM_HEIGHT), p_height)
        JR.aset(JR.get(this, :lastHalf), JR.get(this, :CUSTOM_HEIGHT), (Bitwise.bsr(JR.aget(JR.get(this, :last), JR.get(this, :CUSTOM_HEIGHT)), 1)))
    end)
  end


  def jm_setScalableListener(this, p_scalableListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :scalableListener, p_scalableListener)
    end)
  end


  def jm_getScalableListener(this) do
    _ = this
    JR.get(this, :scalableListener)
  end


  def jm_getRatio(this) do
    _ = this
    JR.get(this, :ratio)
  end


  def jm_getDisplayRatio(this) do
    _ = this
    JR.get(this, :displayRatio)
  end


  def jm_setOffset(this, p_left, p_top) when is_integer(p_left) and is_integer(p_top) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :left, p_left)
    end)
  end


  def jm_getxOffset(this) do
    _ = this
    JR.get(this, :xOffset)
  end


  def jm_getyOffset(this) do
    _ = this
    JR.get(this, :yOffset)
  end
end


