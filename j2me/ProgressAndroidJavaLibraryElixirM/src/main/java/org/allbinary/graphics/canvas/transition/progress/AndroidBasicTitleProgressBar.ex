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

defmodule AndroidBasicTitleProgressBar do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ProgressCanvas
  def jinterfaces(), do: [DisplayChangeEventListener]
  def jstatic_method?(:jm_setBackgroundResource, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initActivity), do: Activity
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onDisplayChangeEvent), do: DisplayChangeEvent
  def jparam_type(:jm_initOpenGL), do: Graphics
  def jparam_type(:jm_update), do: Graphics
  def jparam_type(:jm_paint2), do: Graphics
  def jparam_type(_), do: nil

def jstatic_RESOURCE(), do: "ProgressImage"
  def jstatic_set_RESOURCE(value), do: JR.static_put(__MODULE__, :RESOURCE, value)
def jstatic_background(), do: JR.static_get(__MODULE__, :background, fn -> 0 end)
  def jstatic_set_background(value), do: JR.static_put(__MODULE__, :background, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :showTitleProgressBarRunnable, nil)
    JR.put(this, :dismissTitleProgressBarRunnable, nil)
    JR.put(this, :titleProgressDialogPortionSetProgressRunnable, nil)
    JR.put(this, :titleProgressDialogSetProgressRunnable, nil)
    JR.put(this, :midletActivity, nil)
    JR.put(this, :portion, 0)
    JR.put(this, :IMAGE, nil)
    JR.put(this, :image, nil)
    JR.put(this, :animation, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :showTitleProgressBarRunnable, NullRunnable.jm_getInstance())
        JR.rput(this, :dismissTitleProgressBarRunnable, NullRunnable.jm_getInstance())
        JR.rput(this, :titleProgressDialogPortionSetProgressRunnable, NullRunnable.jm_getInstance())
        JR.rput(this, :titleProgressDialogSetProgressRunnable, NullRunnable.jm_getInstance())
        JR.rput(this, :midletActivity, AndroidUtil.jstatic_NULL_ACTIVITY())
        JR.put(this, :portion, 0)
        JR.rput(this, :IMAGE, JR.anew(4, nil))
        JR.rput(this, :image, NullImage.jstatic_NULL_IMAGE())
        JR.rput(this, :animation, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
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
        AndroidBasicTitleProgressBar.jinitfields(this)
        __MODULE__.jm_init(this)
        JR.call(DisplayChangeEventHandler.jm_getInstance(), :jm_addListenerInterface, [this])
        l_size = JR.alength(JR.get(this, :IMAGE))
        (jloop_n85268 = fn jloop_n85268, l_index ->
          if (l_index < l_size) do
            JR.aset(JR.get(this, :IMAGE), l_index, NullImage.jstatic_NULL_IMAGE())
            jloop_n85268.(jloop_n85268, JR.int32(l_index + 1))
          end
        end
        jloop_n85268.(jloop_n85268, 0))
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (AndroidBasicTitleProgressBar.jstatic_background() != 0) do
                JR.call(ResourceUtil.jm_getInstance(), :jm_addResource, [AndroidBasicTitleProgressBar.jstatic_RESOURCE(), AndroidBasicTitleProgressBar.jstatic_background()])
                GameFeatureImageCacheFactory.jm_init()
                JR.rput(this, :image, JR.call(ImageCacheFactory.jm_getInstance(), :jm_getWithKey, [AndroidBasicTitleProgressBar.jstatic_RESOURCE()]))
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :INIT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_initActivity(this, p_activity) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.get(this, :midletActivity) != p_activity) do
                JR.rput(this, :midletActivity, p_activity)
                JR.rput(this, :showTitleProgressBarRunnable, ShowTitleProgressBarRunnable.jnew(JR.get(this, :midletActivity), this))
                JR.rput(this, :dismissTitleProgressBarRunnable, DismissTitleProgressBarRunnable.jnew(JR.get(this, :midletActivity), this))
                JR.rput(this, :titleProgressDialogSetProgressRunnable, TitleProgressBarSetProgressRunnable.jnew(JR.get(this, :midletActivity), this))
                JR.rput(this, :titleProgressDialogPortionSetProgressRunnable, TitleProgressBarPortionSetProgressRunnable.jnew(JR.get(this, :midletActivity), this))
                __MODULE__.jm_loadProgressImages(this)
            end
            __MODULE__.jm_updateCurrent(this)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :INIT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_updateCurrent(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if !JR.call(this, :jm_isBackground, []) do
                JR.rput(this, :animation, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
            else
                if (AndroidBasicTitleProgressBar.jstatic_background() != 0) do
                l_displayInfo = DisplayInfoSingleton.jm_getInstance()
                JR.lset(f, :currentImage, nil)
                if JR.call(l_displayInfo, :jm_isPortrait, []) do
                    JR.lset(f, :currentImage, JR.call(this, :jm_getImage, [0]))
                else
                    JR.lset(f, :currentImage, JR.call(this, :jm_getImage, [2]))
                end
                if (JR.lget(f, :currentImage) == nil) do
                    JR.rput(this, :animation, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
                else
                    JR.rput(this, :animation, ImageAnimation.jnew(JR.lget(f, :currentImage), AnimationBehavior.jm_getInstance()))
                end
            end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :UPDATE), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onDisplayChangeEvent(this, p_displayChangeEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            __MODULE__.jm_loadProgressImages(this)
            __MODULE__.jm_updateCurrent(this)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) <> JR.str(JR.call(ExceptionUtil.jm_getInstance(), :jm_getStackTrace, [JR.lget(f, :e)])), this, JR.get(JR.get(this, :canvasStrings), :ON_DISPLAY_CHANGE_EVENT)])
            JR.rput(this, :animation, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_loadProgressImages(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_displayInfo = DisplayInfoSingleton.jm_getInstance()
            l_lastWidth = JR.call(l_displayInfo, :jm_getLastWidth, [])
            l_lastHeight = JR.call(l_displayInfo, :jm_getLastHeight, [])
            if JR.call(l_displayInfo, :jm_isPortraitWH, [l_lastWidth, l_lastHeight]) do
                __MODULE__.jm_setImages(this, 0, l_lastWidth, l_lastHeight)
            else
                __MODULE__.jm_setImages(this, 2, l_lastWidth, l_lastHeight)
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "IllegalArgumentException", J.IllegalArgumentException) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_putF, ["IllegalArgumentException " <> JR.str(JR.call(ExceptionUtil.jm_getInstance(), :jm_getStackTrace, [JR.lget(f, :e)])), this, "loadProgressImages"])
            JR.rput(this, :animation, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) <> JR.str(JR.call(ExceptionUtil.jm_getInstance(), :jm_getStackTrace, [JR.lget(f, :e)])), this, "loadProgressImages"])
            JR.rput(this, :animation, JR.call(NullAnimationFactory.jm_getFactoryInstance(), :jm_getInstance, [0]))
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isInitialized(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :midletActivity) != AndroidUtil.jstatic_NULL_ACTIVITY()) do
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
            JR.call(JR.get(this, :midletActivity), :jm_runOnUiThread, [JR.get(this, :showTitleProgressBarRunnable)])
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
            JR.call(JR.get(this, :midletActivity), :jm_runOnUiThread, [JR.get(this, :dismissTitleProgressBarRunnable)])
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


  def jm_addEarlyPortion(this, p_value, p_text, p_index) when is_integer(p_value) and (is_binary(p_text) or is_nil(p_text)) and is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.put(this, :portion, p_value)
            JR.scall(ProgressCanvas, :jm_addEarlyPortion, [this, p_value, p_text, p_index])
            if (JR.get(this, :midletActivity) != AndroidUtil.jstatic_NULL_ACTIVITY()) do
                JR.call(JR.get(this, :midletActivity), :jm_runOnUiThread, [JR.get(this, :titleProgressDialogPortionSetProgressRunnable)])
            end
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

  def jm_addEarlyPortion(this, a1, a2, a3), do: JR.scall(ProgressCanvas, :jm_addEarlyPortion, [this, a1, a2, a3])


  def jm_addPortion(this, p_value, p_text, p_index) when is_integer(p_value) and (is_binary(p_text) or is_nil(p_text)) and is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.put(this, :portion, p_value)
            JR.scall(ProgressCanvas, :jm_addPortion, [this, p_value, p_text, p_index])
            JR.call(JR.get(this, :midletActivity), :jm_runOnUiThread, [JR.get(this, :titleProgressDialogPortionSetProgressRunnable)])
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
            JR.put(this, :portion, p_value)
            JR.scall(ProgressCanvas, :jm_addNormalPortion, [this, p_value, p_text])
            JR.call(JR.get(this, :midletActivity), :jm_runOnUiThread, [JR.get(this, :titleProgressDialogPortionSetProgressRunnable)])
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
            JR.call(JR.get(this, :midletActivity), :jm_runOnUiThread, [JR.get(this, :titleProgressDialogSetProgressRunnable)])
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


  def jm_setImages(this, p_index, p_lastWidth, p_lastHeight) when is_integer(p_index) and is_integer(p_lastWidth) and is_integer(p_lastHeight) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_image = JR.get(this, :image)
        if (l_image != NullImage.jstatic_NULL_IMAGE()) do
            if JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(MainFeatureFactory.jm_getInstance(), :FULL_SCREEN)]) do
                if (JR.aget(JR.get(this, :IMAGE), p_index) == NullImage.jstatic_NULL_IMAGE()) do
                    JR.aset(JR.get(this, :IMAGE), p_index, JR.call(ImageScaleUtil.jm_getInstance(), :jm_createImage2, [ImageCacheFactory.jm_getInstance(), l_image, JR.i2f(p_lastWidth), JR.i2f(JR.call(l_image, :jm_getWidth, [])), (JR.i2f(p_lastHeight) - 20.0), JR.i2f(JR.call(l_image, :jm_getHeight, [])), false]))
                end
            else
                l_nextIndex = JR.int32(p_index + 1)
                if (JR.aget(JR.get(this, :IMAGE), l_nextIndex) == NullImage.jstatic_NULL_IMAGE()) do
                    JR.aset(JR.get(this, :IMAGE), l_nextIndex, JR.call(ImageScaleUtil.jm_getInstance(), :jm_createImage2, [ImageCacheFactory.jm_getInstance(), l_image, JR.i2f(p_lastWidth), JR.i2f(JR.call(l_image, :jm_getWidth, [])), (JR.i2f(p_lastHeight) - 28.0), JR.i2f(JR.call(l_image, :jm_getHeight, [])), false]))
                end
            end
        end
    end)
  end

  def jm_setImages(this, a1, a2, a3), do: JR.scall(ProgressCanvas, :jm_setImages, [this, a1, a2, a3])


  def jm_initOpenGL(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :INIT)])
        JR.rput(this, :image, JR.call(GameFeatureImageCacheFactory.jm_getInstance(), :jm_getWithKey, [AndroidBasicTitleProgressBar.jstatic_RESOURCE()]))
        l_preResourceImageUtil = PreResourceImageUtil.jm_getInstance()
        l_size = JR.alength(JR.get(this, :IMAGE))
        (jloop_n90596 = fn jloop_n90596, l_index ->
          if (l_index < l_size) do
            if (JR.aget(JR.get(this, :IMAGE), l_index) != NullImage.jstatic_NULL_IMAGE()) do
                JR.aset(JR.get(this, :IMAGE), l_index, JR.call(l_preResourceImageUtil, :jm_encapsulate, [JR.aget(JR.get(this, :IMAGE), l_index)]))
            end
            jloop_n90596.(jloop_n90596, JR.int32(l_index + 1))
          end
        end
        jloop_n90596.(jloop_n90596, 0))
        __MODULE__.jm_updateCurrent(this)
    end)
  end


  def jm_update(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :UPDATE)])
        JR.call(this, :jm_initOpenGL, [p_graphics])
        JR.rput(this, :image, JR.call(GameFeatureImageCacheFactory.jm_getInstance(), :jm_getWithKey, [AndroidBasicTitleProgressBar.jstatic_RESOURCE()]))
        l_preResourceImageUtil = PreResourceImageUtil.jm_getInstance()
        l_size = JR.alength(JR.get(this, :IMAGE))
        (jloop_n91111 = fn jloop_n91111, l_index ->
          if (l_index < l_size) do
            if (JR.aget(JR.get(this, :IMAGE), l_index) != NullImage.jstatic_NULL_IMAGE()) do
                JR.call(l_preResourceImageUtil, :jm_update, [p_graphics, JR.aget(JR.get(this, :IMAGE), l_index)])
            end
            jloop_n91111.(jloop_n91111, JR.int32(l_index + 1))
          end
        end
        jloop_n91111.(jloop_n91111, 0))
    end)
  end


  def jm_getImage(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :image, NullImage.jstatic_NULL_IMAGE())
        if JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(MainFeatureFactory.jm_getInstance(), :FULL_SCREEN)]) do
            JR.lset(f, :image, JR.aget(JR.get(this, :IMAGE), p_index))
        else
            JR.lset(f, :image, JR.aget(JR.get(this, :IMAGE), JR.int32(p_index + 1)))
        end
        throw({:jreturn, JR.lget(f, :image)})
    end)
  end

  def jm_getImage(this, a1), do: JR.scall(ProgressCanvas, :jm_getImage, [this, a1])


  def jm_paint2(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :animation), :jm_paintXY, [p_graphics, 0, 20])
            JR.scall(ProgressCanvas, :jm_paint2, [this, p_graphics])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :canvasStrings), :PAINT), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_setBackgroundResource(p_background) when is_integer(p_background) do
    JR.method(fn ->
      _ = nil
        AndroidBasicTitleProgressBar.jstatic_set_background(p_background)
    end)
  end

  def jm_setBackgroundResource(a1), do: JR.scall(ProgressCanvas, :jm_setBackgroundResource, [a1])


  def jm_setBackground(this, p_background) when is_boolean(p_background) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(ProgressCanvas, :jm_setBackground, [this, p_background])
        __MODULE__.jm_updateCurrent(this)
    end)
  end

  def jm_setBackground(this, a1), do: JR.scall(ProgressCanvas, :jm_setBackground, [this, a1])


  def jm_setPortion(this, p_portion) when is_integer(p_portion) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :portion, p_portion)
    end)
  end

  def jm_setPortion(this, a1), do: JR.scall(ProgressCanvas, :jm_setPortion, [this, a1])


  def jm_getPortion(this) do
    _ = this
    JR.get(this, :portion)
  end
end


