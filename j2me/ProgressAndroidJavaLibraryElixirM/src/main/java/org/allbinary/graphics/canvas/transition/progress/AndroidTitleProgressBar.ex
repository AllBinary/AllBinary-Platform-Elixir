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
# package org.allbinary.graphics.canvas.transition.progress

defmodule AndroidTitleProgressBar do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ProgressCanvas
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_init), do: ProgressActivityInterface
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :showTitleProgressBarRunnable, nil)
    JR.put(this, :dismissTitleProgressBarRunnable, nil)
    JR.put(this, :progressDialogPortionSetProgressRunnable, nil)
    JR.put(this, :progressDialogSetProgressRunnable, nil)
    JR.put(this, :progressActivity, nil)
    JR.put(this, :portion, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :showTitleProgressBarRunnable, ShowTitleProgressBarRunnable.jnew(this, this))
        JR.rput(this, :dismissTitleProgressBarRunnable, DismissTitleProgressBarRunnable.jnew(this, this))
        JR.rput(this, :progressDialogPortionSetProgressRunnable, TitleProgressBarPortionSetProgressRunnable.jnew(this, this))
        JR.rput(this, :progressDialogSetProgressRunnable, TitleProgressBarSetProgressRunnable.jnew(this, this))
        JR.rput(this, :progressActivity, NullProgressActivity.jstatic_NULL_PROGRESS_ACTIVITY())
        JR.put(this, :portion, 0)
    nil
  end


  def jnew(p_title, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_title, p_backgroundBasicColor, p_foregroundBasicColor)
    this
  end

  def jinit(this, p_title, p_backgroundBasicColor, p_foregroundBasicColor) when (is_binary(p_title) or is_nil(p_title)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        ProgressCanvas.jinit(this, p_title, p_backgroundBasicColor, p_foregroundBasicColor)
        AndroidTitleProgressBar.jinitfields(this)
    end)
  end


  def jm_init(this, p_activity) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :progressActivity, p_activity)
    end)
  end


  def jm_isInitialized(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :progressActivity) != NullProgressActivity.jstatic_NULL_PROGRESS_ACTIVITY()) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_start(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :START_METHOD_NAME)])
            JR.scall(ProgressCanvas, :jm_start, [this])
            JR.call(JR.get(this, :progressActivity), :jm_runOnUiThread, [JR.get(this, :showTitleProgressBarRunnable)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :START_METHOD_NAME), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_end(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :END_METHOD_NAME)])
            JR.call(JR.get(this, :progressActivity), :jm_runOnUiThread, [JR.get(this, :dismissTitleProgressBarRunnable)])
            JR.scall(ProgressCanvas, :jm_end, [this])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :END_METHOD_NAME), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_addPortion(this, p_value, p_text, p_index) when is_integer(p_value) and (is_binary(p_text) or is_nil(p_text)) and is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.scall(ProgressCanvas, :jm_addPortion, [this, p_value, p_text, p_index])
            JR.put(this, :portion, p_value)
            JR.call(JR.get(this, :progressActivity), :jm_runOnUiThread, [JR.get(this, :progressDialogPortionSetProgressRunnable)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(this, :ADD_PORTION), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_addPortion(this, a1, a2, a3), do: JR.scall(ProgressCanvas, :jm_addPortion, [this, a1, a2, a3])


  def jm_addNormalPortion(this, p_value, p_text) when is_integer(p_value) and (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.scall(ProgressCanvas, :jm_addNormalPortion, [this, p_value, p_text])
            JR.put(this, :portion, p_value)
            JR.call(JR.get(this, :progressActivity), :jm_runOnUiThread, [JR.get(this, :progressDialogPortionSetProgressRunnable)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(this, :ADD_PORTION), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_addNormalPortion(this, a1, a2), do: JR.scall(ProgressCanvas, :jm_addNormalPortion, [this, a1, a2])


  def jm_setValue(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.scall(ProgressCanvas, :jm_setValue, [this, p_value])
            JR.call(JR.get(this, :progressActivity), :jm_runOnUiThread, [JR.get(this, :progressDialogSetProgressRunnable)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "setValue", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_setValue(this, a1), do: JR.scall(ProgressCanvas, :jm_setValue, [this, a1])


  def jm_waitUntilDisplayed(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


