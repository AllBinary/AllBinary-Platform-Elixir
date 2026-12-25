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
# package org.allbinary.graphics.opengles

defmodule OpenGLCapabilities do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initCapabilities), do: GL10
  def jparam_type(:jm_isExtension), do: OpenGLFeature
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(OpenGLCapabilities.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :CUSTOM_GL_SURFACE_VIEW, false)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :initialized, false)
    JR.put(this, :glVersionString, nil)
    JR.put(this, :glShaderVersionString, nil)
    JR.put(this, :shaderVersion, 0)
    JR.put(this, :glRenderer, nil)
    JR.put(this, :glVendor, nil)
    JR.put(this, :glExtensions, nil)
    JR.put(this, :possiblyAccelerated, false)
    JR.put(this, :acceleratedString, nil)
    JR.put(this, :maxTextureSize, 0)
    JR.put(this, :VERSION_1_0, nil)
    JR.put(this, :VERSION_1_1, nil)
    JR.put(this, :VERSION_2_0, nil)
    JR.put(this, :VERSION_3_0, nil)
    JR.put(this, :VERSION_3_1, nil)
    JR.put(this, :VERSION_3_2, nil)
    JR.put(this, :VERSION_HIGHER_THAN_EXISTS, nil)
    JR.put(this, :VERSION_UNK, nil)
    JR.put(this, :GL_EXT_GPU_SHADER_100, nil)
    JR.put(this, :GL_EXT_GPU_SHADER4, nil)
    JR.put(this, :glVersion, nil)
    JR.put(this, :glInstanceVersion, nil)
    JR.put(this, :glExtensionDrawTexture, false)
    JR.put(this, :glThreedDrawTexture, false)
    JR.put(this, :glExtensionGPUShader4, false)
    JR.put(this, :glExtensionGPUShader100, false)
    JR.put(this, :vertexBufferObjectSupport, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :CUSTOM_GL_SURFACE_VIEW, true)
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.put(this, :initialized, false)
        JR.rput(this, :glVersionString, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :glShaderVersionString, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.put(this, :shaderVersion, 0)
        JR.rput(this, :glRenderer, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :glVendor, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :glExtensions, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        
        JR.rput(this, :acceleratedString, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.put(this, :maxTextureSize, 64)
        JR.rput(this, :VERSION_1_0, "1.0")
        JR.rput(this, :VERSION_1_1, "1.1")
        JR.rput(this, :VERSION_2_0, "2.0")
        JR.rput(this, :VERSION_3_0, "3.0")
        JR.rput(this, :VERSION_3_1, "3.1")
        JR.rput(this, :VERSION_3_2, "3.2")
        JR.rput(this, :VERSION_HIGHER_THAN_EXISTS, "999.999")
        JR.rput(this, :VERSION_UNK, "Unk")
        JR.rput(this, :GL_EXT_GPU_SHADER_100, "GL_ARB_shading_language_100")
        JR.rput(this, :GL_EXT_GPU_SHADER4, "GL_EXT_gpu_shader4")
        JR.rput(this, :glVersion, JR.get(this, :glVersionString))
        JR.rput(this, :glInstanceVersion, JR.get(this, :VERSION_UNK))
        
        
        
        
        
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    OpenGLCapabilities.jstatic_instance()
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
        nil
    end)
  end


  def jm_isInitialized(this) do
    _ = this
    JR.get(this, :initialized)
  end


  def jm_requireInitialization(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_initCapabilities(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_METHOD_NAME = "initGLCapabilities"
        try do
            l_features = Features.jm_getInstance()
            l_openGLFeatureFactory = OpenGLFeatureFactory.jm_getInstance()
            l_openGLImageSpecificFactory = OpenGLImageSpecificFactory.jm_getInstance()
            l_stringBuffer = StringMaker.jnew()
            JR.rput(this, :glVersionString, JR.call(p_gl, :jm_glGetString, [GL10.jstatic_GL_VERSION()]))
            l_GL_SHADING_LANGUAGE_VERSION = JR.int32(0x8b8c)
            l_fixedES = ((JR.get(this, :glVersionString) != nil) && (((String.starts_with?(JR.get(this, :glVersionString), "OpenGL ES-CM 1.") || String.starts_with?(JR.get(this, :glVersionString), "OpenGL ES-CL 1.")) || String.starts_with?(JR.get(this, :glVersionString), "OpenGL ES 1."))))
            JR.rput(this, :glShaderVersionString, (if l_fixedES, do: nil, else: JR.call(p_gl, :jm_glGetString, [l_GL_SHADING_LANGUAGE_VERSION])))
            if (JR.get(this, :glShaderVersionString) == nil) do
                JR.rput(this, :glShaderVersionString, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
            end
            try do
                if ((JR.get(this, :glShaderVersionString) != nil) && (JR.index_of(JR.get(this, :glShaderVersionString), ?.) >= 0)) do
                    l_startIndex = JR.call(JR.get(this, :glShaderVersionString), :jm_lastIndexOf, [?\s])
                    if (l_startIndex >= 0) do
                        JR.rput(this, :glShaderVersionString, JR.substring(JR.get(this, :glShaderVersionString), JR.int32(l_startIndex + 1)))
                    end
                    JR.put(this, :shaderVersion, JR.parse_integer(JR.call(JR.get(this, :glShaderVersionString), :jm_replace, [JR.get(CommonSeps.jm_getInstance(), :PERIOD), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]), 10, 32))
                end
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, l_METHOD_NAME, JR.lget(f, :e)])
                        true -> throw({:jexception, jexception})
                    end
            end
            JR.rput(this, :glRenderer, JR.call(p_gl, :jm_glGetString, [GL10.jstatic_GL_RENDERER()]))
            JR.rput(this, :glVendor, JR.call(p_gl, :jm_glGetString, [GL10.jstatic_GL_VENDOR()]))
            JR.rput(this, :glExtensions, JR.call(p_gl, :jm_glGetString, [GL10.jstatic_GL_EXTENSIONS()]))
            if (JR.index_of(JR.get(this, :glExtensions), JR.get(this, :GL_EXT_GPU_SHADER_100)) >= 0) do
                JR.put(this, :glExtensionGPUShader100, true)
            else
                JR.put(this, :glExtensionGPUShader100, false)
            end
            if (JR.index_of(JR.get(this, :glExtensions), JR.get(this, :GL_EXT_GPU_SHADER4)) >= 0) do
                JR.put(this, :glExtensionGPUShader4, true)
            else
                JR.put(this, :glExtensionGPUShader4, false)
            end
            if (JR.get(this, :glRenderer) == nil) do
                JR.rput(this, :glRenderer, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
            end
            if (JR.index_of(String.downcase(JR.get(this, :glRenderer)), "pixelflinger") >= 0) do
                JR.rput(this, :acceleratedString, "Probably Not for " <> JR.str(JR.get(this, :glRenderer)))
                JR.put(this, :possiblyAccelerated, false)
            else
                JR.rput(this, :acceleratedString, "Probably for " <> JR.str(JR.get(this, :glRenderer)))
                JR.put(this, :possiblyAccelerated, true)
            end
            JR.put(this, :glExtensionDrawTexture, false)
            if (JR.get(this, :glVersionString) == nil) do
                JR.rput(this, :glVersionString, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
                JR.rput(this, :glVersion, JR.get(this, :VERSION_UNK))
            else
                if (JR.index_of(JR.get(this, :glVersionString), " 1.0") >= 0) do
                JR.rput(this, :glVersion, JR.get(this, :VERSION_1_0))
            else
                if (JR.index_of(JR.get(this, :glVersionString), " 1.1") >= 0) do
                JR.rput(this, :glVersion, JR.get(this, :VERSION_1_1))
            else
                if String.starts_with?(JR.get(this, :glVersionString), "OpenGL ES 2.0") do
                JR.rput(this, :glVersion, JR.get(this, :VERSION_2_0))
            else
                if String.starts_with?(JR.get(this, :glVersionString), "OpenGL ES 3.0") do
                JR.rput(this, :glVersion, JR.get(this, :VERSION_3_0))
            else
                if String.starts_with?(JR.get(this, :glVersionString), "OpenGL ES 3.1") do
                JR.rput(this, :glVersion, JR.get(this, :VERSION_3_1))
            else
                if String.starts_with?(JR.get(this, :glVersionString), "OpenGL ES 3.2") do
                JR.rput(this, :glVersion, JR.get(this, :VERSION_3_2))
            else
                JR.rput(this, :glVersion, JR.get(this, :VERSION_UNK))
            end
            end
            end
            end
            end
            end
            end
            if JR.instance_of(p_gl, GL11) do
                JR.rput(this, :glInstanceVersion, JR.get(this, :VERSION_1_1))
            else
                if JR.instance_of(p_gl, GL10) do
                JR.rput(this, :glInstanceVersion, JR.get(this, :VERSION_1_0))
            end
            end
            if (JR.get(this, :glVendor) == nil) do
                JR.rput(this, :glVendor, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
            end
            if (JR.get(this, :glExtensions) == nil) do
                JR.rput(this, :glExtensions, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
            end
            if JR.get(this, :possiblyAccelerated) do
                PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["VBO:?"]), :jm_appendboolean, [((JR.get(this, :glInstanceVersion) == JR.get(this, :VERSION_1_1)))]), :jm_append, ["||"]), :jm_appendboolean, [__MODULE__.jm_isExtension(this, JR.get(l_openGLFeatureFactory, :OPENGL_VERTEX_BUFFER_OBJECT))]), :jm_toString, []), this, l_METHOD_NAME)
                if (((JR.get(this, :glInstanceVersion) == JR.get(this, :VERSION_1_1)) || __MODULE__.jm_isExtension(this, JR.get(l_openGLFeatureFactory, :OPENGL_VERTEX_BUFFER_OBJECT)))) do
                    if AndroidUtil.jm_isAndroid() do
                        PreLogUtil.jm_put("VBO implementation was detected, but disabled by default for Android", this, l_METHOD_NAME)
                    else
                        PreLogUtil.jm_put("VBO implementation was detected, but disabled for now", this, l_METHOD_NAME)
                    end
                end
            end
            l_stringUtil = StringUtil.jm_getInstance()
            if JR.call(l_features, :jm_isDefault, [JR.get(l_openGLFeatureFactory, :OPENGL_AUTO_SELECT)]) do
                if JR.get(this, :vertexBufferObjectSupport) do
                    JR.call(l_openGLImageSpecificFactory, :jm_setImageFactory, [OpenGLESGL11VBOImageFactory.jnew()])
                else
                    JR.call(l_stringBuffer, :jm_append, ["OpenGL is on but "])
                    JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.get(l_openGLFeatureFactory, :OPENGL_DRAW_TEXTURE)])])
                    JR.call(l_stringBuffer, :jm_append, [" was not available"])
                    PreLogUtil.jm_put(JR.call(l_stringBuffer, :jm_toString, []), this, l_METHOD_NAME)
                    JR.call(l_openGLImageSpecificFactory, :jm_setImageFactory, [OpenGLESGL10ImageFactory.jnew()])
                end
            else
                JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.get(l_openGLFeatureFactory, :OPENGL_AUTO_SELECT)])])
                JR.call(l_stringBuffer, :jm_append, [" is not on"])
                PreLogUtil.jm_put(JR.call(l_stringBuffer, :jm_toString, []), this, l_METHOD_NAME)
                JR.call(l_openGLImageSpecificFactory, :jm_setImageFactory, [OpenGLESGL10ImageFactory.jnew()])
            end
            l_maxTextureSizeArray = JR.anew(1, 0, "I")
            JR.call(p_gl, :jm_glGetIntegerv, [GL10.jstatic_GL_MAX_TEXTURE_SIZE(), l_maxTextureSizeArray, 0])
            JR.put(this, :maxTextureSize, JR.aget(l_maxTextureSizeArray, 0))
            JR.put(this, :initialized, true)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, l_METHOD_NAME, JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isExtension(this, p_gameFeature) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_index = JR.index_of(JR.get(this, :glExtensions), JR.call(p_gameFeature, :jm_getName, []))
        if (l_index >= 0) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_isGlExtensionDrawTexture(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_requireInitialization(this)
        throw({:jreturn, JR.get(this, :glExtensionDrawTexture)})
    end)
  end


  def jm_isGlExtensionGPUShader100(this) do
    _ = this
    JR.get(this, :glExtensionGPUShader100)
  end


  def jm_isGlExtensionGPUShader4(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_requireInitialization(this)
        throw({:jreturn, JR.get(this, :glExtensionGPUShader4)})
    end)
  end


  def jm_getGlVersion(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_requireInitialization(this)
        throw({:jreturn, JR.get(this, :glVersion)})
    end)
  end


  def jm_getGlVersionString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_requireInitialization(this)
        throw({:jreturn, JR.get(this, :glVersionString)})
    end)
  end


  def jm_getGlShaderVersion(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_requireInitialization(this)
        throw({:jreturn, JR.get(this, :glShaderVersionString)})
    end)
  end


  def jm_isGlThreedDrawTexture(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_requireInitialization(this)
        throw({:jreturn, JR.get(this, :glThreedDrawTexture)})
    end)
  end


  def jm_getGlRenderer(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_requireInitialization(this)
        throw({:jreturn, JR.get(this, :glRenderer)})
    end)
  end


  def jm_isVertexBufferObjectSupport(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_requireInitialization(this)
        throw({:jreturn, JR.get(this, :vertexBufferObjectSupport)})
    end)
  end


  def jm_isTextureSizeValid(this, p_widthAndHeight) when is_integer(p_widthAndHeight) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_requireInitialization(this)
        if (JR.get(this, :maxTextureSize) >= p_widthAndHeight) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_commonSeps = CommonSeps.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["GL_VERSION: "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :glVersionString)])
        JR.call(l_stringBuffer, :jm_append, [" GL_SHADING_LANGUAGE_VERSION: "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :glShaderVersionString)])
        JR.call(l_stringBuffer, :jm_append, [" GL_RENDERER: "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :glRenderer)])
        JR.call(l_stringBuffer, :jm_append, [" GL_VENDOR: "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :glVendor)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, [" Is Accelerated: "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :acceleratedString)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, [" VBO Support: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isVertexBufferObjectSupport, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, [" Max Texture Size: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :maxTextureSize)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
        JR.call(l_stringBuffer, :jm_append, [" GL_EXTENSIONS: "])
        try do
            l_tokenizer = Tokenizer.jnew(JR.get(l_commonSeps, :SPACE))
            l_list = JR.call(l_tokenizer, :jm_getTokensFromString, [JR.get(this, :glExtensions), BasicArrayListD.jnew()])
            l_size = JR.call(l_list, :jm_size, [])
            (jloop_n80811 = fn jloop_n80811, l_index ->
              if (l_index < l_size) do
                JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.aget(JR.get(l_list, :objectArray), l_index)])])
                jloop_n80811.(jloop_n80811, JR.int32(l_index + 1))
              end
            end
            jloop_n80811.(jloop_n80811, 0))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            PreLogUtil.jm_putOE(JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :TOSTRING), JR.lget(f, :e))
                    true -> throw({:jexception, jexception})
                end
        end
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


