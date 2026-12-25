# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

defmodule OpenGLLogUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_logError), do: GL10
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(OpenGLLogUtil.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :MAX_TEXTURE, " Max Texture Size: ")
        JR.rput(this, :LOG_ERROR, "logError")
        JR.rput(this, :IMAGE, " Image: ")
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
    JR.class_init(__MODULE__)
    OpenGLLogUtil.jstatic_instance()
  end


  def jm_logError(this, p_gl) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_error = JR.call(p_gl, :jm_glGetError, [])
        if (l_error != GL10.jstatic_GL_NO_ERROR()) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.get(OpenGLStrings.jm_getInstance(), :GL_ERROR_LABEL)])
            JR.call(l_stringBuffer, :jm_appendint, [l_error])
            if (l_error == 1281) do
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :MAX_TEXTURE)])
                l_maxTextureSize = JR.anew(1, 0, "I")
                JR.call(p_gl, :jm_glGetIntegerv, [GL10.jstatic_GL_MAX_TEXTURE_SIZE(), l_maxTextureSize, 0])
                JR.call(l_stringBuffer, :jm_appendint, [JR.aget(l_maxTextureSize, 0)])
            end
            if (l_error == 1280) do
                PreLogUtil.jm_put(JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(OpenGLStrings.jm_getInstance(), :SET))
            else
                ForcedLogUtil.jm_log(JR.call(l_stringBuffer, :jm_toString, []), this)
            end
        end
    end)
  end


  def jm_logError(this, p_gl, p_image) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_error = JR.call(p_gl, :jm_glGetError, [])
        if (l_error != GL10.jstatic_GL_NO_ERROR()) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.get(OpenGLStrings.jm_getInstance(), :GL_ERROR_LABEL)])
            JR.call(l_stringBuffer, :jm_appendint, [l_error])
            if (l_error == 1281) do
                JR.call(l_stringBuffer, :jm_append, [JR.get(this, :MAX_TEXTURE)])
                l_maxTextureSize = JR.anew(1, 0, "I")
                JR.call(p_gl, :jm_glGetIntegerv, [GL10.jstatic_GL_MAX_TEXTURE_SIZE(), l_maxTextureSize, 0])
                JR.call(l_stringBuffer, :jm_appendint, [JR.aget(l_maxTextureSize, 0)])
            end
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :IMAGE)])
            JR.call(l_stringBuffer, :jm_append, [JR.call(p_image, :jm_toString, [])])
            PreLogUtil.jm_put(JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(this, :LOG_ERROR))
        end
    end)
  end
end


