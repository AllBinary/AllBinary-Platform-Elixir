# Generated Code Do Not Modify
# package org.allbinary.util

#This is a very fast and simple resizable list.
defmodule BasicArrayList do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_add), do: JObject
  def jparam_type(:jm_remove), do: JObject
  def jparam_type(:jm_removeAll2), do: BasicArrayList
  def jparam_type(:jm_addAll2), do: BasicArrayList
  def jparam_type(:jm_addAllList), do: BasicArrayList
  def jparam_type(:jm_indexOf), do: JObject
  def jparam_type(:jm_lastIndexOf), do: JObject
  def jparam_type(:jm_contains), do: JObject
  def jparam_type(_), do: nil

def jstatic_SIZE(), do: ", Size: "
  def jstatic_set_SIZE(value), do: JR.static_put(__MODULE__, :SIZE, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :objectArray, nil)
    JR.put(this, :currentIndex, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        
        JR.put(this, :currentIndex, 0)
    nil
  end


  def jnew(p_objectArray) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_objectArray)
    this
  end

  def jinit(this, p_objectArray) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :objectArray, p_objectArray)
    end)
  end


  def jm_addAt(this, p_index, p_element) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_index > JR.get(this, :currentIndex)) || (p_index < 0)) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonLabels.jm_getInstance(), :INDEX_LABEL)])
            JR.call(l_stringBuffer, :jm_appendint, [p_index])
            JR.call(l_stringBuffer, :jm_append, [BasicArrayList.jstatic_SIZE()])
            JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :currentIndex)])
            throw({:jexception, JR.exception("IndexOutOfBoundsException", JR.call(l_stringBuffer, :jm_toString, []))})
        end
        JR.call(this, :jm_ensureCapacity, [JR.int32(JR.get(this, :currentIndex) + 1)])
        JR.arraycopy(JR.get(this, :objectArray), p_index, JR.get(this, :objectArray), JR.int32(p_index + 1), JR.int32(JR.get(this, :currentIndex) - p_index))
        JR.aset(JR.get(this, :objectArray), p_index, p_element)
        JR.postinc(this, :currentIndex, 1, :int32)
    end)
  end


  def jm_add(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_ensureCapacity, [JR.int32(JR.get(this, :currentIndex) + 1)])
        JR.aset(JR.get(this, :objectArray), JR.postinc(this, :currentIndex, 1, :int32), p_anyType)
        throw({:jreturn, true})
    end)
  end


  def jm_removeAt(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_index >= JR.get(this, :currentIndex)) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonLabels.jm_getInstance(), :INDEX_LABEL)])
            JR.call(l_stringBuffer, :jm_appendint, [p_index])
            JR.call(l_stringBuffer, :jm_append, [BasicArrayList.jstatic_SIZE()])
            JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :currentIndex)])
            throw({:jexception, JR.exception("IndexOutOfBoundsException", JR.call(l_stringBuffer, :jm_toString, []))})
        end
        l_oldValue = JR.aget(JR.get(this, :objectArray), p_index)
        l_numMoved = JR.int32(JR.int32(JR.get(this, :currentIndex) - p_index) - 1)
        if (l_numMoved > 0) do
            JR.arraycopy(JR.get(this, :objectArray), JR.int32(p_index + 1), JR.get(this, :objectArray), p_index, l_numMoved)
        end
        JR.aset(JR.get(this, :objectArray), JR.preinc(this, :currentIndex, -1, :int32), nil)
        throw({:jreturn, l_oldValue})
    end)
  end


  def jm_remove(this, p_anyType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (p_anyType == nil) do
            (jloop_n69367 = fn jloop_n69367, l_index ->
              if (l_index < JR.get(this, :currentIndex)) do
                if (JR.aget(JR.get(this, :objectArray), l_index) == nil) do
                    JR.lset(f, :numMoved, JR.int32(JR.int32(JR.get(this, :currentIndex) - l_index) - 1))
                    if (JR.lget(f, :numMoved) > 0) do
                        JR.arraycopy(JR.get(this, :objectArray), JR.int32(l_index + 1), JR.get(this, :objectArray), l_index, JR.lget(f, :numMoved))
                    end
                    JR.aset(JR.get(this, :objectArray), JR.preinc(this, :currentIndex, -1, :int32), nil)
                    throw({:jreturn, true})
                end
                jloop_n69367.(jloop_n69367, JR.int32(l_index + 1))
              end
            end
            jloop_n69367.(jloop_n69367, 0))
        else
            (jloop_n68965 = fn jloop_n68965, l_index ->
              if (l_index < JR.get(this, :currentIndex)) do
                if ((p_anyType == JR.aget(JR.get(this, :objectArray), l_index)) || JR.call(p_anyType, :jm_equals, [JR.aget(JR.get(this, :objectArray), l_index)])) do
                    JR.lset(f, :numMoved, JR.int32(JR.int32(JR.get(this, :currentIndex) - l_index) - 1))
                    if (JR.lget(f, :numMoved) > 0) do
                        JR.arraycopy(JR.get(this, :objectArray), JR.int32(l_index + 1), JR.get(this, :objectArray), l_index, JR.lget(f, :numMoved))
                    end
                    JR.aset(JR.get(this, :objectArray), JR.preinc(this, :currentIndex, -1, :int32), nil)
                    throw({:jreturn, true})
                end
                jloop_n68965.(jloop_n68965, JR.int32(l_index + 1))
              end
            end
            jloop_n68965.(jloop_n68965, 0))
        end
        throw({:jreturn, false})
    end)
  end


  def jm_removeAll2(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :result, true)
        l_size = JR.call(p_list, :jm_size, [])
        (jloop_n69854 = fn jloop_n69854, l_index ->
          if (l_index < l_size) do
            if JR.call(this, :jm_remove, [JR.call(p_list, :jm_get, [l_index])]) do
                nil
            else
                JR.lset(f, :result, false)
            end
            jloop_n69854.(jloop_n69854, JR.int32(l_index + 1))
          end
        end
        jloop_n69854.(jloop_n69854, 0))
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_addAll2(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_ensureCapacity, [JR.add(JR.get(this, :currentIndex), JR.get(p_list, :currentIndex))])
        l_listSize = JR.get(p_list, :currentIndex)
        (jloop_n70169 = fn jloop_n70169, l_index ->
          if (l_index < l_listSize) do
            JR.aset(JR.get(this, :objectArray), JR.postinc(this, :currentIndex, 1, :int32), JR.aget(JR.get(p_list, :objectArray), l_index))
            jloop_n70169.(jloop_n70169, JR.int32(l_index + 1))
          end
        end
        jloop_n70169.(jloop_n70169, 0))
        throw({:jreturn, true})
    end)
  end


  def jm_addAllList(this, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_newObjectArray = JR.call(p_list, :jm_toArray, [])
        throw({:jreturn, JR.call(this, :jm_addAll, [l_newObjectArray])})
    end)
  end


  def jm_addAll(this, p_newObjectArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_numSize = JR.alength(p_newObjectArray)
        JR.call(this, :jm_ensureCapacity, [JR.int32(JR.get(this, :currentIndex) + l_numSize)])
        JR.arraycopy(p_newObjectArray, 0, JR.get(this, :objectArray), JR.get(this, :currentIndex), l_numSize)
        JR.put(this, :currentIndex, JR.int32(JR.get(this, :currentIndex) + l_numSize))
        throw({:jreturn, (l_numSize != 0)})
    end)
  end


  def jm_ensureCapacity(this, p_minSize) when is_integer(p_minSize) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_oldCapacity = JR.alength(JR.get(this, :objectArray))
        if (p_minSize > l_oldCapacity) do
            JR.lset(f, :newCapacity, JR.int32((Bitwise.bsr((JR.int32(l_oldCapacity * 3)), 1)) + 1))
            if (JR.lget(f, :newCapacity) < p_minSize) do
                JR.lset(f, :newCapacity, p_minSize)
            end
            JR.rput(this, :objectArray, JR.call(JR.get(this, :arrayUtil), :jm_copyOf, [JR.get(this, :objectArray), JR.lget(f, :newCapacity)]))
        end
    end)
  end


  def jm_trimToSize(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_oldCapacity = JR.alength(JR.get(this, :objectArray))
        if (JR.get(this, :currentIndex) < l_oldCapacity) do
            JR.rput(this, :objectArray, JR.call(JR.get(this, :arrayUtil), :jm_copyOf, [JR.get(this, :objectArray), JR.get(this, :currentIndex)]))
        end
    end)
  end


  def jm_indexOf(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_anyType == nil) do
            (jloop_n71480 = fn jloop_n71480, l_i ->
              if (l_i < JR.get(this, :currentIndex)) do
                if (JR.aget(JR.get(this, :objectArray), l_i) == nil) do
                    throw({:jreturn, l_i})
                end
                jloop_n71480.(jloop_n71480, JR.int32(l_i + 1))
              end
            end
            jloop_n71480.(jloop_n71480, 0))
        else
            (jloop_n71331 = fn jloop_n71331, l_i ->
              if (l_i < JR.get(this, :currentIndex)) do
                if JR.call(p_anyType, :jm_equals, [JR.aget(JR.get(this, :objectArray), l_i)]) do
                    throw({:jreturn, l_i})
                end
                jloop_n71331.(jloop_n71331, JR.int32(l_i + 1))
              end
            end
            jloop_n71331.(jloop_n71331, 0))
        end
        throw({:jreturn, -1})
    end)
  end


  def jm_lastIndexOf(this, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_anyType == nil) do
            (jloop_n71873 = fn jloop_n71873, l_i ->
              if (l_i >= 0) do
                if (JR.aget(JR.get(this, :objectArray), l_i) == nil) do
                    throw({:jreturn, l_i})
                end
                jloop_n71873.(jloop_n71873, JR.int32(l_i - 1))
              end
            end
            jloop_n71873.(jloop_n71873, JR.int32(JR.get(this, :currentIndex) - 1)))
        else
            (jloop_n71715 = fn jloop_n71715, l_i ->
              if (l_i >= 0) do
                if JR.call(p_anyType, :jm_equals, [JR.aget(JR.get(this, :objectArray), l_i)]) do
                    throw({:jreturn, l_i})
                end
                jloop_n71715.(jloop_n71715, JR.int32(l_i - 1))
              end
            end
            jloop_n71715.(jloop_n71715, JR.int32(JR.get(this, :currentIndex) - 1)))
        end
        throw({:jreturn, -1})
    end)
  end


  def jm_get(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_index >= JR.get(this, :currentIndex)) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonLabels.jm_getInstance(), :INDEX_LABEL)])
            JR.call(l_stringBuffer, :jm_appendint, [p_index])
            JR.call(l_stringBuffer, :jm_append, [BasicArrayList.jstatic_SIZE()])
            JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :currentIndex)])
            throw({:jexception, JR.exception("IndexOutOfBoundsException", JR.call(l_stringBuffer, :jm_toString, []))})
        end
        throw({:jreturn, JR.aget(JR.get(this, :objectArray), p_index)})
    end)
  end


  def jm_set(this, p_index, p_element) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_index >= JR.get(this, :currentIndex)) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonLabels.jm_getInstance(), :INDEX_LABEL)])
            JR.call(l_stringBuffer, :jm_appendint, [p_index])
            JR.call(l_stringBuffer, :jm_append, [BasicArrayList.jstatic_SIZE()])
            JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :currentIndex)])
            throw({:jexception, JR.exception("IndexOutOfBoundsException", JR.call(l_stringBuffer, :jm_toString, []))})
        end
        l_oldValue = JR.aget(JR.get(this, :objectArray), p_index)
        JR.aset(JR.get(this, :objectArray), p_index, p_element)
        throw({:jreturn, l_oldValue})
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n72915 = fn jloop_n72915, l_i ->
          if (l_i < JR.get(this, :currentIndex)) do
            JR.aset(JR.get(this, :objectArray), l_i, nil)
            jloop_n72915.(jloop_n72915, JR.int32(l_i + 1))
          end
        end
        jloop_n72915.(jloop_n72915, 0))
        JR.put(this, :currentIndex, 0)
    end)
  end


  def jm_size(this) do
    _ = this
    JR.get(this, :currentIndex)
  end


  def jm_isEmpty(this) do
    _ = this
    (JR.get(this, :currentIndex) == 0)
  end


  def jm_contains(this, p_anyType) do
    _ = this
    (JR.call(this, :jm_indexOf, [p_anyType]) >= 0)
  end


  def jm_toArray(this) do
    _ = this
    JR.call(JR.get(this, :arrayUtil), :jm_copyOf, [JR.get(this, :objectArray), JR.get(this, :currentIndex)])
  end


  def jm_toArrayType(this, p_objectArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.alength(p_objectArray) < JR.get(this, :currentIndex)) do
            throw({:jreturn, JR.call(JR.get(this, :arrayUtil), :jm_copyOfType, [JR.get(this, :objectArray), JR.get(this, :currentIndex), JR.class_name(p_objectArray)])})
        end
        JR.arraycopy(JR.get(this, :objectArray), 0, p_objectArray, 0, JR.get(this, :currentIndex))
        if (JR.alength(p_objectArray) > JR.get(this, :currentIndex)) do
            JR.aset(p_objectArray, JR.get(this, :currentIndex), nil)
        end
        throw({:jreturn, p_objectArray})
    end)
  end


  def jm_clone(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.call(this, :jm_size, [])
        l_list = BasicArrayListS.jnew(l_size)
        JR.lset(f, :anyType, nil)
        (jloop_n73854 = fn jloop_n73854, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :anyType, JR.aget(JR.get(this, :objectArray), l_index))
            JR.call(l_list, :jm_add, [JR.lget(f, :anyType)])
            jloop_n73854.(jloop_n73854, JR.int32(l_index + 1))
          end
        end
        jloop_n73854.(jloop_n73854, 0))
        throw({:jreturn, l_list})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_COMMA_SEP = JR.get(CommonSeps.jm_getInstance(), :COMMA_SEP)
        l_stringBuffer = StringMaker.jnew()
        (jloop_n74156 = fn jloop_n74156, l_index ->
          if (l_index < JR.get(this, :currentIndex)) do
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.aget(JR.get(this, :objectArray), l_index), :jm_toString, [])])
            JR.call(l_stringBuffer, :jm_append, [l_COMMA_SEP])
            jloop_n74156.(jloop_n74156, JR.int32(l_index + 1))
          end
        end
        jloop_n74156.(jloop_n74156, 0))
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


