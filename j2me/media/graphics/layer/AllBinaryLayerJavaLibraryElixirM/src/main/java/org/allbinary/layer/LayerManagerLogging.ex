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
# package org.allbinary.layer

defmodule LayerManagerLogging do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: LayerManagerLoggingBase
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_append), do: AllBinaryLayer
  def jparam_type(:jm_remove), do: AllBinaryLayer
  def jparam_type(:jm_log), do: LayerManager
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)
def jstatic_removeFailed(), do: JR.static_get(__MODULE__, :removeFailed, fn -> false end)
  def jstatic_set_removeFailed(value), do: JR.static_put(__MODULE__, :removeFailed, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(LayerManagerLogging.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :stringBuilder, nil)
    JR.put(this, :APPEND, nil)
    JR.put(this, :APPEND_, nil)
    JR.put(this, :_AT_, nil)
    JR.put(this, :ATTEMPT_REMOVE_, nil)
    JR.put(this, :REMOVE_, nil)
    JR.put(this, :REMOVE, nil)
    JR.put(this, :DID_NOT_REMOVE, nil)
    JR.put(this, :CLEAR, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :stringBuilder, StringMaker.jnew())
        JR.rput(this, :APPEND, "append")
        JR.rput(this, :APPEND_, " append: ")
        JR.rput(this, :_AT_, " at: ")
        JR.rput(this, :ATTEMPT_REMOVE_, " Remove Attempt: ")
        JR.rput(this, :REMOVE_, " Remove: ")
        JR.rput(this, :REMOVE, "remove")
        JR.rput(this, :DID_NOT_REMOVE, " Did not remove: ")
        JR.rput(this, :CLEAR, " Clear List")
    nil
  end

  def jinit(this) do
    LayerManagerLoggingBase.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    LayerManagerLogging.jstatic_instance()
  end


  def jm_append(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :stringBuilder), :jm_delete, [0, JR.call(JR.get(this, :stringBuilder), :jm_length, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.get(this, :stringBuilder), :jm_appendint, [JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [this])]), :jm_append, [JR.get(this, :APPEND_)]), :jm_append, [JR.call(p_layerInterface, :jm_getName, [])]), :jm_toString, []), this, JR.get(this, :APPEND)])
    end)
  end


  def jm_appendAt(this, p_layerInterface, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :stringBuilder), :jm_delete, [0, JR.call(JR.get(this, :stringBuilder), :jm_length, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.get(this, :stringBuilder), :jm_appendint, [JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [this])]), :jm_append, [JR.get(this, :APPEND_)]), :jm_append, [JR.call(p_layerInterface, :jm_getName, [])]), :jm_append, [JR.get(this, :_AT_)]), :jm_appendint, [p_index]), :jm_toString, []), this, JR.get(this, :APPEND)])
    end)
  end

  def jm_appendAt(this, a1, a2), do: JR.scall(LayerManagerLoggingBase, :jm_appendAt, [this, a1, a2])


  def jm_remove(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_layerInterface == nil) do
            JR.call(JR.get(this, :stringBuilder), :jm_delete, [0, JR.call(JR.get(this, :stringBuilder), :jm_length, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.get(this, :stringBuilder), :jm_appendint, [JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [this])]), :jm_append, [JR.get(this, :ATTEMPT_REMOVE_)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_layerInterface])]), :jm_toString, []), this, JR.get(this, :REMOVE)])
        else
            JR.call(JR.get(this, :stringBuilder), :jm_delete, [0, JR.call(JR.get(this, :stringBuilder), :jm_length, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.get(this, :stringBuilder), :jm_appendint, [JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [this])]), :jm_append, [JR.get(this, :ATTEMPT_REMOVE_)]), :jm_append, [JR.call(p_layerInterface, :jm_getName, [])]), :jm_toString, []), this, JR.get(this, :REMOVE)])
        end
    end)
  end


  def jm_removeResult(this, p_layerManager, p_layerInterface, p_result) when is_boolean(p_result) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_layerInterface == nil) do
            JR.call(JR.get(this, :stringBuilder), :jm_delete, [0, JR.call(JR.get(this, :stringBuilder), :jm_length, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.get(this, :stringBuilder), :jm_appendint, [JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [this])]), :jm_append, [JR.get(this, :REMOVE_)]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [p_layerInterface])]), :jm_toString, []), this, JR.get(this, :REMOVE)])
        else
            if p_result do
            if LayerManagerLogging.jstatic_removeFailed() do
                JR.call(JR.get(this, :stringBuilder), :jm_delete, [0, JR.call(JR.get(this, :stringBuilder), :jm_length, [])])
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.get(this, :stringBuilder), :jm_appendint, [JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [this])]), :jm_append, [JR.get(this, :REMOVE_)]), :jm_append, [JR.call(p_layerInterface, :jm_getName, [])]), :jm_toString, []), this, JR.get(this, :REMOVE)])
            end
        else
            JR.call(JR.get(this, :stringBuilder), :jm_delete, [0, JR.call(JR.get(this, :stringBuilder), :jm_length, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.get(this, :stringBuilder), :jm_appendint, [JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [this])]), :jm_append, [JR.get(this, :DID_NOT_REMOVE)]), :jm_append, [JR.call(p_layerInterface, :jm_getName, [])]), :jm_toString, []), this, JR.get(this, :REMOVE)])
            LayerManagerLogging.jstatic_set_removeFailed(true)
        end
        end
    end)
  end

  def jm_removeResult(this, a1, a2, a3), do: JR.scall(LayerManagerLoggingBase, :jm_removeResult, [this, a1, a2, a3])


  def jm_log(this, p_layerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :stringBuilder), :jm_delete, [0, JR.call(JR.get(this, :stringBuilder), :jm_length, [])])
        l_size = JR.call(p_layerManager, :jm_getSize, [])
        l_commonSeps = CommonSeps.jm_getInstance()
        JR.call(JR.call(JR.get(this, :stringBuilder), :jm_append, [J.Integer.jm_toHexString(JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [p_layerManager]))]), :jm_append, [JR.get(l_commonSeps, :COLON_SEP)])
        JR.call(JR.call(JR.get(this, :stringBuilder), :jm_appendint, [l_size]), :jm_append, [JR.get(l_commonSeps, :COLON_SEP)])
        JR.lset(f, :allBinaryLayer, nil)
        (jloop_n73054 = fn jloop_n73054, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :allBinaryLayer, (JR.call(p_layerManager, :jm_getLayerAt, [l_index])))
            JR.call(JR.call(JR.get(this, :stringBuilder), :jm_append, [JR.call(JR.lget(f, :allBinaryLayer), :jm_getName, [])]), :jm_append, [JR.get(l_commonSeps, :COMMA)])
            jloop_n73054.(jloop_n73054, JR.int32(l_index + 1))
          end
        end
        jloop_n73054.(jloop_n73054, 0))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.get(this, :stringBuilder), :jm_toString, []), this, JR.get(this, :REMOVE)])
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :stringBuilder), :jm_delete, [0, JR.call(JR.get(this, :stringBuilder), :jm_length, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.get(this, :stringBuilder), :jm_appendint, [JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [this])]), :jm_append, [JR.get(this, :CLEAR)]), :jm_toString, []), this, JR.get(this, :CLEAR)])
    end)
  end
end


