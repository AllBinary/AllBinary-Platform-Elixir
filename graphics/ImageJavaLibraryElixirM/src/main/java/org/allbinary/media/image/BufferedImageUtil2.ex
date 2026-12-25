# Generated Code Do Not Modify
# package org.allbinary.media.image

defmodule BufferedImageUtil2 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BufferedImageUtil2.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :imageUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :imageUtil, ImageUtil.jm_getInstance())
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    BufferedImageUtil2.jstatic_instance()
  end


  def jm_createSpriteImage(this, p_bufferedImageArray) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :columns, JR.alength(p_bufferedImageArray))
        l_max = JR.lget(f, :columns)
        JR.lset(f, :rows, 0)
        if (JR.alength(p_bufferedImageArray) < JR.lget(f, :columns)) do
            JR.lset(f, :columns, JR.alength(p_bufferedImageArray))
        end
        JR.lset(f, :rows, (JR.idiv(JR.alength(p_bufferedImageArray), JR.lget(f, :columns))))
        if (rem(JR.alength(p_bufferedImageArray), JR.lget(f, :columns)) != 0) do
            JR.lpostinc(f, :rows, 1, :int32)
        end
        l_bufferedImage = JR.call(JR.get(this, :imageUtil), :jm_create, [(JR.call(JR.aget(p_bufferedImageArray, 0), :jm_getWidth, [nil]) * JR.lget(f, :columns)), (JR.call(JR.aget(p_bufferedImageArray, 0), :jm_getHeight, [nil]) * JR.lget(f, :rows))])
        l_g = JR.call(l_bufferedImage, :jm_createGraphics, [])
        JR.lset(f, :columnIndex, 0)
        JR.lset(f, :rowIndex, 0)
        (jloop_n68834 = fn jloop_n68834, l_index ->
          if (l_index < JR.alength(p_bufferedImageArray)) do
            if ((JR.idiv(l_index, l_max) != 0) && (rem(l_index, l_max) == 0)) do
                JR.lpostinc(f, :rowIndex, 1, :int32)
                JR.lset(f, :columnIndex, 0)
            end
            JR.call(l_g, :jm_drawImage, [JR.aget(p_bufferedImageArray, l_index), (JR.call(JR.aget(p_bufferedImageArray, l_index), :jm_getWidth, [nil]) * JR.lget(f, :columnIndex)), (JR.call(JR.aget(p_bufferedImageArray, l_index), :jm_getHeight, [nil]) * JR.lget(f, :rowIndex)), JR.call(JR.aget(p_bufferedImageArray, l_index), :jm_getWidth, [nil]), JR.call(JR.aget(p_bufferedImageArray, l_index), :jm_getHeight, [nil]), nil])
            JR.lpostinc(f, :columnIndex, 1, :int32)
            jloop_n68834.(jloop_n68834, JR.int32(l_index + 1))
          end
        end
        jloop_n68834.(jloop_n68834, 0))
        JR.call(l_g, :jm_dispose, [])
        throw({:jreturn, l_bufferedImage})
    end)
  end
end


