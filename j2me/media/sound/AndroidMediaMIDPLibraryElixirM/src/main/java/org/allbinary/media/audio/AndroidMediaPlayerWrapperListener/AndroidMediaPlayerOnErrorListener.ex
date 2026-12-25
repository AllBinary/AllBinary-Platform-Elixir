# Generated Code Do Not Modify
# package org.allbinary.media.audio.AndroidMediaPlayerWrapperListener

defmodule AndroidMediaPlayerOnErrorListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MediaPlayerOnErrorListener
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :ON_ERROR, nil)
    JR.put(this, :androidMediaPlayerWrapperListener, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :ON_ERROR, "onError()")
        
    nil
  end


  def jnew(p_jouter, p_androidMediaPlayerWrapperListener) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_androidMediaPlayerWrapperListener)
    this
  end

  def jinit(this, p_jouter, p_androidMediaPlayerWrapperListener) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        MediaPlayerOnErrorListener.jinit(this, p_jouter)
        AndroidMediaPlayerOnErrorListener.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
        JR.rput(this, :androidMediaPlayerWrapperListener, p_androidMediaPlayerWrapperListener)
    end)
  end


  def jm_onError(this, p_mp, p_what, p_extra) when is_integer(p_what) and is_integer(p_extra) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_logUtil = LogUtil.jm_getInstance()
        JR.call(l_logUtil, :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START_LABEL)]), :jm_append, ["What: "]), :jm_appendint, [p_what]), :jm_append, [" Extra: "]), :jm_appendint, [p_extra]), :jm_toString, []), this, JR.get(this, :ON_ERROR)])
        JR.call(JR.get(JR.get(this, :androidMediaPlayerWrapperListener), :androidMediaPlayerWrapper), :jm_update, [PlayerListener.jstatic_ERROR()])
        throw({:jreturn, true})
    end)
  end

  def jm_onError(this, a1, a2, a3), do: JR.scall(MediaPlayerOnErrorListener, :jm_onError, [this, a1, a2, a3])
end


