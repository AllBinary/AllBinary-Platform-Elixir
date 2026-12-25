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
# package org.allbinary.input

defmodule KeySingletonFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getHashtable, 0), do: true
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(:jm_getArray, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_keyStringHashtable(), do: JR.static_get(__MODULE__, :keyStringHashtable, fn -> nil end)
  def jstatic_set_keyStringHashtable(value), do: JR.static_put(__MODULE__, :keyStringHashtable, value)
def jstatic_keyArray(), do: JR.static_get(__MODULE__, :keyArray, fn -> nil end)
  def jstatic_set_keyArray(value), do: JR.static_put(__MODULE__, :keyArray, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :keyStringHashtable, fn -> jstatic_set_keyStringHashtable(JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, [])) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :keyArray, fn -> jstatic_set_keyArray(JR.afrom([48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 144, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 61440, 61441, 61442, 61443, 61444, 61445, 61446, 61447, 61448, 61449, 61450, 61451, 30, 107, 65481, 256, 240, 18, 65406, 150, 151, 512, 192, 92, 8, 65368, 161, 162, 3, 20, 514, 12, 93, 258, 513, 44, 65312, 525, 17, 28, 65485, 65489, 134, 136, 129, 133, 138, 139, 130, 135, 137, 128, 141, 132, 140, 143, 131, 142, 110, 127, 111, 515, 40, 35, 10, 61, 27, 516, 517, 24, 65488, 243, 160, 244, 156, 242, 36, 263, 155, 518, 260, 259, 261, 21, 262, 25, 241, 225, 226, 227, 224, 37, 519, 153, 157, 45, 31, 106, 29, 520, 91, 34, 33, 65487, 19, 46, 521, 257, 154, 65482, 222, 152, 39, 522, 145, 59, 108, 108, 16, 47, 32, 65480, 109, 9, 0, 523, 65483, 38, 524])) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :logUtil, LogUtil.jm_getInstance())
        JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
        JR.lset(f, :STATIC_BLOCK, "Static Block")
        try do
            (jloop_n75958 = fn jloop_n75958, l_index ->
              if (l_index < JR.alength(KeySingletonFactory.jstatic_keyArray())) do
                JR.lset(f, :keyAsString, J.KeyEvent.jm_getKeyText(JR.aget(KeySingletonFactory.jstatic_keyArray(), l_index)))
                JR.call(KeySingletonFactory.jstatic_keyStringHashtable(), :jm_put, [JR.lget(f, :keyAsString), JR.aget(KeySingletonFactory.jstatic_keyArray(), l_index)])
                jloop_n75958.(jloop_n75958, JR.int32(l_index + 1))
              end
            end
            jloop_n75958.(jloop_n75958, 0))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.lget(f, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), "KeySingleFactory", JR.lget(f, :STATIC_BLOCK), JR.lget(f, :e)])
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


  def jm_getHashtable() do
    JR.class_init(__MODULE__)
    KeySingletonFactory.jstatic_keyStringHashtable()
  end


  def jm_getInstance(p_index) when is_integer(p_index) do
    JR.class_init(__MODULE__)
    p_index
  end


  def jm_getArray() do
    JR.class_init(__MODULE__)
    KeySingletonFactory.jstatic_keyArray()
  end
end


