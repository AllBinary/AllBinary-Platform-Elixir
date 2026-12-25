# Generated Code Do Not Modify
# package org.allbinary.android

defmodule ViewSwapper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_VIEW_ARRAY(), do: JR.static_get(__MODULE__, :NULL_VIEW_ARRAY, fn -> nil end)
  def jstatic_set_NULL_VIEW_ARRAY(value), do: JR.static_put(__MODULE__, :NULL_VIEW_ARRAY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_VIEW_ARRAY, fn -> jstatic_set_NULL_VIEW_ARRAY(JR.anew(0, nil)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :rootViewId, 0)
    JR.put(this, :activity, nil)
    JR.put(this, :currentMainViewId, 0)
    JR.put(this, :mainViewArray, nil)
    JR.put(this, :topViewArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.put(this, :currentMainViewId, -1)
        JR.rput(this, :mainViewArray, ViewSwapper.jstatic_NULL_VIEW_ARRAY())
        JR.rput(this, :topViewArray, ViewSwapper.jstatic_NULL_VIEW_ARRAY())
    nil
  end


  def jnew(p_activity, p_rootViewId) when is_integer(p_rootViewId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_activity, p_rootViewId)
    this
  end

  def jinit(this, p_activity, p_rootViewId) when is_integer(p_rootViewId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :activity, p_activity)
        JR.put(this, :rootViewId, p_rootViewId)
    end)
  end


  def jm_setMainViews(this, p_viewArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :mainViewArray, p_viewArray)
    end)
  end


  def jm_setTopViewArray(this, p_topViewArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :topViewArray, p_topViewArray)
    end)
  end


  def jm_setMainView(this, p_id) when is_integer(p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_viewGroup = JR.call(JR.get(this, :activity), :jm_findViewById, [JR.get(this, :rootViewId)])
        if (p_id != JR.get(this, :currentMainViewId)) do
            (jloop_n66400 = fn jloop_n66400, l_index ->
              if (l_index < JR.alength(JR.get(this, :topViewArray))) do
                JR.call(l_viewGroup, :jm_removeView, [JR.aget(JR.get(this, :topViewArray), l_index)])
                jloop_n66400.(jloop_n66400, JR.int32(l_index + 1))
              end
            end
            jloop_n66400.(jloop_n66400, 0))
            (jloop_n66531 = fn jloop_n66531, l_index ->
              if (l_index < JR.alength(JR.get(this, :mainViewArray))) do
                if (p_id != JR.call(JR.aget(JR.get(this, :mainViewArray), l_index), :jm_getId, [])) do
                    JR.call(l_viewGroup, :jm_removeView, [JR.aget(JR.get(this, :mainViewArray), l_index)])
                end
                jloop_n66531.(jloop_n66531, JR.int32(l_index + 1))
              end
            end
            jloop_n66531.(jloop_n66531, 0))
            (jloop_n66717 = fn jloop_n66717, l_index ->
              if (l_index < JR.alength(JR.get(this, :mainViewArray))) do
                if (p_id == JR.call(JR.aget(JR.get(this, :mainViewArray), l_index), :jm_getId, [])) do
                    JR.call(l_viewGroup, :jm_addView, [JR.aget(JR.get(this, :mainViewArray), l_index)])
                    JR.put(this, :currentMainViewId, p_id)
                end
                jloop_n66717.(jloop_n66717, JR.int32(l_index + 1))
              end
            end
            jloop_n66717.(jloop_n66717, 0))
            (jloop_n66931 = fn jloop_n66931, l_index ->
              if (l_index < JR.alength(JR.get(this, :topViewArray))) do
                JR.call(l_viewGroup, :jm_addView, [JR.aget(JR.get(this, :topViewArray), l_index)])
                jloop_n66931.(jloop_n66931, JR.int32(l_index + 1))
              end
            end
            jloop_n66931.(jloop_n66931, 0))
        end
    end)
  end
end


