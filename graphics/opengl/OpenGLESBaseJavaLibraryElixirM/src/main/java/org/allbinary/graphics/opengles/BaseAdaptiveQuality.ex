# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

defmodule BaseAdaptiveQuality do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_scaledSize, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :QUALITY, nil)
    JR.put(this, :CACHED, nil)
    JR.put(this, :START_METHOD, nil)
    JR.put(this, :MEASURED, nil)
    JR.put(this, :SCENE, nil)
    JR.put(this, :DEMO, nil)
    JR.put(this, :AVERAGE_MS, nil)
    JR.put(this, :TARGET_MS, nil)
    JR.put(this, :LATE_PERCENT, nil)
    JR.put(this, :STABLE, nil)
    JR.put(this, :NEXT_LAUNCH, nil)
    JR.put(this, :MEASURE_METHOD, nil)
    JR.put(this, :sampler, nil)
    JR.put(this, :source, nil)
    JR.put(this, :tag, nil)
    JR.put(this, :saved, 0)
    JR.put(this, :qualityLevel, 0)
    JR.put(this, :reportedStable, false)
    JR.put(this, :lastScene, 0)
    JR.put(this, :pendingLegacy, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :QUALITY, " quality=")
        JR.rput(this, :CACHED, " cached=")
        JR.rput(this, :START_METHOD, "start")
        JR.rput(this, :MEASURED, " measured=")
        JR.rput(this, :SCENE, " scene=")
        JR.rput(this, :DEMO, "demo")
        JR.rput(this, :AVERAGE_MS, " averageMs=")
        JR.rput(this, :TARGET_MS, " targetMs=")
        JR.rput(this, :LATE_PERCENT, " latePercent=")
        JR.rput(this, :STABLE, " stable=")
        JR.rput(this, :NEXT_LAUNCH, " nextLaunch=")
        JR.rput(this, :MEASURE_METHOD, "measure")
        JR.rput(this, :sampler, FrameQuality.jnew())
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_source, p_tag) when (is_binary(p_tag) or is_nil(p_tag)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_source, p_tag)
    this
  end

  def jinit(this, p_source, p_tag) when (is_binary(p_tag) or is_nil(p_tag)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :source, p_source)
        JR.rput(this, :tag, p_tag)
    end)
  end


  def jm_restore(this, p_saved) when is_integer(p_saved) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :saved, p_saved)
        JR.put(this, :qualityLevel, (if ((p_saved >= FrameQuality.jstatic_LEGACY()) && (p_saved <= FrameQuality.jstatic_ULTRA())), do: p_saved, else: FrameQuality.jstatic_ULTRA()))
    end)
  end


  def jm_save(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_qualityLevel(this) do
    _ = this
    JR.get(this, :qualityLevel)
  end


  def jm_legacy(this) do
    _ = this
    (JR.get(this, :qualityLevel) == FrameQuality.jstatic_LEGACY())
  end


  def jm_start(this, p_maximum) when is_integer(p_maximum) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :qualityLevel, min(p_maximum, JR.get(this, :qualityLevel)))
        JR.call(JR.get(this, :sampler), :jm_reset, [])
        JR.put(this, :lastScene, FrameQuality.jstatic_NONE())
        JR.put(this, :reportedStable, false)
        JR.call(LogUtil.jm_getInstance(), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :tag)]), :jm_append, [JR.get(this, :QUALITY)]), :jm_append, [FrameQuality.jm_name(JR.get(this, :qualityLevel))]), :jm_append, [JR.get(this, :CACHED)]), :jm_appendboolean, [(JR.get(this, :saved) == JR.get(this, :qualityLevel))]), :jm_toString, []), this, JR.get(this, :START_METHOD)])
    end)
  end


  def jm_samplingDemo(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :source), :jm_scene, []) == FrameQuality.jstatic_DEMO()) do
            throw({:jreturn, true})
        end
        if (JR.get(this, :lastScene) != FrameQuality.jstatic_NONE()) do
            JR.put(this, :lastScene, FrameQuality.jstatic_NONE())
            JR.call(JR.get(this, :sampler), :jm_reset, [])
            JR.put(this, :reportedStable, false)
        end
        throw({:jreturn, false})
    end)
  end


  def jm_measure(this, p_now, p_drewScene, p_canRestartDemo) when is_integer(p_now) and is_boolean(p_drewScene) and is_boolean(p_canRestartDemo) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (__MODULE__.jm_legacy(this) || JR.get(this, :pendingLegacy)) do
            throw({:jreturn, false})
        end
        l_scene = (if p_drewScene, do: JR.call(JR.get(this, :source), :jm_scene, []), else: FrameQuality.jstatic_NONE())
        if (l_scene != JR.get(this, :lastScene)) do
            JR.put(this, :lastScene, l_scene)
            JR.put(this, :reportedStable, false)
            JR.call(JR.get(this, :sampler), :jm_reset, [])
        end
        if (l_scene != FrameQuality.jstatic_DEMO()) do
            throw({:jreturn, false})
        end
        l_target = JR.call(JR.get(this, :source), :jm_targetMs, [])
        l_result = JR.call(JR.get(this, :sampler), :jm_sample, [p_now, l_scene, l_target, JR.get(this, :qualityLevel)])
        if (l_result < 0) do
            throw({:jreturn, false})
        end
        l_stable = (l_result == JR.get(this, :qualityLevel))
        if (l_stable && JR.get(this, :reportedStable)) do
            throw({:jreturn, false})
        end
        JR.put(this, :reportedStable, l_stable)
        JR.put(this, :pendingLegacy, ((l_result == FrameQuality.jstatic_LEGACY()) && !p_canRestartDemo))
        JR.call(LogUtil.jm_getInstance(), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(this, :tag)]), :jm_append, [JR.get(this, :MEASURED)]), :jm_append, [FrameQuality.jm_name(JR.get(this, :qualityLevel))]), :jm_append, [JR.get(this, :SCENE)]), :jm_append, [JR.get(this, :DEMO)]), :jm_append, [JR.get(this, :AVERAGE_MS)]), :jm_appendint, [JR.int32(JR.call(JR.get(this, :sampler), :jm_averageMs, []))]), :jm_append, [JR.get(this, :TARGET_MS)]), :jm_appendint, [l_target]), :jm_append, [JR.get(this, :LATE_PERCENT)]), :jm_appendint, [JR.int32(JR.call(JR.get(this, :sampler), :jm_latePercent, []))]), :jm_append, [JR.get(this, :QUALITY)]), :jm_append, [FrameQuality.jm_name(l_result)]), :jm_append, [JR.get(this, :STABLE)]), :jm_appendboolean, [l_stable]), :jm_append, [JR.get(this, :NEXT_LAUNCH)]), :jm_appendboolean, [JR.get(this, :pendingLegacy)]), :jm_toString, []), this, JR.get(this, :MEASURE_METHOD)])
        if (l_result != JR.get(this, :saved)) do
            JR.call(this, :jm_save, [l_result])
            JR.put(this, :saved, l_result)
        end
        if (l_stable || JR.get(this, :pendingLegacy)) do
            throw({:jreturn, false})
        end
        JR.put(this, :qualityLevel, l_result)
        throw({:jreturn, true})
    end)
  end


  def jm_scaledSize(p_size, p_level) when is_integer(p_size) and is_integer(p_level) do
    JR.method(fn ->
      _ = nil
        if ((p_level == FrameQuality.jstatic_LOW()) || (p_level == FrameQuality.jstatic_MEDIUM())) do
            throw({:jreturn, max(1, div(JR.int32(p_size * ((if (p_level == FrameQuality.jstatic_MEDIUM()), do: 3, else: 2))), 4))})
        end
        throw({:jreturn, p_size})
    end)
  end
end


