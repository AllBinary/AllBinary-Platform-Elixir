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
# package org.allbinary.image

defmodule ImageCache do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ImageCacheBase
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addListener), do: JObject
  def jparam_type(:jm_loadImageForLazyAnimation), do: LazyImageRotationAnimation
  def jparam_type(:jm_loadImage), do: MidpImage
  def jparam_type(:jm_creatImage), do: String
  def jparam_type(:jm_getWithKey), do: JObject
  def jparam_type(:jm_getIndex), do: JObject
  def jparam_type(:jm_getAssociated), do: LazyImageRotationAnimation
  def jparam_type(:jm_add), do: LazyImageRotationAnimation
  def jparam_type(:jm_insertFirst), do: LazyImageRotationAnimation
  def jparam_type(_), do: nil

def jstatic_NULL_IMAGE_CACHE(), do: JR.static_get(__MODULE__, :NULL_IMAGE_CACHE, fn -> nil end)
  def jstatic_set_NULL_IMAGE_CACHE(value), do: JR.static_put(__MODULE__, :NULL_IMAGE_CACHE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_IMAGE_CACHE, fn -> jstatic_set_NULL_IMAGE_CACHE(ImageCache.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :tsUtil, nil)
    JR.put(this, :concurrentImageLoadingProcessor, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :resourceUtil, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :gdResources, nil)
    JR.put(this, :loadNowList, nil)
    JR.put(this, :loadSoonList, nil)
    JR.put(this, :loadList, nil)
    JR.put(this, :loadAfterList, nil)
    JR.put(this, :lock, nil)
    JR.put(this, :firstTime, false)
    JR.put(this, :totalLoaded, 0)
    JR.put(this, :progressEnded, false)
    JR.put(this, :hasAnyLazyAnimationFactories, false)
    JR.put(this, :processor, nil)
    JR.put(this, :endProcessor, nil)
    JR.put(this, :LOAD_IMAGE_FOR_ANIMATION, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :concurrentImageLoadingProcessor, ConcurrentImageLoadingProcessor.jnew(this))
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :resourceUtil, ResourceUtil.jm_getInstance())
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :gdResources, GDResources.jm_getInstance())
        JR.rput(this, :loadNowList, BasicArrayListD.jnew())
        JR.rput(this, :loadSoonList, BasicArrayListD.jnew())
        JR.rput(this, :loadList, BasicArrayListD.jnew())
        JR.rput(this, :loadAfterList, BasicArrayListD.jnew())
        JR.rput(this, :lock, SynchObject.jnew())
        JR.put(this, :firstTime, true)
        JR.put(this, :totalLoaded, 0)
        JR.put(this, :progressEnded, false)
        JR.put(this, :hasAnyLazyAnimationFactories, false)
        JR.rput(this, :processor, FirstProcessor.jnew(this))
        JR.rput(this, :endProcessor, Processor.jm_getInstance())
        JR.rput(this, :LOAD_IMAGE_FOR_ANIMATION, "Load Image Animation")
    nil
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
      ImageCacheBase.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_firstProcess(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_logUtil = LogUtil.jm_getInstance()
        l_isHTML = J2MEUtil.jm_isHTML()
        if l_isHTML do
            JR.rput(this, :processor, Processor.jm_getInstance())
            JR.rput(this, :endProcessor, HTMLEndProcessor.jnew(this))
        else
            JR.rput(this, :processor, NotHTMLProcessor.jnew(this))
            JR.rput(this, :endProcessor, NotHTMLEndProcessor.jnew(this))
            try do
                JR.call(this, :jm_runTask, [])
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                JR.call(l_logUtil, :jm_putF, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :END_METHOD_NAME)])
                        true -> throw({:jexception, jexception})
                    end
            end
        end
    end)
  end


  def jm_addListener(this, p_renderer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_waitForLoadNow(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :firstTime) do
            l_abToGBUtil = ABToGBUtil.jm_getInstance()
            l_abCanvas = JR.get(l_abToGBUtil, :abCanvas)
            JR.jwhile(fn -> ((JR.call(JR.get(this, :loadNowList), :jm_isEmpty, []) && ((!JR.call(l_abCanvas, :jm_isInitialized, []) || ((JR.call(l_abCanvas, :jm_isInitialized, []) && JR.get(this, :hasAnyLazyAnimationFactories)))))) && !JR.get(this, :progressEnded)) end, fn ->
                J.Thread.jm_sleep(120)
            end)
            JR.put(this, :firstTime, false)
        end
    end)
  end


  def jm_loadImageForAnimation(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :lazyImageRotationAnimation, nil)
        JR.synchronized(JR.get(this, :lock), fn ->
            if JR.call(JR.get(this, :loadNowList), :jm_isEmpty, []) do
                JR.call(JR.get(this, :endProcessor), :jm_process, [])
                if JR.call(JR.get(this, :loadSoonList), :jm_isEmpty, []) do
                    if JR.call(JR.get(this, :loadAfterList), :jm_isEmpty, []) do
                        if JR.get(this, :firstTime) do
                            nil
                        else
                            if JR.get(JR.get(this, :gameGlobalsFactory), :newCanvas) do
                            nil
                        else
                            __MODULE__.jm_loadNextImage(this)
                        end
                        end
                        throw({:jreturn, nil})
                    else
                        JR.lset(f, :lazyImageRotationAnimation, JR.call(JR.get(this, :loadAfterList), :jm_get, [0]))
                        if __MODULE__.jm_loadImageForLazyAnimation(this, JR.lget(f, :lazyImageRotationAnimation)) do
                            JR.call(JR.get(this, :loadAfterList), :jm_remove, [JR.lget(f, :lazyImageRotationAnimation)])
                        end
                    end
                else
                    JR.lset(f, :lazyImageRotationAnimation, JR.call(JR.get(this, :loadSoonList), :jm_get, [0]))
                    if __MODULE__.jm_loadImageForLazyAnimation(this, JR.lget(f, :lazyImageRotationAnimation)) do
                        JR.call(JR.get(this, :loadSoonList), :jm_remove, [JR.lget(f, :lazyImageRotationAnimation)])
                    end
                end
                throw({:jreturn, nil})
            end
            JR.lset(f, :lazyImageRotationAnimation, JR.call(JR.get(this, :loadNowList), :jm_get, [0]))
        end)
        if __MODULE__.jm_loadImageForLazyAnimation(this, JR.lget(f, :lazyImageRotationAnimation)) do
            JR.synchronized(JR.get(this, :lock), fn ->
                JR.call(JR.get(this, :loadNowList), :jm_remove, [JR.lget(f, :lazyImageRotationAnimation)])
            end)
            if (JR.get(JR.lget(f, :lazyImageRotationAnimation), :layoutIndex) != 0) do
                l_list = JR.call(this, :jm_getAssociated, [JR.lget(f, :lazyImageRotationAnimation)])
                JR.synchronized(JR.get(this, :lock), fn ->
                    l_size = JR.call(l_list, :jm_size, [])
                    if (l_size > 0) do
                        JR.call(JR.get(this, :loadSoonList), :jm_addAllList, [l_list])
                    end
                end)
            end
            l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
            l_isHTML = J2MEUtil.jm_isHTML()
            if (JR.call(JR.get(this, :loadNowList), :jm_isEmpty, []) && ((!l_isHTML || JR.get(this, :firstTime)))) do
                JR.call(l_progressCanvas, :jm_endFromInitialLazyLoadingComplete, [])
            else
                if (rem(JR.get(this, :totalLoaded), 10) == 0) do
                    JR.call(l_progressCanvas, :jm_addNormalPortion, [1, JR.get(this, :LOAD_IMAGE_FOR_ANIMATION)])
                end
            end
        end
    end)
  end


  def jm_loadImages(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.jwhile(fn -> (!JR.call(JR.get(this, :loadList), :jm_isEmpty, []) || !JR.call(JR.get(this, :loadNowList), :jm_isEmpty, [])) end, fn ->
            JR.call(this, :jm_loadImageForAnimations, [])
            __MODULE__.jm_loadNextImage(this)
        end)
    end)
  end


  def jm_loadImageForAnimations(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.jwhile(fn -> !JR.call(JR.get(this, :loadNowList), :jm_isEmpty, []) end, fn ->
            JR.call(this, :jm_loadImageForAnimation, [])
        end)
    end)
  end


  def jm_loadRemainingAnimations(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jwhile(fn -> (!JR.call(JR.get(this, :loadAfterList), :jm_isEmpty, []) || !JR.call(JR.get(this, :loadNowList), :jm_isEmpty, [])) end, fn ->
            JR.jwhile(fn -> !JR.call(JR.get(this, :loadNowList), :jm_isEmpty, []) end, fn ->
                JR.call(this, :jm_loadImageForAnimation, [])
            end)
            JR.lset(f, :lazyImageRotationAnimation, nil)
            JR.synchronized(JR.get(this, :lock), fn ->
                if !JR.call(JR.get(this, :loadAfterList), :jm_isEmpty, []) do
                    JR.lset(f, :lazyImageRotationAnimation, JR.call(JR.get(this, :loadAfterList), :jm_removeAt, [0]))
                end
            end)
            if (JR.lget(f, :lazyImageRotationAnimation) != nil) do
                __MODULE__.jm_loadImageForLazyAnimation(this, JR.lget(f, :lazyImageRotationAnimation))
            end
        end)
    end)
  end


  def jm_loadImageForLazyAnimation(this, p_lazyImageRotationAnimation) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_image = JR.call(JR.get(p_lazyImageRotationAnimation, :animationInterfaceFactoryInterface), :jm_getImage, [])
        if __MODULE__.jm_loadImage(this, l_image) do
            JR.call(p_lazyImageRotationAnimation, :jm_setRealAnimation, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_loadNextImage(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :image, nil)
        JR.synchronized(JR.get(this, :lock), fn ->
            if (JR.call(JR.get(this, :loadList), :jm_size, []) == 0) do
                throw({:jreturn, nil})
            end
            JR.lset(f, :image, JR.call(JR.get(this, :loadList), :jm_removeAt, [0]))
        end)
        __MODULE__.jm_loadImage(this, JR.lget(f, :image))
    end)
  end


  def jm_loadImage(this, p_image) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_image, :jm_isReady, []) do
            throw({:jreturn, true})
        else
            if (JR.call(p_image, :jm_getImage, []) != nil) do
                if JR.call(p_image, :jm_setReady, []) do
                    if JR.call(p_image, :jm_isReady, []) do
                        JR.postinc(this, :totalLoaded, 1, :int32)
                        throw({:jreturn, true})
                    end
                end
            else
                l_key = JR.call(p_image, :jm_getName, [])
                l_image2 = JR.call(this, :jm_creatImage, [l_key])
                if JR.call(l_image2, :jm_isReady, []) do
                    JR.call(this, :jm_init, [p_image, l_image2])
                    throw({:jreturn, true})
                else
                    JR.call(p_image, :jm_setImage, [JR.call(l_image2, :jm_getImage, [])])
                end
            end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_init(this, p_image, p_image2) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_image, :jm_init, [JR.call(p_image2, :jm_getImage, [])])
    end)
  end


  def jm_creatImage(this, p_key) when (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_inputStream = JR.call(JR.get(this, :resourceUtil), :jm_getResourceAsStream, [p_key])
        l_image = JR.call(ImageFactory.jm_getInstance(), :jm_createImageFromInputStream, [l_inputStream])
        JR.call(l_image, :jm_setName, [p_key])
        throw({:jreturn, l_image})
    end)
  end

  def jm_creatImage(this, a1), do: JR.scall(ImageCacheBase, :jm_creatImage, [this, a1])


  def jm_get(this, p_caller, p_width, p_height) when (is_binary(p_caller) or is_nil(p_caller)) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :foundIndex, JR.call(this, :jm_getIndexWH, [p_width, p_height]))
        JR.lset(f, :image, JR.call(this, :jm_getFromAvailable, [JR.lget(f, :foundIndex), p_width, p_height]))
        if (JR.lget(f, :image) == NullImage.jstatic_NULL_IMAGE()) do
            JR.rput(this, :volume, JR.like(JR.get(this, :volume), JR.add(JR.get(this, :volume), JR.int32(p_width * p_height))))
            if (JR.get(this, :volume) > 32000) do
                JR.call(JR.get(this, :tsUtil), :jm_gc, [])
                JR.rput(this, :volume, 0)
            end
            JR.lset(f, :image, JR.call(this, :jm_createImage, [p_caller, p_width, p_height]))
            if (JR.get(this, :nextIndex) > JR.int32(JR.alength(JR.get(this, :widths)) - 1)) do
                if (JR.lget(f, :foundIndex) == -1) do
                    JR.lset(f, :foundIndex, JR.get(this, :nextIndex))
                    JR.aset(JR.get(this, :widths), JR.get(this, :nextIndex), p_width)
                    JR.aset(JR.get(this, :heights), JR.get(this, :nextIndex), p_height)
                    JR.postinc(this, :nextIndex, 1, :auto)
                end
                JR.call(JR.aget(JR.get(this, :listOfList), JR.lget(f, :foundIndex)), :jm_add, [JR.lget(f, :image)])
            end
        end
        throw({:jreturn, JR.lget(f, :image)})
    end)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(ImageCacheBase, :jm_get, [this, a1, a2, a3])


  def jm_getWithKey(this, p_key) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :image, JR.call(this, :jm_getImage, [p_key]))
        if (JR.lget(f, :image) == NullImage.jstatic_NULL_IMAGE()) do
            l_inputStream = nil
            try do
                JR.lset(f, :image, JR.call(this, :jm_createImageFromInputStream, [p_key, l_inputStream]))
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, ["Exception: Trying Again After GC", this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["InputStream: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [l_inputStream])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :GET)])
                JR.call(JR.get(this, :tsUtil), :jm_gc, [])
                JR.call(JR.get(this, :tsUtil), :jm_gc, [])
                JR.call(JR.get(this, :logUtil), :jm_putF, [Memory.jm_getInfo(), this, JR.get(JR.get(this, :commonStrings), :GET)])
                J.Thread.jm_sleep(100)
                JR.lset(f, :image, JR.call(this, :jm_createImageFromInputStream, [p_key, l_inputStream]))
                        true -> throw({:jexception, jexception})
                    end
            end
            JR.call(JR.get(this, :hashtable), :jm_put, [p_key, JR.lget(f, :image)])
        end
        throw({:jreturn, JR.lget(f, :image)})
    end)
  end


  def jm_getIndex(this, p_key) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gdResources = GDResources.jm_getInstance()
        l_resourceStringArray = JR.get(l_gdResources, :resourceStringArray)
        l_size = JR.alength(l_resourceStringArray)
        (jloop_n97448 = fn jloop_n97448, l_index ->
          if (l_index < l_size) do
            if (JR.aget(l_resourceStringArray, l_index) == p_key) do
                throw({:jreturn, l_index})
            end
            jloop_n97448.(jloop_n97448, JR.int32(l_index + 1))
          end
        end
        jloop_n97448.(jloop_n97448, 0))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["unable to find key: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_key])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :RUN)])
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_createImageFromInputStream(this, p_key, p_inputStream) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_gdLazyResources = GDLazyResources.jm_getInstance()
        l_resourceStringArray = JR.get(l_gdLazyResources, :requiredResourcesBeforeLoadingArray)
        l_size = JR.alength(l_resourceStringArray)
        (jloop_n97920 = fn jloop_n97920, l_index ->
          if (l_index < l_size) do
            if (p_key == JR.aget(l_resourceStringArray, l_index)) do
                throw({:jreturn, JR.call(this, :jm_creatImage, [p_key])})
            end
            jloop_n97920.(jloop_n97920, JR.int32(l_index + 1))
          end
        end
        jloop_n97920.(jloop_n97920, 0))
        JR.call(this, :jm_runTask, [])
        JR.lset(f, :index, JR.call(this, :jm_getIndex, [p_key]))
        l_width = JR.aget(JR.get(l_gdLazyResources, :imageResourceWidthArray), JR.lget(f, :index))
        l_height = JR.aget(JR.get(l_gdLazyResources, :imageResourceHeightArray), JR.lget(f, :index))
        l_image = JR.call(this, :jm_createImageLater, [p_key, l_width, l_height])
        JR.synchronized(JR.get(this, :lock), fn ->
            JR.call(JR.get(this, :loadList), :jm_add, [l_image])
        end)
        throw({:jreturn, l_image})
    end)
  end


  def jm_createImageLater(this, p_key, p_width, p_height) when (is_binary(p_key) or is_nil(p_key)) and is_integer(p_width) and is_integer(p_height) do
    _ = this
    MidpImage.jm_createImageLater(p_key, p_width, p_height)
  end

  def jm_createImageLater(this, a1, a2, a3), do: JR.scall(ImageCacheBase, :jm_createImageLater, [this, a1, a2, a3])


  def jm_getAssociated(this, p_lazyImageRotationAnimation) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_list = BasicArrayListD.jnew()
        JR.synchronized(JR.get(this, :lock), fn ->
            JR.lset(f, :lazyImageRotationAnimation2, nil)
            l_size = JR.call(JR.get(this, :loadAfterList), :jm_size, [])
            (jloop_n98818 = fn jloop_n98818, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :lazyImageRotationAnimation2, JR.call(JR.get(this, :loadAfterList), :jm_get, [l_index]))
                if (JR.get(JR.lget(f, :lazyImageRotationAnimation2), :instanceId) == JR.get(p_lazyImageRotationAnimation, :instanceId)) do
                    JR.call(l_list, :jm_add, [JR.lget(f, :lazyImageRotationAnimation2)])
                end
                jloop_n98818.(jloop_n98818, JR.int32(l_index + 1))
              end
            end
            jloop_n98818.(jloop_n98818, 0))
            l_size2 = JR.call(l_list, :jm_size, [])
            (jloop_n99076 = fn jloop_n99076, l_index ->
              if (l_index < l_size2) do
                JR.call(JR.get(this, :loadAfterList), :jm_remove, [JR.call(l_list, :jm_get, [l_index])])
                jloop_n99076.(jloop_n99076, JR.int32(l_index + 1))
              end
            end
            jloop_n99076.(jloop_n99076, 0))
        end)
        throw({:jreturn, l_list})
    end)
  end


  def jm_add(this, p_lazyImageRotationAnimation) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lock), fn ->
            JR.call(JR.get(this, :loadAfterList), :jm_add, [p_lazyImageRotationAnimation])
        end)
    end)
  end


  def jm_insertFirst(this, p_lazyImageRotationAnimation) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :loadNowList), :jm_contains, [p_lazyImageRotationAnimation]) do
            nil
        else
            JR.synchronized(JR.get(this, :lock), fn ->
                JR.call(JR.get(this, :loadNowList), :jm_add, [p_lazyImageRotationAnimation])
                JR.call(JR.get(this, :loadAfterList), :jm_remove, [p_lazyImageRotationAnimation])
            end)
        end
        JR.call(this, :jm_runTask, [])
    end)
  end


  def jm_progressEnded(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :progressEnded, true)
    end)
  end


  def jm_runTask(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :processor), :jm_process, [])
    end)
  end


  def jm_initProgress(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :firstTime) do
            JR.put(this, :firstTime, false)
        end
    end)
  end


  def jm_isLazy(this) do
    _ = this
    true
  end
end


