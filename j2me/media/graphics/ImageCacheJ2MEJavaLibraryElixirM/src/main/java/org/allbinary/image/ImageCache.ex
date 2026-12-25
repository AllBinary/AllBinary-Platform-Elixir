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
  def jparam_type(:jm_getIndex), do: JObject
  def jparam_type(:jm_getWithKey), do: JObject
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
    JR.put(this, :commonStrings, nil)
    JR.put(this, :tsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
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


  def jm_addListener(this, p_renderer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getIndex(this, p_key) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gdResources = GDResources.jm_getInstance()
        l_resourceStringArray = JR.get(l_gdResources, :resourceStringArray)
        l_size = JR.alength(l_resourceStringArray)
        (jloop_n72672 = fn jloop_n72672, l_index ->
          if (l_index < l_size) do
            if (JR.aget(l_resourceStringArray, l_index) == p_key) do
                throw({:jreturn, l_index})
            end
            jloop_n72672.(jloop_n72672, JR.int32(l_index + 1))
          end
        end
        jloop_n72672.(jloop_n72672, 0))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["unable to find key: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_key])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :RUN)])
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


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
            l_widths = JR.get(this, :widths)
            if (JR.get(this, :nextIndex) > JR.int32(JR.alength(l_widths) - 1)) do
                if (JR.lget(f, :foundIndex) == -1) do
                    JR.lset(f, :foundIndex, JR.get(this, :nextIndex))
                    JR.aset(l_widths, JR.get(this, :nextIndex), p_width)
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
            l_resourceUtil = ResourceUtil.jm_getInstance()
            l_resourceInputStream = JR.call(l_resourceUtil, :jm_getResourceAsStream, [p_key])
            if (l_resourceInputStream == nil) do
                throw({:jexception, JR.exception("RuntimeException", JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Image resource is not available for key: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_key])]), :jm_toString, []))})
            end
            try do
                JR.lset(f, :image, JR.call(this, :jm_createImageFromInputStream, [p_key, l_resourceInputStream]))
            catch
                jkind, jreason ->
                    jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                    cond do
                        JR.exception_is(jexception, "Exception", J.Exception) ->
                            JR.lset(f, :e, jexception)
                JR.call(JR.get(this, :logUtil), :jm_put, ["Exception: Trying Again After GC", this, JR.get(JR.get(this, :commonStrings), :GET), JR.lget(f, :e)])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["InputStream: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [l_resourceInputStream])]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :GET)])
                JR.call(JR.get(this, :tsUtil), :jm_gc, [])
                JR.call(JR.get(this, :tsUtil), :jm_gc, [])
                JR.call(JR.get(this, :logUtil), :jm_putF, [Memory.jm_getInfo(), this, JR.get(JR.get(this, :commonStrings), :GET)])
                J.Thread.jm_sleep(100)
                JR.lset(f, :image, JR.call(this, :jm_createImageFromInputStream, [p_key, l_resourceInputStream]))
                        true -> throw({:jexception, jexception})
                    end
            end
            if J2MEUtil.jm_isHTML() do
                nil
            else
                JR.call(l_resourceInputStream, :jm_close, [])
            end
            JR.call(JR.get(this, :hashtable), :jm_put, [p_key, JR.lget(f, :image)])
        end
        throw({:jreturn, JR.lget(f, :image)})
    end)
  end


  def jm_loadImageForAnimation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_progressEnded(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_runTask(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isLazy(this) do
    _ = this
    false
  end
end


