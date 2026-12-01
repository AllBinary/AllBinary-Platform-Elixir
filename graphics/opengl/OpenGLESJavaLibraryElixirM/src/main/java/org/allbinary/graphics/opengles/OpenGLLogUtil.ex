# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

defmodule OpenGLLogUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_logError), do: GL10
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> OpenGLLogUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :MAX_TEXTURE, nil)
    JR.put(this, :LOG_ERROR, nil)
    JR.put(this, :IMAGE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :MAX_TEXTURE, " Max Texture Size: ")
        JR.put(this, :LOG_ERROR, "logError")
        JR.put(this, :IMAGE, " Image: ")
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
        throw({:jreturn, OpenGLLogUtil.jstatic_instance()})
    end)
  end


  def jm_logError(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
        JR.lset(f, :error, JR.call(JR.lget(f, :gl), :jm_glGetError, []))
        if (JR.lget(f, :error) != GL10.jstatic_GL_NO_ERROR()) do
            JR.lset(f, :stringBuffer, StringMaker.jnew())
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(OpenGLStrings.jm_getInstance(), :GL_ERROR_LABEL)])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :error)])
            if (JR.lget(f, :error) == 1281) do
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :MAX_TEXTURE)])
                JR.lset(f, :maxTextureSize, JR.anew(1, 0, "I"))
                JR.call(JR.lget(f, :gl), :jm_glGetIntegerv, [GL10.jstatic_GL_MAX_TEXTURE_SIZE(), JR.lget(f, :maxTextureSize), 0])
                JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.aget(JR.lget(f, :maxTextureSize), 0)])
            end
            if (JR.lget(f, :error) == 1280) do
                PreLogUtil.jm_put(JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(OpenGLStrings.jm_getInstance(), :SET))
            else
                ForcedLogUtil.jm_log(JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this)
            end
        end
    end)
  end


  def jm_logError(this, p_gl, p_image) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gl, p_gl)
      JR.lset(f, :image, p_image)
        JR.lset(f, :error, JR.call(JR.lget(f, :gl), :jm_glGetError, []))
        if (JR.lget(f, :error) != GL10.jstatic_GL_NO_ERROR()) do
            JR.lset(f, :stringBuffer, StringMaker.jnew())
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(OpenGLStrings.jm_getInstance(), :GL_ERROR_LABEL)])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :error)])
            if (JR.lget(f, :error) == 1281) do
                JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :MAX_TEXTURE)])
                JR.lset(f, :maxTextureSize, JR.anew(1, 0, "I"))
                JR.call(JR.lget(f, :gl), :jm_glGetIntegerv, [GL10.jstatic_GL_MAX_TEXTURE_SIZE(), JR.lget(f, :maxTextureSize), 0])
                JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.aget(JR.lget(f, :maxTextureSize), 0)])
            end
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :IMAGE)])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :image), :jm_toString, [])])
            PreLogUtil.jm_put(JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(this, :LOG_ERROR))
        end
    end)
  end
end


