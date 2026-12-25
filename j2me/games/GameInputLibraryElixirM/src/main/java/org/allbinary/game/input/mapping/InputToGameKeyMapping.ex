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
# package org.allbinary.game.input.mapping

defmodule InputToGameKeyMapping do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: InputMapping
  def jstatic_method?(:jm_getNullInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addMapping), do: InputToGameKeyMapping
  def jparam_type(:jm_getSmallestCanvasGameKeyCode), do: MidpCanvas
  def jparam_type(:jm_init), do: MidpCanvas
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :gameKeyFactory, nil)
    JR.put(this, :mappedGameKeys, nil)
    JR.put(this, :platformToGameKeyMapping, nil)
    JR.put(this, :negativePlatformToGameKeyMapping, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gameKeyFactory, GameKeyFactory.jm_getInstance())
        JR.rput(this, :mappedGameKeys, JR.afrom([JR.get(JR.get(this, :gameKeyFactory), :UP), JR.get(JR.get(this, :gameKeyFactory), :DOWN), JR.get(JR.get(this, :gameKeyFactory), :LEFT), JR.get(JR.get(this, :gameKeyFactory), :RIGHT)]))
        JR.rput(this, :platformToGameKeyMapping, JR.anew(JR.get(InputFactory.jm_getInstance(), :MAX), nil))
        JR.rput(this, :negativePlatformToGameKeyMapping, JR.anew(0, nil))
    nil
  end


  def jm_getNullInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (InputToGameKeyMapping.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            InputToGameKeyMapping.jstatic_set_instance(InputToGameKeyMapping.jnew())
        end
        throw({:jreturn, InputToGameKeyMapping.jstatic_instance()})
    end)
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
      InputMapping.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        __MODULE__.jm_clear(this)
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n69266 = fn jloop_n69266, l_index ->
          if (l_index >= 0) do
            JR.aset(JR.get(this, :platformToGameKeyMapping), l_index, JR.get(JR.get(this, :gameKeyFactory), :NONE))
            jloop_n69266.(jloop_n69266, JR.int32(l_index - 1))
          end
        end
        jloop_n69266.(jloop_n69266, JR.int32(JR.alength(JR.get(this, :platformToGameKeyMapping)) - 1)))
    end)
  end


  def jm_removeAll(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(InputMapping, :jm_removeAll, [this])
        __MODULE__.jm_clear(this)
    end)
  end


  def jm_addMapping(this, p_inputToGameKeyMapping) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n69502 = fn jloop_n69502, l_index ->
          if (l_index >= 0) do
            l_input = JR.call(p_inputToGameKeyMapping, :jm_getInstance, [l_index])
            if (l_input != JR.get(JR.get(this, :gameKeyFactory), :NONE)) do
                __MODULE__.jm_addAll(this, l_input, JR.call(p_inputToGameKeyMapping, :jm_getMappedInput, [l_input]))
            end
            jloop_n69502.(jloop_n69502, JR.int32(l_index - 1))
          end
        end
        jloop_n69502.(jloop_n69502, JR.int32(JR.call(p_inputToGameKeyMapping, :jm_getMaxMappable, []) - 1)))
    end)
  end


  def jm_addAll(this, p_input, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n69821 = fn jloop_n69821, l_index ->
          if (l_index >= 0) do
            l_mappedToInput = JR.aget(JR.get(p_list, :objectArray), l_index)
            JR.call(this, :jm_add, [p_input, l_mappedToInput])
            jloop_n69821.(jloop_n69821, JR.int32(l_index - 1))
          end
        end
        jloop_n69821.(jloop_n69821, JR.int32(JR.call(p_list, :jm_size, []) - 1)))
    end)
  end


  def jm_add(this, p_input, p_mappedToInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(InputMapping, :jm_add, [this, p_input, p_mappedToInput])
        __MODULE__.jm_set(this, p_input, p_mappedToInput)
    end)
  end


  def jm_remove(this, p_input, p_mappedToInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START_LABEL)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_input])]), :jm_append, [" == "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_mappedToInput])]), :jm_toString, []), this, "InputToGameKeyMapping::remove"])
        JR.scall(InputMapping, :jm_remove, [this, p_input, p_mappedToInput])
        __MODULE__.jm_set(this, p_input, JR.get(JR.get(this, :gameKeyFactory), :NONE))
    end)
  end


  def jm_set(this, p_input, p_mappedToInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_id = JR.call(p_mappedToInput, :jm_getId, [])
        if ((l_id >= 0) && (l_id < JR.alength(JR.get(this, :platformToGameKeyMapping)))) do
            JR.aset(JR.get(this, :platformToGameKeyMapping), l_id, p_input)
        end
    end)
  end


  def jm_getMaxMappable(this) do
    _ = this
    JR.alength(JR.get(this, :platformToGameKeyMapping))
  end


  def jm_getReverseInstance(this, p_id) when is_integer(p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_list = BasicArrayListD.jnew()
        l_inputFactory = InputFactory.jm_getInstance()
        (jloop_n70935 = fn jloop_n70935, l_index ->
          if (l_index < JR.alength(JR.get(this, :platformToGameKeyMapping))) do
            if (JR.call(JR.aget(JR.get(this, :platformToGameKeyMapping), l_index), :jm_getId, []) == p_id) do
                l_input = JR.call(l_inputFactory, :jm_getInstanceById, [l_index])
                if (l_input != nil) do
                    JR.call(l_list, :jm_add, [l_input])
                end
            end
            jloop_n70935.(jloop_n70935, JR.int32(l_index + 1))
          end
        end
        jloop_n70935.(jloop_n70935, 0))
        throw({:jreturn, l_list})
    end)
  end

  def jm_getReverseInstance(this, a1), do: JR.scall(InputMapping, :jm_getReverseInstance, [this, a1])


  def jm_initGameKey(this, p_canvas, p_gameKey) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_key = JR.call(p_canvas, :jm_getKeyCode, [JR.call(p_gameKey, :jm_getId, [])])
        if ((l_key < 0) && (JR.int32(-l_key) < JR.alength(JR.get(this, :negativePlatformToGameKeyMapping)))) do
            JR.aset(JR.get(this, :negativePlatformToGameKeyMapping), JR.int32(-l_key), p_gameKey)
        else
            if (l_key > 0) do
            if (JR.aget(JR.get(this, :platformToGameKeyMapping), l_key) == JR.get(JR.get(this, :gameKeyFactory), :NONE)) do
                JR.aset(JR.get(this, :platformToGameKeyMapping), l_key, p_gameKey)
            end
        else
            PreLogUtil.jm_putOE(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(p_gameKey, :jm_toString, [])]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COLON_SEP)]), :jm_appendint, [l_key]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :INIT), JR.exception("Exception", ""))
        end
        end
    end)
  end


  def jm_getSmallestCanvasGameKeyCode(this, p_canvas) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :nextKey, 0)
        JR.lset(f, :smallestKey, 0)
        JR.lset(f, :index, JR.alength(JR.get(this, :mappedGameKeys)))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :nextKey, JR.call(p_canvas, :jm_getKeyCode, [JR.call(JR.aget(JR.get(this, :mappedGameKeys), JR.lget(f, :index)), :jm_getId, [])]))
            if (JR.lget(f, :nextKey) < JR.lget(f, :smallestKey)) do
                JR.lset(f, :smallestKey, JR.lget(f, :nextKey))
            end
        end)
        throw({:jreturn, JR.lget(f, :smallestKey)})
    end)
  end


  def jm_init(this, p_canvas) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :negativePlatformToGameKeyMapping, JR.anew(0, nil))
            JR.lset(f, :smallestKey, __MODULE__.jm_getSmallestCanvasGameKeyCode(this, p_canvas))
            if (JR.lget(f, :smallestKey) < 0) do
                JR.lpostinc(f, :smallestKey, -1, :int32)
                if (JR.lget(f, :smallestKey) < -256) do
                    JR.lset(f, :smallestKey, -256)
                end
                JR.lset(f, :negativePlatformToGameKeyMapping, JR.anew(JR.int32(-JR.lget(f, :smallestKey)), nil))
                JR.lset(f, :index, JR.alength(JR.lget(f, :negativePlatformToGameKeyMapping)))
                JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
                    JR.aset(JR.lget(f, :negativePlatformToGameKeyMapping), JR.lget(f, :index), JR.get(JR.get(this, :gameKeyFactory), :NONE))
                end)
                JR.rput(this, :negativePlatformToGameKeyMapping, JR.lget(f, :negativePlatformToGameKeyMapping))
            end
            JR.lset(f, :index, JR.alength(JR.get(this, :mappedGameKeys)))
            JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
                __MODULE__.jm_initGameKey(this, p_canvas, JR.aget(JR.get(this, :mappedGameKeys), JR.lget(f, :index)))
            end)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    true ->
                        JR.lset(f, :t, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :INIT), JR.lget(f, :t)])
                end
        end
    end)
  end


  def jm_getInstanceForCanvas(this, p_canvas, p_id) when is_integer(p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_id >= 0) && (p_id < JR.alength(JR.get(this, :platformToGameKeyMapping)))) do
            throw({:jreturn, JR.aget(JR.get(this, :platformToGameKeyMapping), p_id)})
        else
            if ((p_id < 0) && (JR.int32(-p_id) < JR.alength(JR.get(this, :negativePlatformToGameKeyMapping)))) do
            throw({:jreturn, JR.aget(JR.get(this, :negativePlatformToGameKeyMapping), JR.int32(-p_id))})
        else
            throw({:jreturn, JR.get(JR.get(this, :gameKeyFactory), :NONE)})
        end
        end
    end)
  end

  def jm_getInstanceForCanvas(this, a1, a2), do: JR.scall(InputMapping, :jm_getInstanceForCanvas, [this, a1, a2])


  def jm_getInstance(this, p_id) when is_integer(p_id) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_id >= 0) && (p_id < JR.alength(JR.get(this, :platformToGameKeyMapping)))) do
            throw({:jreturn, JR.aget(JR.get(this, :platformToGameKeyMapping), p_id)})
        else
            if ((p_id < 0) && (JR.int32(-p_id) < JR.alength(JR.get(this, :negativePlatformToGameKeyMapping)))) do
            throw({:jreturn, JR.aget(JR.get(this, :negativePlatformToGameKeyMapping), JR.int32(-p_id))})
        else
            throw({:jreturn, JR.get(JR.get(this, :gameKeyFactory), :NONE)})
        end
        end
    end)
  end

  def jm_getInstance(this, a1), do: JR.scall(InputMapping, :jm_getInstance, [this, a1])
end


