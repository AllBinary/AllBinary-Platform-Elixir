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
# package org.allbinary.business.advertisement

defmodule Advertisements do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addPage), do: AdvertisementProcessorInterface
  def jparam_type(:jm_addBanner), do: AdvertisementProcessorInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :bannerList, nil)
    JR.put(this, :pageList, nil)
    JR.put(this, :myRandomFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :bannerList, BasicArrayListD.jnew())
        JR.rput(this, :pageList, BasicArrayListD.jnew())
        JR.rput(this, :myRandomFactory, MyRandomFactory.jm_getInstance())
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


  def jm_addPage(this, p_advertisementProcessorInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :pageList), :jm_contains, [p_advertisementProcessorInterface]) do
            JR.call(JR.get(this, :pageList), :jm_add, [p_advertisementProcessorInterface])
        end
    end)
  end


  def jm_startRandomPage(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :pageList), :jm_size, [])
        if (l_size > 0) do
            l_random = JR.call(JR.get(this, :myRandomFactory), :jm_getAbsoluteNextInt, [l_size])
            l_advertisementProcessorInterface = JR.aget(JR.get(JR.get(this, :pageList), :objectArray), l_random)
            JR.call(l_advertisementProcessorInterface, :jm_start, [])
        end
    end)
  end


  def jm_processRandomPage(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(LockedUtil.jm_getInstance(), :jm_isLocked, []) do
            l_size = JR.call(JR.get(this, :pageList), :jm_size, [])
            if (l_size > 0) do
                l_random = JR.call(JR.get(this, :myRandomFactory), :jm_getAbsoluteNextInt, [l_size])
                l_advertisementProcessorInterface = JR.aget(JR.get(JR.get(this, :pageList), :objectArray), l_random)
                JR.call(l_advertisementProcessorInterface, :jm_process, [])
            end
        end
    end)
  end


  def jm_stopAllPage(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.call(JR.get(this, :pageList), :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            l_advertisementProcessorInterface = JR.aget(JR.get(JR.get(this, :pageList), :objectArray), JR.lget(f, :index))
            JR.call(l_advertisementProcessorInterface, :jm_stop, [])
        end)
    end)
  end


  def jm_addBanner(this, p_advertisementProcessorInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :bannerList), :jm_contains, [p_advertisementProcessorInterface]) do
            JR.call(JR.get(this, :bannerList), :jm_add, [p_advertisementProcessorInterface])
        end
    end)
  end


  def jm_startAll(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.call(JR.get(this, :bannerList), :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            l_advertisementProcessorInterface = JR.aget(JR.get(JR.get(this, :bannerList), :objectArray), JR.lget(f, :index))
            JR.call(l_advertisementProcessorInterface, :jm_start, [])
        end)
    end)
  end


  def jm_stopAllBanner(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :index, JR.call(JR.get(this, :bannerList), :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            l_advertisementProcessorInterface = JR.aget(JR.get(JR.get(this, :bannerList), :objectArray), JR.lget(f, :index))
            JR.call(l_advertisementProcessorInterface, :jm_stop, [])
        end)
    end)
  end


  def jm_getBanner(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_advertisementProcessorInterface = JR.aget(JR.get(JR.get(this, :bannerList), :objectArray), p_index)
        throw({:jreturn, l_advertisementProcessorInterface})
    end)
  end


  def jm_stopAll(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_stopAllBanner, [])
        JR.call(this, :jm_stopAllPage, [])
    end)
  end
end


