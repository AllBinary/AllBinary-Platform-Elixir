# Generated Code Do Not Modify
# package org.allbinary.configuration

defmodule ApplicationConfiguration do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_update), do: Feature
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :fullscreen, false)
    JR.put(this, :showTitleBar, false)
    JR.put(this, :progressBarView, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :fullscreen, true)
        JR.put(this, :showTitleBar, false)
        JR.put(this, :progressBarView, false)
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (ApplicationConfiguration.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            ApplicationConfiguration.jstatic_set_instance(ApplicationConfiguration.jnew())
        end
        throw({:jreturn, ApplicationConfiguration.jstatic_instance()})
    end)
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
        try do
            __MODULE__.jm_read(this)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :CONSTRUCTOR), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_read(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setFullscreen, [true])
        JR.call(this, :jm_setProgressBarView, [false])
        JR.call(this, :jm_setShowTitleBar, [false])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Read Configuration: " <> JR.str(JR.call(this, :jm_toString, [])), this, "read"])
    end)
  end


  def jm_write(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_update(this, p_gameFeature) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_gameFeature == JR.get(MainFeatureFactory.jm_getInstance(), :FULL_SCREEN)) do
            l_features = Features.jm_getInstance()
            if JR.call(l_features, :jm_isFeature, [p_gameFeature]) do
                if !JR.call(this, :jm_isFullscreen, []) do
                    JR.call(this, :jm_setFullscreen, [true])
                    JR.call(this, :jm_write, [])
                end
            else
                if JR.call(this, :jm_isFullscreen, []) do
                    JR.call(this, :jm_setFullscreen, [false])
                    JR.call(this, :jm_write, [])
                end
            end
        end
    end)
  end


  def jm_setFullscreen(this, p_fullscreen) when is_boolean(p_fullscreen) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :fullscreen, p_fullscreen)
    end)
  end


  def jm_isFullscreen(this) do
    _ = this
    JR.get(this, :fullscreen)
  end


  def jm_setShowTitleBar(this, p_showTitleBar) when is_boolean(p_showTitleBar) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :showTitleBar, p_showTitleBar)
    end)
  end


  def jm_isShowTitleBar(this) do
    _ = this
    JR.get(this, :showTitleBar)
  end


  def jm_setProgressBarView(this, p_progressBarView) when is_boolean(p_progressBarView) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :progressBarView, p_progressBarView)
    end)
  end


  def jm_isProgressBarView(this) do
    _ = this
    JR.get(this, :progressBarView)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["isFullscreen: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isFullscreen, [])])
        JR.call(l_stringBuffer, :jm_append, [" isProgressBarView: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isProgressBarView, [])])
        JR.call(l_stringBuffer, :jm_append, [" isShowTitleBar: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isShowTitleBar, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


