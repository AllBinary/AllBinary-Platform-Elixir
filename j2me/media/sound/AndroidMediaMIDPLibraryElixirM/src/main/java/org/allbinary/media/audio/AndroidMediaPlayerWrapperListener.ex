# Generated Code Do Not Modify
# package org.allbinary.media.audio

defmodule AndroidMediaPlayerWrapperListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :androidMediaPlayerWrapper, nil)
    JR.put(this, :mOnBufferingUpdateListener, nil)
    JR.put(this, :mOnPreparedListener, nil)
    JR.put(this, :mOnErrorListener, nil)
    JR.put(this, :mOnCompletionListener, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :androidMediaPlayerWrapper, AndroidMediaPlayerWrapper.jstatic_NULL_ANDROID_MEDIA_PLAYER_WRAPPER())
        JR.rput(this, :mOnBufferingUpdateListener, AndroidMediaPlayerOnBufferingUpdateListener.jnew(this, this))
        JR.rput(this, :mOnPreparedListener, AndroidMediaPlayerOnPreparedListener.jnew(this, this))
        JR.rput(this, :mOnErrorListener, AndroidMediaPlayerOnErrorListener.jnew(this, this))
        JR.rput(this, :mOnCompletionListener, AndroidMediaPlayerOnCompletionListener.jnew(this, this))
    nil
  end


  def jnew(p_androidMediaPlayerWrapper) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_androidMediaPlayerWrapper)
    this
  end

  def jinit(this, p_androidMediaPlayerWrapper) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            JR.rput(this, :androidMediaPlayerWrapper, p_androidMediaPlayerWrapper)
            l_mediaPlayer = JR.call(p_androidMediaPlayerWrapper, :jm_getMediaPlayer, [])
            JR.call(l_mediaPlayer, :jm_setOnCompletionListener, [JR.get(this, :mOnCompletionListener)])
            JR.call(l_mediaPlayer, :jm_setOnBufferingUpdateListener, [JR.get(this, :mOnBufferingUpdateListener)])
            JR.call(l_mediaPlayer, :jm_setOnPreparedListener, [JR.get(this, :mOnPreparedListener)])
            JR.call(l_mediaPlayer, :jm_setOnErrorListener, [JR.get(this, :mOnErrorListener)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


