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

defmodule ImageCacheBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getImage), do: JObject
  def jparam_type(:jm_getWithKey), do: JObject
  def jparam_type(:jm_init), do: MidpImage
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :imageFactory, nil)
    JR.put(this, :hashtable, nil)
    JR.put(this, :SIZE, 0)
    JR.put(this, :widths, nil)
    JR.put(this, :heights, nil)
    JR.put(this, :listOfList, nil)
    JR.put(this, :availableListOfList, nil)
    JR.put(this, :volume, 0)
    JR.put(this, :nextIndex, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :imageFactory, ImageFactory.jm_getInstance())
        JR.rput(this, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        JR.put(this, :SIZE, 128)
        JR.rput(this, :widths, JR.anew(JR.get(this, :SIZE), 0, "I"))
        JR.rput(this, :heights, JR.anew(JR.get(this, :SIZE), 0, "I"))
        JR.rput(this, :listOfList, JR.anew(JR.get(this, :SIZE), nil))
        JR.rput(this, :availableListOfList, JR.anew(JR.get(this, :SIZE), nil))
        JR.put(this, :volume, 0)
        JR.put(this, :nextIndex, 0)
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
        (jloop_n71673 = fn jloop_n71673, l_index ->
          if (l_index >= 0) do
            JR.aset(JR.get(this, :listOfList), l_index, BasicArrayListD.jnew())
            jloop_n71673.(jloop_n71673, JR.int32(l_index - 1))
          end
        end
        jloop_n71673.(jloop_n71673, JR.int32(JR.alength(JR.get(this, :listOfList)) - 1)))
        (jloop_n71815 = fn jloop_n71815, l_index ->
          if (l_index >= 0) do
            JR.aset(JR.get(this, :availableListOfList), l_index, BasicArrayListD.jnew())
            jloop_n71815.(jloop_n71815, JR.int32(l_index - 1))
          end
        end
        jloop_n71815.(jloop_n71815, JR.int32(JR.alength(JR.get(this, :availableListOfList)) - 1)))
    end)
  end


  def jm_getImage(this, p_resourceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_imageCanBeNull = JR.call(JR.get(this, :hashtable), :jm_get, [p_resourceId])
        if (l_imageCanBeNull == nil) do
            throw({:jreturn, NullImage.jstatic_NULL_IMAGE()})
        end
        throw({:jreturn, l_imageCanBeNull})
    end)
  end


  def jm_releaseAll(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n72173 = fn jloop_n72173, l_index ->
          if (l_index >= 0) do
            JR.call(JR.aget(JR.get(this, :availableListOfList), l_index), :jm_clear, [])
            JR.call(JR.aget(JR.get(this, :availableListOfList), l_index), :jm_addAllList, [JR.aget(JR.get(this, :listOfList), l_index)])
            jloop_n72173.(jloop_n72173, JR.int32(l_index - 1))
          end
        end
        jloop_n72173.(jloop_n72173, JR.int32(JR.alength(JR.get(this, :listOfList)) - 1)))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["ImageCache: "]), :jm_append, [JR.call(this, :jm_toString, [])]), :jm_toString, []), this, "releaseAll"])
    end)
  end


  def jm_getIndexWH(this, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :foundIndex, -1)
        l_size = JR.alength(JR.get(this, :widths))
        (jloop_n72552 = fn jloop_n72552, l_index ->
          if (l_index < l_size) do
            if ((JR.aget(JR.get(this, :widths), l_index) == p_width) && (JR.aget(JR.get(this, :heights), l_index) == p_height)) do
                JR.lset(f, :foundIndex, l_index)
                throw({:jreturn, JR.lget(f, :foundIndex)})
            end
            jloop_n72552.(jloop_n72552, JR.int32(l_index + 1))
          end
        end
        jloop_n72552.(jloop_n72552, 0))
        throw({:jreturn, JR.lget(f, :foundIndex)})
    end)
  end


  def jm_getFromAvailable(this, p_foundIndex, p_width, p_height) when is_integer(p_foundIndex) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_foundIndex != -1) do
            if (JR.call(JR.aget(JR.get(this, :availableListOfList), p_foundIndex), :jm_size, []) > 0) do
                l_list = JR.aget(JR.get(this, :availableListOfList), p_foundIndex)
                throw({:jreturn, JR.call(l_list, :jm_removeAt, [JR.int32(JR.call(l_list, :jm_size, []) - 1)])})
            end
        end
        throw({:jreturn, NullImage.jstatic_NULL_IMAGE()})
    end)
  end


  def jm_get(this, p_caller, p_width, p_height) when (is_binary(p_caller) or is_nil(p_caller)) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getWithKey(this, p_key) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_createImage(this, p_caller, p_width, p_height) when (is_binary(p_caller) or is_nil(p_caller)) and is_integer(p_width) and is_integer(p_height) do
    _ = this
    JR.call(JR.get(this, :imageFactory), :jm_createImage, [p_caller, p_width, p_height])
  end


  def jm_createImageFromInputStream(this, p_key, p_inputStream) do
    _ = this
    JR.call(JR.get(this, :imageFactory), :jm_createImageFromInputStream, [p_key, p_inputStream])
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        (jloop_n73699 = fn jloop_n73699, l_index ->
          if (l_index >= 0) do
            l_width = JR.aget(JR.get(this, :widths), l_index)
            l_height = JR.aget(JR.get(this, :heights), l_index)
            l_total = JR.call(JR.aget(JR.get(this, :listOfList), l_index), :jm_size, [])
            l_totalAvailable = JR.call(JR.aget(JR.get(this, :availableListOfList), l_index), :jm_size, [])
            JR.call(l_stringBuffer, :jm_append, [" w: "])
            JR.call(l_stringBuffer, :jm_appendint, [l_width])
            JR.call(l_stringBuffer, :jm_append, [" h: "])
            JR.call(l_stringBuffer, :jm_appendint, [l_height])
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonLabels.jm_getInstance(), :TOTAL_LABEL)])
            JR.call(l_stringBuffer, :jm_appendint, [l_total])
            JR.call(l_stringBuffer, :jm_append, [" available: "])
            JR.call(l_stringBuffer, :jm_appendint, [l_totalAvailable])
            jloop_n73699.(jloop_n73699, JR.int32(l_index - 1))
          end
        end
        jloop_n73699.(jloop_n73699, JR.int32(JR.get(this, :nextIndex) - 1)))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getHashtableP(this) do
    _ = this
    JR.get(this, :hashtable)
  end


  def jm_init(this, p_image) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_initProgress(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


