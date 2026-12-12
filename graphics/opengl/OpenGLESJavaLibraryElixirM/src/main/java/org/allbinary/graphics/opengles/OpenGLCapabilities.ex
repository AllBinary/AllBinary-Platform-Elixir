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

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initCapabilities), do: GL10
  def jparam_type(:jm_isExtension), do: OpenGLFeature
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> OpenGLCapabilities.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :CUSTOM_GL_SURFACE_VIEW, true)
        JR.put(this, :stringUtil, StringUtil.jm_getInstance())
        JR.put(this, :initialized, false)
        JR.put(this, :glVersionString, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.put(this, :glShaderVersionString, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.put(this, :shaderVersion, 0)
        JR.put(this, :glRenderer, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.put(this, :glVendor, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.put(this, :glExtensions, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        
        JR.put(this, :acceleratedString, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.put(this, :maxTextureSize, 64)
        JR.put(this, :VERSION_1_0, "1.0")
        JR.put(this, :VERSION_1_1, "1.1")
        JR.put(this, :VERSION_2_0, "2.0")
        JR.put(this, :VERSION_3_0, "3.0")
        JR.put(this, :VERSION_3_1, "3.1")
        JR.put(this, :VERSION_3_2, "3.2")
        JR.put(this, :VERSION_HIGHER_THAN_EXISTS, "999.999")
        JR.put(this, :VERSION_UNK, "Unk")
        JR.put(this, :GL_EXT_GPU_SHADER_100, "GL_ARB_shading_language_100")
        JR.put(this, :GL_EXT_GPU_SHADER4, "GL_EXT_gpu_shader4")
        JR.put(this, :glVersion, JR.get(this, :glVersionString))
        JR.put(this, :glInstanceVersion, JR.get(this, :VERSION_UNK))
        
        
        
        
        
    nil
  end


  def jm_getInstance() do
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
            JR.put(this, :glVersionString, JR.call(p_gl, :jm_glGetString, [GL10.jstatic_GL_VERSION()]))
            l_GL_SHADING_LANGUAGE_VERSION = JR.int32(0x8b8c)
            JR.put(this, :glShaderVersionString, JR.call(p_gl, :jm_glGetString, [l_GL_SHADING_LANGUAGE_VERSION]))
            if (JR.get(this, :glShaderVersionString) == nil) do
                JR.put(this, :glShaderVersionString, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
            end
            try do
                if ((JR.get(this, :glShaderVersionString) != nil) && (JR.index_of(JR.get(this, :glShaderVersionString), ?.) >= 0)) do
                    l_startIndex = JR.call(JR.get(this, :glShaderVersionString), :jm_lastIndexOf, [?\s])
                    if (l_startIndex >= 0) do
                        JR.put(this, :glShaderVersionString, JR.substring(JR.get(this, :glShaderVersionString), JR.int32(l_startIndex + 1)))
                    end
                    JR.put(this, :shaderVersion, JR.parse_integer(JR.call(JR.get(this, :glShaderVersionString), :jm_replace, [JR.get(CommonSeps.jm_getInstance(), :PERIOD), JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]), 10, 32))
                end
            catch
                {:jexception, jexception} ->
                    JR.lset(f, :e, jexception)
                JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, l_METHOD_NAME, JR.lget(f, :e)])
            end
            JR.put(this, :glRenderer, JR.call(p_gl, :jm_glGetString, [GL10.jstatic_GL_RENDERER()]))
            JR.put(this, :glVendor, JR.call(p_gl, :jm_glGetString, [GL10.jstatic_GL_VENDOR()]))
            JR.put(this, :glExtensions, JR.call(p_gl, :jm_glGetString, [GL10.jstatic_GL_EXTENSIONS()]))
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
                JR.put(this, :glRenderer, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
            end
            if (JR.index_of(String.downcase(JR.get(this, :glRenderer)), "pixelflinger") >= 0) do
                JR.put(this, :acceleratedString, "Probably Not for " <> JR.get(this, :glRenderer))
                JR.put(this, :possiblyAccelerated, false)
            else
                JR.put(this, :acceleratedString, "Probably for " <> JR.get(this, :glRenderer))
                JR.put(this, :possiblyAccelerated, true)
            end
            JR.put(this, :glExtensionDrawTexture, false)
            if (JR.get(this, :glVersionString) == nil) do
                JR.put(this, :glVersionString, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
                JR.put(this, :glVersion, JR.get(this, :VERSION_UNK))
            else
                if (JR.index_of(JR.get(this, :glVersionString), " 1.0") >= 0) do
                JR.put(this, :glVersion, JR.get(this, :VERSION_1_0))
            else
                if (JR.index_of(JR.get(this, :glVersionString), " 1.1") >= 0) do
                JR.put(this, :glVersion, JR.get(this, :VERSION_1_1))
            else
                JR.put(this, :glVersion, JR.get(this, :VERSION_UNK))
            end
            end
            end
            if JR.instance_of(p_gl, GL11) do
                JR.put(this, :glInstanceVersion, JR.get(this, :VERSION_1_1))
            else
                if JR.instance_of(p_gl, GL10) do
                JR.put(this, :glInstanceVersion, JR.get(this, :VERSION_1_0))
            end
            end
            if (JR.get(this, :glVendor) == nil) do
                JR.put(this, :glVendor, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
            end
            if (JR.get(this, :glExtensions) == nil) do
                JR.put(this, :glExtensions, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
            end
            if JR.get(this, :possiblyAccelerated) do
                PreLogUtil.jm_put(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["VBO:?"]), :jm_appendboolean, [((JR.get(this, :glInstanceVersion) == JR.get(this, :VERSION_1_1)))]), :jm_append, ["||"]), :jm_appendboolean, [JR.call(this, :jm_isExtension, [JR.get(l_openGLFeatureFactory, :OPENGL_VERTEX_BUFFER_OBJECT)])]), :jm_toString, []), this, l_METHOD_NAME)
                if (((JR.get(this, :glInstanceVersion) == JR.get(this, :VERSION_1_1)) || JR.call(this, :jm_isExtension, [JR.get(l_openGLFeatureFactory, :OPENGL_VERTEX_BUFFER_OBJECT)]))) do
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
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, l_METHOD_NAME, JR.lget(f, :e)])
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
        JR.call(this, :jm_requireInitialization, [])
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
        JR.call(this, :jm_requireInitialization, [])
        throw({:jreturn, JR.get(this, :glExtensionGPUShader4)})
    end)
  end


  def jm_getGlVersion(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_requireInitialization, [])
        throw({:jreturn, JR.get(this, :glVersion)})
    end)
  end


  def jm_getGlVersionString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_requireInitialization, [])
        throw({:jreturn, JR.get(this, :glVersionString)})
    end)
  end


  def jm_getGlShaderVersion(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_requireInitialization, [])
        throw({:jreturn, JR.get(this, :glShaderVersionString)})
    end)
  end


  def jm_isGlThreedDrawTexture(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_requireInitialization, [])
        throw({:jreturn, JR.get(this, :glThreedDrawTexture)})
    end)
  end


  def jm_getGlRenderer(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_requireInitialization, [])
        throw({:jreturn, JR.get(this, :glRenderer)})
    end)
  end


  def jm_isVertexBufferObjectSupport(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_requireInitialization, [])
        throw({:jreturn, JR.get(this, :vertexBufferObjectSupport)})
    end)
  end


  def jm_isTextureSizeValid(this, p_widthAndHeight) when is_integer(p_widthAndHeight) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_requireInitialization, [])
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
            (jloop_n72481 = fn jloop_n72481, l_index ->
              if (l_index < l_size) do
                JR.call(l_stringBuffer, :jm_append, [JR.get(l_commonSeps, :NEW_LINE)])
                JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.aget(JR.get(l_list, :objectArray), l_index)])])
                jloop_n72481.(jloop_n72481, JR.int32(l_index + 1))
              end
            end
            jloop_n72481.(jloop_n72481, 0))
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            PreLogUtil.jm_putOE(JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :TOSTRING), JR.lget(f, :e))
        end
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


