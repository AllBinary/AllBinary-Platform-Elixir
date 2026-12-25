# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

# Sample only consecutive frames from the same driving scene. Times are monotonic milliseconds. 
defmodule FrameQuality do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_name, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_LEGACY(), do: 0
  def jstatic_set_LEGACY(value), do: JR.static_put(__MODULE__, :LEGACY, value)
def jstatic_LOW(), do: 1
  def jstatic_set_LOW(value), do: JR.static_put(__MODULE__, :LOW, value)
def jstatic_MEDIUM(), do: 2
  def jstatic_set_MEDIUM(value), do: JR.static_put(__MODULE__, :MEDIUM, value)
def jstatic_HIGH(), do: 3
  def jstatic_set_HIGH(value), do: JR.static_put(__MODULE__, :HIGH, value)
def jstatic_ULTRA(), do: 4
  def jstatic_set_ULTRA(value), do: JR.static_put(__MODULE__, :ULTRA, value)
def jstatic_NONE(), do: 0
  def jstatic_set_NONE(value), do: JR.static_put(__MODULE__, :NONE, value)
def jstatic_DEMO(), do: 1
  def jstatic_set_DEMO(value), do: JR.static_put(__MODULE__, :DEMO, value)
def jstatic_GAME_START(), do: 2
  def jstatic_set_GAME_START(value), do: JR.static_put(__MODULE__, :GAME_START, value)
def jstatic_NAMES(), do: JR.static_get(__MODULE__, :NAMES, fn -> nil end)
  def jstatic_set_NAMES(value), do: JR.static_put(__MODULE__, :NAMES, value)
def jstatic_WINDOW_MS(), do: 3000
  def jstatic_set_WINDOW_MS(value), do: JR.static_put(__MODULE__, :WINDOW_MS, value)
def jstatic_CLOCK_TOLERANCE_MS(), do: 1
  def jstatic_set_CLOCK_TOLERANCE_MS(value), do: JR.static_put(__MODULE__, :CLOCK_TOLERANCE_MS, value)
def jstatic_LATE_LIMIT_PERCENT(), do: 20
  def jstatic_set_LATE_LIMIT_PERCENT(value), do: JR.static_put(__MODULE__, :LATE_LIMIT_PERCENT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NAMES, fn -> jstatic_set_NAMES(JR.afrom(["Legacy", "Low", "Medium", "High", "Ultra"])) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :scene, 0)
    JR.put(this, :previous, 0)
    JR.put(this, :readyAt, 0)
    JR.put(this, :elapsed, 0)
    JR.put(this, :count, 0)
    JR.put(this, :late, 0)
    JR.put(this, :slowWindows, 0)
    JR.put(this, :averageMs, 0)
    JR.put(this, :latePercent, 0)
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


  def jm_averageMs(this) do
    _ = this
    JR.get(this, :averageMs)
  end


  def jm_latePercent(this) do
    _ = this
    JR.get(this, :latePercent)
  end


  def jm_name(p_level) when is_integer(p_level) do
    JR.class_init(__MODULE__)
    JR.aget(FrameQuality.jstatic_NAMES(), p_level)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :scene, FrameQuality.jstatic_NONE())
        JR.put(this, :slowWindows, 0)
    end)
  end


  def jm_sample(this, p_now, p_currentScene, p_targetMs, p_level) when is_integer(p_now) and is_integer(p_currentScene) and is_integer(p_targetMs) and is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_delta = JR.int64(p_now - JR.get(this, :previous))
        JR.put(this, :previous, p_now)
        if ((((p_currentScene != FrameQuality.jstatic_DEMO()) || (p_currentScene != JR.get(this, :scene))) || (l_delta <= 0)) || (l_delta > 500)) do
            JR.put(this, :scene, p_currentScene)
            JR.put(this, :readyAt, JR.int64(p_now + FrameQuality.jstatic_WINDOW_MS()))
            JR.put(this, :elapsed, 0)
            JR.put(this, :count, 0)
            JR.put(this, :late, 0)
            JR.put(this, :slowWindows, 0)
            throw({:jreturn, -1})
        end
        if (p_now < JR.get(this, :readyAt)) do
            throw({:jreturn, -1})
        end
        JR.put(this, :elapsed, JR.int64(JR.get(this, :elapsed) + l_delta))
        JR.postinc(this, :count, 1, :int32)
        if (l_delta > JR.int32(p_targetMs + FrameQuality.jstatic_CLOCK_TOLERANCE_MS())) do
            JR.postinc(this, :late, 1, :int32)
        end
        if (JR.get(this, :elapsed) < FrameQuality.jstatic_WINDOW_MS()) do
            throw({:jreturn, -1})
        end
        JR.put(this, :averageMs, JR.int32((JR.ldiv((JR.int64(JR.get(this, :elapsed) + div(JR.get(this, :count), 2))), JR.get(this, :count)))))
        JR.put(this, :latePercent, JR.idiv(JR.int32(JR.get(this, :late) * 100), JR.get(this, :count)))
        l_slow = ((JR.get(this, :latePercent) >= FrameQuality.jstatic_LATE_LIMIT_PERCENT()) || (((JR.get(this, :latePercent) >= 10) && (JR.get(this, :averageMs) > JR.int32(p_targetMs + FrameQuality.jstatic_CLOCK_TOLERANCE_MS())))))
        JR.put(this, :elapsed, 0)
        JR.put(this, :count, 0)
        JR.put(this, :late, 0)
        if !l_slow do
            JR.put(this, :slowWindows, 0)
            throw({:jreturn, p_level})
        end
        JR.postinc(this, :slowWindows, 1, :int32)
        if ((JR.get(this, :slowWindows) < 2) && (JR.get(this, :averageMs) < div(JR.int32(p_targetMs * 3), 2))) do
            throw({:jreturn, -1})
        end
        JR.put(this, :slowWindows, 0)
        JR.put(this, :readyAt, JR.int64(p_now + 750))
        throw({:jreturn, max(FrameQuality.jstatic_LEGACY(), JR.int32(p_level - 1))})
    end)
  end
end


