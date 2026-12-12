# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

defmodule OpenGLUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onSurfaceCreated), do: GL10
  def jparam_type(:jm_addImage), do: MidpImage
  def jparam_type(:jm_addRunnable), do: J.Runnable
  def jparam_type(:jm_set), do: GL10
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> OpenGLUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :renderStrings, nil)
    JR.put(this, :canvasStrings, nil)
    JR.put(this, :displayInfoSingleton, nil)
    JR.put(this, :preResourceImageUtil, nil)
    JR.put(this, :lockObject, nil)
    JR.put(this, :anyType, nil)
    JR.put(this, :list, nil)
    JR.put(this, :runnableList, nil)
    JR.put(this, :created, false)
    JR.put(this, :surfaceCreatedAndInitialized, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.put(this, :renderStrings, RendererStrings.jm_getInstance())
        JR.put(this, :canvasStrings, CanvasStrings.jm_getInstance())
        JR.put(this, :displayInfoSingleton, DisplayInfoSingleton.jm_getInstance())
        JR.put(this, :preResourceImageUtil, PreResourceImageUtil.jm_getInstance())
        JR.put(this, :lockObject, SynchObject.jnew())
        JR.put(this, :anyType, SynchObject.jnew())
        JR.put(this, :list, BasicArrayListD.jnew())
        JR.put(this, :runnableList, BasicArrayListD.jnew())
        JR.put(this, :created, false)
        JR.put(this, :surfaceCreatedAndInitialized, false)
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


  def jm_getInstance() do
    OpenGLUtil.jstatic_instance()
  end


  def jm_onSurfaceCreated(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if !JR.get(this, :created) do
                JR.put(this, :created, true)
                PreLogUtil.jm_put(JR.str(JR.get(CommonLabels.jm_getInstance(), :START_LABEL)) <> JR.call(OpenGLCapabilities.jm_getInstance(), :jm_toString, []), this, JR.get(JR.get(this, :renderStrings), :ON_SURFACE_CREATED))
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :renderStrings), :ON_SURFACE_CREATED), JR.lget(f, :e)])
        end
    end)
  end


  def jm_onSurfaceCreated(this, p_gl, p_loadTextures) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(p_loadTextures, :jm_load, [p_gl])
            JR.call(OpenGLLogUtil.jm_getInstance(), :jm_logError, [p_gl])
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :renderStrings), :ON_SURFACE_CREATED), JR.lget(f, :e)])
        end
    end)
  end


  def jm_onSurfaceChanged(this, p_gl, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.get(this, :surfaceCreatedAndInitialized) do
            JR.call(p_graphics, :jm_init, [])
            JR.put(this, :surfaceCreatedAndInitialized, true)
        end
        JR.call(p_graphics, :jm_update, [])
        l_progressCanvas = ProgressCanvasFactory.jm_getInstance()
        JR.call(l_progressCanvas, :jm_update, [p_graphics])
        JR.call((OpenGLImageCacheFactory.jm_getInstance()), :jm_update, [p_gl])
        JR.call(this, :jm_processRunnables, [])
        JR.call(this, :jm_set, [p_gl])
    end)
  end


  def jm_addImage(this, p_image) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_encapsulateImage = JR.call(JR.get(this, :preResourceImageUtil), :jm_encapsulate, [p_image])
        if (l_encapsulateImage != p_image) do
            JR.synchronized(JR.get(this, :anyType), fn ->
                JR.call(JR.get(this, :list), :jm_add, [l_encapsulateImage])
            end)
            throw({:jreturn, l_encapsulateImage})
        end
        throw({:jreturn, p_image})
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :anyType), fn ->
            JR.call(JR.get(this, :list), :jm_clear, [])
        end)
    end)
  end


  def jm_addRunnable(this, p_runnable) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            if !JR.call(JR.get(this, :runnableList), :jm_contains, [p_runnable]) do
                JR.call(JR.get(this, :runnableList), :jm_add, [p_runnable])
                JR.call(JR.get(this, :displayInfoSingleton), :jm_add, [JR.get(JR.get(this, :canvasStrings), :SCALED_IMAGES)])
            end
        end)
    end)
  end


  def jm_processRunnables(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.lset(f, :runnable, nil)
            l_size = JR.call(JR.get(this, :runnableList), :jm_size, [])
            (jloop_n68433 = fn jloop_n68433, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :runnable, JR.call(JR.get(this, :runnableList), :jm_get, [l_index]))
                JR.call(JR.lget(f, :runnable), :jm_run, [])
                jloop_n68433.(jloop_n68433, JR.int32(l_index + 1))
              end
            end
            jloop_n68433.(jloop_n68433, 0))
            JR.call(JR.get(this, :runnableList), :jm_clear, [])
        end)
    end)
  end


  def jm_set(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.call(JR.get(this, :list), :jm_size, [])
        JR.lset(f, :image, nil)
        (jloop_n68732 = fn jloop_n68732, l_index2 ->
          if (l_index2 < l_size) do
            JR.lset(f, :image, JR.call(JR.get(this, :list), :jm_get, [l_index2]))
            JR.call(JR.lget(f, :image), :jm_set, [p_gl])
            jloop_n68732.(jloop_n68732, JR.int32(l_index2 + 1))
          end
        end
        jloop_n68732.(jloop_n68732, 0))
    end)
  end
end


