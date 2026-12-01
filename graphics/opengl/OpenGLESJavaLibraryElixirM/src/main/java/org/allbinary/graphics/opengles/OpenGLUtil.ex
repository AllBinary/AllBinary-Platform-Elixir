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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, OpenGLUtil.jstatic_instance()})
    end)
  end


  def jm_onSurfaceCreated(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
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
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :loadTextures, p_loadTextures)
        try do
            JR.call(JR.lget(f, :loadTextures), :jm_load, [JR.lget(f, :gl)])
            JR.call(OpenGLLogUtil.jm_getInstance(), :jm_logError, [JR.lget(f, :gl)])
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
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :graphics, p_graphics)
        if !JR.get(this, :surfaceCreatedAndInitialized) do
            JR.call(JR.lget(f, :graphics), :jm_init, [])
            JR.put(this, :surfaceCreatedAndInitialized, true)
        end
        JR.call(JR.lget(f, :graphics), :jm_update, [])
        JR.lset(f, :progressCanvas, ProgressCanvasFactory.jm_getInstance())
        JR.call(JR.lget(f, :progressCanvas), :jm_update, [JR.lget(f, :graphics)])
        JR.call((OpenGLImageCacheFactory.jm_getInstance()), :jm_update, [JR.lget(f, :gl)])
        JR.call(this, :jm_processRunnables, [])
        JR.call(this, :jm_set, [JR.lget(f, :gl)])
    end)
  end


  def jm_addImage(this, p_image) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :image, p_image)
        JR.lset(f, :encapsulateImage, JR.call(JR.get(this, :preResourceImageUtil), :jm_encapsulate, [JR.lget(f, :image)]))
        if (JR.lget(f, :encapsulateImage) != JR.lget(f, :image)) do
            (
                JR.call(JR.get(this, :list), :jm_add, [JR.lget(f, :encapsulateImage)])
            )
            throw({:jreturn, JR.lget(f, :encapsulateImage)})
        end
        throw({:jreturn, JR.lget(f, :image)})
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        (
            JR.call(JR.get(this, :list), :jm_clear, [])
        )
    end)
  end


  def jm_addRunnable(this, p_runnable) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :runnable, p_runnable)
        (
            if !JR.call(JR.get(this, :runnableList), :jm_contains, [JR.lget(f, :runnable)]) do
                JR.call(JR.get(this, :runnableList), :jm_add, [JR.lget(f, :runnable)])
                JR.call(JR.get(this, :displayInfoSingleton), :jm_add, [JR.get(JR.get(this, :canvasStrings), :SCALED_IMAGES)])
            end
        )
    end)
  end


  def jm_processRunnables(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        (
            JR.lset(f, :runnable, nil)
            JR.lset(f, :size, JR.call(JR.get(this, :runnableList), :jm_size, []))
            JR.lset(f, :index, 0)
            JR.jfor(fn -> (JR.lget(f, :index) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index, 1) end, fn ->
                JR.lset(f, :runnable, JR.call(JR.get(this, :runnableList), :jm_get, [JR.lget(f, :index)]))
                JR.call(JR.lget(f, :runnable), :jm_run, [])
            end)
            JR.call(JR.get(this, :runnableList), :jm_clear, [])
        )
    end)
  end


  def jm_set(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
        JR.lset(f, :size, JR.call(JR.get(this, :list), :jm_size, []))
        JR.lset(f, :image, nil)
        JR.lset(f, :index2, 0)
        JR.jfor(fn -> (JR.lget(f, :index2) < JR.lget(f, :size)) end, fn -> JR.lpostinc(f, :index2, 1) end, fn ->
            JR.lset(f, :image, JR.call(JR.get(this, :list), :jm_get, [JR.lget(f, :index2)]))
            JR.call(JR.lget(f, :image), :jm_set, [JR.lget(f, :gl)])
        end)
    end)
  end
end


