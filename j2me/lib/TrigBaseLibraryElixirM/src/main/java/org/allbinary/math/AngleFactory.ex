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
# package org.allbinary.math

defmodule AngleFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AngleFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :TOTAL_ANGLE, 0)
    JR.put(this, :QUARTER_TOTAL_ANGLE, 0)
    JR.put(this, :angleArray, nil)
    JR.put(this, :NEGATIVE_ONE, 0)
    JR.put(this, :NOT_ANGLE, nil)
    JR.put(this, :DOWN, nil)
    JR.put(this, :UP, nil)
    JR.put(this, :LEFT, nil)
    JR.put(this, :RIGHT, nil)
    JR.put(this, :frameUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :TOTAL_ANGLE, 360)
        JR.put(this, :QUARTER_TOTAL_ANGLE, 90)
        JR.rput(this, :angleArray, JR.anew(JR.int32(JR.get(this, :TOTAL_ANGLE)), nil))
        JR.put(this, :NEGATIVE_ONE, JR.int16(-1))
        JR.rput(this, :NOT_ANGLE, NamedAngle.jnew(JR.get(this, :NEGATIVE_ONE), JR.get(CommonStrings.jm_getInstance(), :EMPTY)))
        
        
        
        
        JR.rput(this, :frameUtil, FrameUtil.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    AngleFactory.jstatic_instance()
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
        l_commonPhoneStrings = CommonPhoneStrings.jm_getInstance()
        l_total = JR.int16(JR.alength(JR.get(this, :angleArray)))
        JR.rput(this, :UP, NamedAngle.jnew(JR.int16(0), JR.get(l_commonPhoneStrings, :UP)))
        JR.aset(JR.get(this, :angleArray), 0, JR.get(this, :UP))
        (jloop_n68607 = fn jloop_n68607, l_index ->
          if (l_index < 90) do
            JR.aset(JR.get(this, :angleArray), l_index, Angle.jnew(JR.int16(l_index)))
            jloop_n68607.(jloop_n68607, JR.int32(l_index + 1))
          end
        end
        jloop_n68607.(jloop_n68607, 1))
        JR.rput(this, :RIGHT, NamedAngle.jnew(JR.int16(90), JR.get(l_commonPhoneStrings, :RIGHT)))
        JR.aset(JR.get(this, :angleArray), 90, JR.get(this, :RIGHT))
        (jloop_n68842 = fn jloop_n68842, l_index ->
          if (l_index < 180) do
            JR.aset(JR.get(this, :angleArray), l_index, Angle.jnew(JR.int16(l_index)))
            jloop_n68842.(jloop_n68842, JR.int32(l_index + 1))
          end
        end
        jloop_n68842.(jloop_n68842, 91))
        JR.rput(this, :DOWN, NamedAngle.jnew(JR.int16(180), JR.get(l_commonPhoneStrings, :DOWN)))
        JR.aset(JR.get(this, :angleArray), 180, JR.get(this, :DOWN))
        (jloop_n69077 = fn jloop_n69077, l_index ->
          if (l_index < 270) do
            JR.aset(JR.get(this, :angleArray), l_index, Angle.jnew(JR.int16(l_index)))
            jloop_n69077.(jloop_n69077, JR.int32(l_index + 1))
          end
        end
        jloop_n69077.(jloop_n69077, 181))
        JR.rput(this, :LEFT, NamedAngle.jnew(JR.int16(270), JR.get(l_commonPhoneStrings, :LEFT)))
        JR.aset(JR.get(this, :angleArray), 270, JR.get(this, :LEFT))
        (jloop_n69312 = fn jloop_n69312, l_index ->
          if (l_index < JR.int32(l_total)) do
            JR.aset(JR.get(this, :angleArray), l_index, Angle.jnew(JR.int16(l_index)))
            jloop_n69312.(jloop_n69312, JR.int32(l_index + 1))
          end
        end
        jloop_n69312.(jloop_n69312, 271))
    end)
  end


  def jm_getAt(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_adjustedIndex = JR.call(JR.get(this, :frameUtil), :jm_adjustAngleToFrameAngle, [p_index])
        throw({:jreturn, JR.aget(JR.get(this, :angleArray), l_adjustedIndex)})
    end)
  end


  def jm_getClosestDirection(this, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((((p_angle >= 315) && (p_angle < 360))) || (((p_angle >= 0) && (p_angle < 45)))) do
            throw({:jreturn, JR.get(this, :UP)})
        else
            if ((p_angle >= 45) && (p_angle < 135)) do
            throw({:jreturn, JR.get(this, :RIGHT)})
        else
            if ((p_angle >= 135) && (p_angle < 225)) do
            throw({:jreturn, JR.get(this, :DOWN)})
        else
            if ((p_angle >= 225) && (p_angle < 315)) do
            throw({:jreturn, JR.get(this, :LEFT)})
        end
        end
        end
        end
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getGeneralDirection(this) do
    _ = this
    JR.get(this, :NOT_ANGLE)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_stringMaker = StringMaker.jnew()
        l_angleFactory = AngleFactory.jm_getInstance()
        (jloop_n70228 = fn jloop_n70228, l_index ->
          if (l_index < 360) do
            JR.call(JR.call(JR.call(JR.call(l_stringMaker, :jm_appendint, [l_index]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :FORWARD_SLASH)]), :jm_appendshort, [JR.call(JR.call(l_angleFactory, :jm_getClosestDirection, [l_index]), :jm_getValue, [])]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :NEW_LINE)])
            jloop_n70228.(jloop_n70228, JR.int32(l_index + 1))
          end
        end
        jloop_n70228.(jloop_n70228, 0))
        JR.call(LogUtil.jm_getInstance(), :jm_putF, [JR.call(l_stringMaker, :jm_toString, []), "main", "main"])
    end)
  end
end


