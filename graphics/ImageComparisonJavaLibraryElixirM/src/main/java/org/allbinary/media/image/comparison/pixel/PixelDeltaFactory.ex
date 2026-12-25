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
# package org.allbinary.media.image.comparison.pixel

defmodule PixelDeltaFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_cacheInterface(), do: JR.static_get(__MODULE__, :cacheInterface, fn -> nil end)
  def jstatic_set_cacheInterface(value), do: JR.static_put(__MODULE__, :cacheInterface, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :logUtil, LogUtil.jm_getInstance())
        JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
        JR.lset(f, :STATIC_BLOCK, "Static Block")
        JR.lset(f, :instance, "PixelDeltaFactory")
        try do
            JR.call(JR.lget(f, :logUtil), :jm_putF, [JR.get(JR.lget(f, :commonStrings), :START), JR.lget(f, :instance), JR.lget(f, :STATIC_BLOCK)])
            PixelDeltaFactory.jstatic_set_cacheInterface(CacheInterfaceFactory.jm_getInstance(JR.get(CacheTypeFactory.jm_getInstance(), :CACHE), JR.get(CachePolicyFactory.jm_getInstance(), :THIRTY_MINUTES_TEN_THOUSAND_MAX)))
            JR.call(JR.lget(f, :logUtil), :jm_putF, [JR.get(JR.lget(f, :commonStrings), :END), JR.lget(f, :instance), JR.lget(f, :STATIC_BLOCK)])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.lget(f, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), JR.lget(f, :instance), JR.lget(f, :STATIC_BLOCK), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_getInstance(p_x, p_y, p_rgb1, p_rgb2) when is_integer(p_x) and is_integer(p_y) and is_integer(p_rgb1) and is_integer(p_rgb2) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        l_point = JR.call(PointFactory.jm_getInstance(), :jm_createXY, [p_x, p_y])
        l_colorDelta = ColorDeltaFactory.jm_getInstance(p_rgb1, p_rgb2)
        JR.lset(f, :pixelDelta, JR.call(PixelDeltaFactory.jstatic_cacheInterface(), :jm_get, [PixelDelta.jm_getKey(l_point, l_colorDelta)]))
        if (JR.lget(f, :pixelDelta) == nil) do
            JR.lset(f, :pixelDelta, PixelDelta.jnew(l_point, l_colorDelta))
        end
        throw({:jreturn, JR.lget(f, :pixelDelta)})
    end)
  end
end


