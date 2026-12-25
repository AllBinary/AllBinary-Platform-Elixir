# Generated Code Do Not Modify
# package org.allbinary.time

defmodule TimeTypeTest do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_millisForHourLocal, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jm_millisForHourLocal(p_hour) when is_integer(p_hour) do
    JR.method(fn ->
      _ = nil
        l_cal = J.Calendar.jm_getInstance()
        JR.call(l_cal, :jm_set, [J.Calendar.jstatic_HOUR_OF_DAY(), p_hour])
        JR.call(l_cal, :jm_set, [J.Calendar.jstatic_MINUTE(), 0])
        JR.call(l_cal, :jm_set, [J.Calendar.jstatic_SECOND(), 0])
        JR.call(l_cal, :jm_set, [J.Calendar.jstatic_MILLISECOND(), 0])
        throw({:jreturn, JR.call(l_cal, :jm_getTimeInMillis, [])})
    end)
  end


  def jm_isNight_returnsTrue_for_hours_less_than_6(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.afrom([0, 1, 2, 3, 4, 5]), fn jitem -> JR.lset(f, :h, jitem) end, fn ->
            l_util = TestableTimeTypeUtil.jnew(JR.lget(f, :h))
            Assertions.jm_assertTrue(JR.call(l_util, :jm_isNight, []), "Expected night for hour=" <> JR.str(JR.lget(f, :h)))
        end)
    end)
  end


  def jm_isNight_returnsTrue_for_hours_greater_than_18(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.afrom([19, 20, 21, 22, 23]), fn jitem -> JR.lset(f, :h, jitem) end, fn ->
            l_util = TestableTimeTypeUtil.jnew(JR.lget(f, :h))
            Assertions.jm_assertTrue(JR.call(l_util, :jm_isNight, []), "Expected night for hour=" <> JR.str(JR.lget(f, :h)))
        end)
    end)
  end


  def jm_isNight_returnsFalse_for_boundary_hours_6_and_18(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.afrom([6, 18]), fn jitem -> JR.lset(f, :h, jitem) end, fn ->
            l_util = TestableTimeTypeUtil.jnew(JR.lget(f, :h))
            Assertions.jm_assertFalse(JR.call(l_util, :jm_isNight, []), "Expected day for boundary hour=" <> JR.str(JR.lget(f, :h)))
        end)
    end)
  end


  def jm_getNightOrDay_returns_expected_label(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_nightUtil = TestableTimeTypeUtil.jnew(0)
        Assertions.jm_assertEquals(JR.get(l_nightUtil, :NIGHT), JR.call(l_nightUtil, :jm_getNightOrDay, []))
        l_dayUtil = TestableTimeTypeUtil.jnew(12)
        Assertions.jm_assertEquals(JR.get(l_dayUtil, :DAY), JR.call(l_dayUtil, :jm_getNightOrDay, []))
    end)
  end


  def jm_getHourOfDay_long_converts_epoch_to_local_hour(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_util = TimeTypeUtil.jnew()
        JR.jforeach(JR.afrom([0, 6, 12, 18, 23]), fn jitem -> JR.lset(f, :h, jitem) end, fn ->
            l_millis = TimeTypeTest.jm_millisForHourLocal(JR.lget(f, :h))
            Assertions.jm_assertEquals(JR.lget(f, :h), JR.call(l_util, :jm_getHourOfDay, [l_millis]), "Hour mismatch for h=" <> JR.str(JR.lget(f, :h)))
        end)
    end)
  end


  def jm_isNight_long_expected_ranges(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_util = TimeTypeUtil.jnew()
        JR.jforeach(JR.afrom([0, 1, 2, 3, 4, 5, 19, 20, 21, 22, 23]), fn jitem -> JR.lset(f, :h, jitem) end, fn ->
            JR.lset(f, :millis, TimeTypeTest.jm_millisForHourLocal(JR.lget(f, :h)))
            Assertions.jm_assertTrue(JR.call(l_util, :jm_isNight, [JR.lget(f, :millis)]), "Expected night for hour=" <> JR.str(JR.lget(f, :h)))
        end)
        JR.jforeach(JR.afrom([6, 7, 12, 18]), fn jitem -> JR.lset(f, :h, jitem) end, fn ->
            JR.lset(f, :millis, TimeTypeTest.jm_millisForHourLocal(JR.lget(f, :h)))
            Assertions.jm_assertFalse(JR.call(l_util, :jm_isNight, [JR.lget(f, :millis)]), "Expected day for hour=" <> JR.str(JR.lget(f, :h)))
        end)
    end)
  end


  def jm_getNightOrDay_long_consistency(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_util = TimeTypeUtil.jnew()
        l_nightMillis = TimeTypeTest.jm_millisForHourLocal(0)
        l_dayMillis = TimeTypeTest.jm_millisForHourLocal(12)
        Assertions.jm_assertEquals(JR.get(l_util, :NIGHT), JR.call(l_util, :jm_getNightOrDay, [l_nightMillis]))
        Assertions.jm_assertEquals(JR.get(l_util, :DAY), JR.call(l_util, :jm_getNightOrDay, [l_dayMillis]))
    end)
  end


  def jm_boundaries_day_for_long_based_api(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_util = TimeTypeUtil.jnew()
        JR.jforeach(JR.afrom([6, 18]), fn jitem -> JR.lset(f, :h, jitem) end, fn ->
            l_millis = TimeTypeTest.jm_millisForHourLocal(JR.lget(f, :h))
            Assertions.jm_assertFalse(JR.call(l_util, :jm_isNight, [l_millis]))
            Assertions.jm_assertEquals(JR.get(l_util, :DAY), JR.call(l_util, :jm_getNightOrDay, [l_millis]))
        end)
    end)
  end


  def jm_constants_accessible_and_stable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_util = TimeTypeUtil.jnew()
        Assertions.jm_assertEquals("Night", JR.get(l_util, :NIGHT))
        Assertions.jm_assertEquals("Day", JR.get(l_util, :DAY))
    end)
  end


  def jm_getInstance_returns_same_singleton(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_a = TimeTypeUtil.jm_getInstance()
        l_b = TimeTypeUtil.jm_getInstance()
        Assertions.jm_assertSame(l_a, l_b)
    end)
  end
end


