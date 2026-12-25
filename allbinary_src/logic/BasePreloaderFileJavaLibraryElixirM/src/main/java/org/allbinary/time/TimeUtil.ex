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
# package org.allbinary.time

defmodule TimeUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)
def jstatic_calendar(), do: JR.static_get(__MODULE__, :calendar, fn -> nil end)
  def jstatic_set_calendar(value), do: JR.static_put(__MODULE__, :calendar, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(TimeUtil.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :calendar, fn -> jstatic_set_calendar(J.Calendar.jm_getInstance()) end)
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
    TimeUtil.jstatic_instance()
  end


  def jm_setCalendar(this, p_calendar, p_yearString, p_monthString, p_dayString, p_hourString) when (is_binary(p_yearString) or is_nil(p_yearString)) and (is_binary(p_monthString) or is_nil(p_monthString)) and (is_binary(p_dayString) or is_nil(p_dayString)) and (is_binary(p_hourString) or is_nil(p_hourString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_year = JR.call(p_yearString, :jm_intValue, [])
        l_month = JR.call(p_monthString, :jm_intValue, [])
        l_day = JR.call(p_dayString, :jm_intValue, [])
        l_hour = JR.call(p_hourString, :jm_intValue, [])
        JR.call(p_calendar, :jm_set, [l_year, l_month, l_day, l_hour, 0])
    end)
  end


  def jm_setCalendarWithTime(this, p_calendar, p_yearString, p_monthString, p_dayString, p_hourString, p_minuteString, p_secondString) when (is_binary(p_yearString) or is_nil(p_yearString)) and (is_binary(p_monthString) or is_nil(p_monthString)) and (is_binary(p_dayString) or is_nil(p_dayString)) and (is_binary(p_hourString) or is_nil(p_hourString)) and (is_binary(p_minuteString) or is_nil(p_minuteString)) and (is_binary(p_secondString) or is_nil(p_secondString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_year = JR.call(p_yearString, :jm_intValue, [])
        l_month = JR.call(p_monthString, :jm_intValue, [])
        l_day = JR.call(p_dayString, :jm_intValue, [])
        l_hour = JR.call(p_hourString, :jm_intValue, [])
        l_minute = JR.call(p_minuteString, :jm_intValue, [])
        l_second = JR.call(p_secondString, :jm_intValue, [])
        JR.call(p_calendar, :jm_set, [l_year, l_month, l_day, l_hour, l_minute, l_second])
    end)
  end


  def jm_setExpirationCalendar(this, p_calendar, p_yearsString, p_monthsString, p_daysString, p_hoursString, p_minutesString, p_secondsString) when (is_binary(p_yearsString) or is_nil(p_yearsString)) and (is_binary(p_monthsString) or is_nil(p_monthsString)) and (is_binary(p_daysString) or is_nil(p_daysString)) and (is_binary(p_hoursString) or is_nil(p_hoursString)) and (is_binary(p_minutesString) or is_nil(p_minutesString)) and (is_binary(p_secondsString) or is_nil(p_secondsString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_year = JR.int32(JR.call(p_calendar, :jm_get, [J.Calendar.jstatic_YEAR()]) + JR.call(p_yearsString, :jm_intValue, []))
        l_month = JR.int32(JR.call(p_calendar, :jm_get, [J.Calendar.jstatic_MONTH()]) + JR.call(p_monthsString, :jm_intValue, []))
        l_day = JR.int32(JR.call(p_calendar, :jm_get, [J.Calendar.jstatic_DAY_OF_MONTH()]) + JR.call(p_daysString, :jm_intValue, []))
        l_hour = JR.int32(JR.call(p_calendar, :jm_get, [J.Calendar.jstatic_HOUR()]) + JR.call(p_hoursString, :jm_intValue, []))
        l_minute = JR.int32(JR.call(p_calendar, :jm_get, [J.Calendar.jstatic_MINUTE()]) + JR.call(p_minutesString, :jm_intValue, []))
        l_second = JR.int32(JR.call(p_calendar, :jm_get, [J.Calendar.jstatic_SECOND()]) + JR.call(p_secondsString, :jm_intValue, []))
        JR.call(p_calendar, :jm_set, [l_year, l_month, l_day, l_hour, l_minute, l_second])
    end)
  end


  def jm_getTotalTime(this, p_yearString, p_monthString, p_dayString, p_hourString, p_minuteString, p_secondString) when (is_binary(p_yearString) or is_nil(p_yearString)) and (is_binary(p_monthString) or is_nil(p_monthString)) and (is_binary(p_dayString) or is_nil(p_dayString)) and (is_binary(p_hourString) or is_nil(p_hourString)) and (is_binary(p_minuteString) or is_nil(p_minuteString)) and (is_binary(p_secondString) or is_nil(p_secondString)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_time = JR.call(TimeUtil.jstatic_calendar(), :jm_getTimeInMillis, [])
        JR.call(this, :jm_setExpirationCalendar, [TimeUtil.jstatic_calendar(), p_yearString, p_monthString, p_dayString, p_hourString, p_minuteString, p_secondString])
        l_timeDelta = JR.call(TimeUtil.jstatic_calendar(), :jm_getTimeInMillis, [])
        throw({:jreturn, JR.int64(l_timeDelta - l_time)})
    end)
  end
end


