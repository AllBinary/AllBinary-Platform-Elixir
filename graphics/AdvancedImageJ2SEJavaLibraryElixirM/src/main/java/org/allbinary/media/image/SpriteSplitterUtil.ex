# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.image

defmodule SpriteSplitterUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(SpriteSplitterUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :ANIMATIONS_LABELS, nil)
    JR.put(this, :DIRECTIONAL_ANIMATIONS, nil)
    JR.put(this, :HORIZONTAL_ANIMATIONS, nil)
    JR.put(this, :HORIZONTAL_SPRITE, nil)
    JR.put(this, :ROW_NAME, nil)
    JR.put(this, :_ROW, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :ANIMATIONS_LABELS, JR.afrom(["Row Total:", "Column Total:", "Column Total:", "Row Total:", "Column Total:", "Row Total:"]))
        JR.rput(this, :DIRECTIONAL_ANIMATIONS, "Directional DLRU")
        JR.rput(this, :HORIZONTAL_ANIMATIONS, "Horizontal Animations")
        JR.rput(this, :HORIZONTAL_SPRITE, "Horizontal A=R=Y F=C=X")
        JR.rput(this, :ROW_NAME, JR.afrom(["idle", "walk", "attack", "defeat"]))
        JR.rput(this, :_ROW, "_row")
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
    SpriteSplitterUtil.jstatic_instance()
  end


  def jm_process(this, p_imageProcessorInput, p_totalFrames, p_totalAnimations, p_widthReduction, p_heightReduction, p_increaseWidth, p_increaseHeight, p_spriteType, p_visitor) when is_integer(p_totalFrames) and is_integer(p_totalAnimations) and is_integer(p_widthReduction) and is_integer(p_heightReduction) and is_integer(p_increaseWidth) and is_integer(p_increaseHeight) and (is_binary(p_spriteType) or is_nil(p_spriteType)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :bufferedImage, nil)
        JR.lset(f, :generatedBufferedImageArray, nil)
        l_bufferedImageArray = JR.call(p_imageProcessorInput, :jm_getBufferedImageArray, [])
        (jloop_n70249 = fn jloop_n70249, l_index ->
          if (l_index < JR.alength(l_bufferedImageArray)) do
            JR.lset(f, :bufferedImage, JR.aget(l_bufferedImageArray, l_index))
            JR.call(JR.get(this, :logUtil), :jm_putF, [p_spriteType, this, JR.get(JR.get(this, :commonStrings), :RUN)])
            if (p_spriteType == JR.get(this, :HORIZONTAL_SPRITE)) do
                JR.lset(f, :cellHeight, JR.divide(JR.call(JR.lget(f, :bufferedImage), :jm_getHeight, []), p_totalAnimations))
                JR.lset(f, :cellWidth, JR.divide(JR.call(JR.lget(f, :bufferedImage), :jm_getWidth, []), p_totalFrames))
                JR.lset(f, :columns, p_totalFrames)
                JR.lset(f, :rows, p_totalAnimations)
                JR.lset(f, :generatedBufferedImageArray, JR.anew_of(JR.lget(f, :rows), fn -> JR.anew(JR.lget(f, :columns), nil) end))
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Processing Individual Cells columns: " <> JR.str(JR.lget(f, :columns)) <> " rows: " <> JR.str(JR.lget(f, :rows)), this, JR.get(JR.get(this, :commonStrings), :RUN)])
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Processing Individual Cells cellHeight: " <> JR.str(JR.lget(f, :cellHeight)) <> " cellWidth: " <> JR.str(JR.lget(f, :cellWidth)), this, JR.get(JR.get(this, :commonStrings), :RUN)])
                l_imageUtil = ImageUtil.jm_getInstance()
                JR.lset(f, :nameEnding, nil)
                JR.lset(f, :x, 0)
                JR.lset(f, :y, 0)
                (jloop_n73213 = fn jloop_n73213, l_index2 ->
                  if (l_index2 < JR.lget(f, :rows)) do
                    JR.lset(f, :y, JR.int32(JR.lget(f, :cellHeight) * l_index2))
                    (jloop_n73259 = fn jloop_n73259, l_index3 ->
                      if (l_index3 < JR.lget(f, :columns)) do
                        JR.lset(f, :x, JR.int32(JR.lget(f, :cellWidth) * l_index3))
                        JR.aset(JR.aget(JR.lget(f, :generatedBufferedImageArray), l_index2), l_index3, JR.call(JR.lget(f, :bufferedImage), :jm_getSubimage, [JR.int32(JR.lget(f, :x) + p_widthReduction), JR.int32(JR.lget(f, :y) + p_heightReduction), JR.int32(JR.lget(f, :cellWidth) - (JR.int32(p_widthReduction * 2))), JR.int32(JR.lget(f, :cellHeight) - (JR.int32(p_heightReduction * 2)))]))
                        if ((p_increaseWidth != 0) || (p_increaseHeight != 0)) do
                            JR.aset(JR.aget(JR.lget(f, :generatedBufferedImageArray), l_index2), l_index3, JR.call(l_imageUtil, :jm_createBufferedImageAllowTranslate, [JR.aget(JR.aget(JR.lget(f, :generatedBufferedImageArray), l_index2), l_index3), JR.int32(JR.lget(f, :cellWidth) + p_increaseWidth), JR.int32(JR.lget(f, :cellHeight) + p_increaseHeight), false, true]))
                        end
                        JR.lset(f, :nameEnding, JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_appendint, [l_index2]), :jm_append, [JR.get(JR.get(this, :commonSeps), :UNDERSCORE)]), :jm_appendint, [l_index3]), :jm_toString, []))
                        JR.call(p_visitor, :jm_visit, [JR.aget(JR.aget(JR.lget(f, :generatedBufferedImageArray), l_index2), l_index3), JR.lget(f, :nameEnding), l_index])
                        jloop_n73259.(jloop_n73259, JR.int32(l_index3 + 1))
                      end
                    end
                    jloop_n73259.(jloop_n73259, 0))
                    jloop_n73213.(jloop_n73213, JR.int32(l_index2 + 1))
                  end
                end
                jloop_n73213.(jloop_n73213, 0))
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Processing Rows from Cells", this, JR.get(JR.get(this, :commonStrings), :RUN)])
                JR.lset(f, :imageUnifierProperties, ImageUnifierProperties.jnew())
                JR.call(JR.lget(f, :imageUnifierProperties), :jm_setRows, [1])
                JR.call(JR.lget(f, :imageUnifierProperties), :jm_setColumns, [JR.lget(f, :columns)])
                JR.lset(f, :imageUnifierCell, ImageUnifierCell.jnew(JR.int32(JR.lget(f, :cellWidth) - (JR.int32(2 * p_widthReduction))), JR.int32(JR.lget(f, :cellHeight) - (JR.int32(2 * p_heightReduction)))))
                JR.call(JR.lget(f, :imageUnifierProperties), :jm_setImageUnifierCell, [JR.lget(f, :imageUnifierCell)])
                (jloop_n74355 = fn jloop_n74355, l_index2 ->
                  if (l_index2 < JR.lget(f, :rows)) do
                    JR.lset(f, :y, JR.int32(JR.lget(f, :cellHeight) * l_index2))
                    JR.lset(f, :tempBufferedImageArray, JR.anew(JR.lget(f, :columns), nil))
                    (jloop_n74467 = fn jloop_n74467, l_index3 ->
                      if (l_index3 < JR.lget(f, :columns)) do
                        JR.aset(JR.lget(f, :tempBufferedImageArray), l_index3, JR.aget(JR.aget(JR.lget(f, :generatedBufferedImageArray), l_index2), l_index3))
                        JR.lset(f, :nameEnding, JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_appendint, [l_index2]), :jm_append, [JR.get(JR.get(this, :commonSeps), :UNDERSCORE)]), :jm_appendint, [1]), :jm_append, [JR.get(this, :_ROW)]), :jm_toString, []))
                        jloop_n74467.(jloop_n74467, JR.int32(l_index3 + 1))
                      end
                    end
                    jloop_n74467.(jloop_n74467, 0))
                    JR.lset(f, :generatedBufferedImage, JR.call(ImageUnifierUtil.jm_getInstance(), :jm_getImage, [JR.lget(f, :tempBufferedImageArray), JR.lget(f, :imageUnifierProperties)]))
                    JR.call(p_visitor, :jm_visit, [JR.lget(f, :generatedBufferedImage), JR.lget(f, :nameEnding), l_index])
                    jloop_n74355.(jloop_n74355, JR.int32(l_index2 + 1))
                  end
                end
                jloop_n74355.(jloop_n74355, 0))
            else
                if (p_spriteType == JR.get(this, :HORIZONTAL_ANIMATIONS)) do
                nil
            else
                if (p_spriteType == JR.get(this, :DIRECTIONAL_ANIMATIONS)) do
                l_totalFrames2 = 4
                JR.lset(f, :cellHeight, JR.divide(JR.call(JR.lget(f, :bufferedImage), :jm_getHeight, []), l_totalFrames2))
                JR.lset(f, :cellWidth, JR.divide(JR.call(JR.lget(f, :bufferedImage), :jm_getWidth, []), p_totalAnimations))
                JR.lset(f, :columns, p_totalAnimations)
                JR.lset(f, :rows, l_totalFrames2)
                JR.lset(f, :generatedBufferedImageArray, JR.anew_of(JR.lget(f, :rows), fn -> JR.anew(JR.lget(f, :columns), nil) end))
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Processing Individual Cells for each Direction", this, JR.get(JR.get(this, :commonStrings), :RUN)])
                JR.lset(f, :nameEnding, nil)
                JR.lset(f, :x, 0)
                JR.lset(f, :y, 0)
                (jloop_n70853 = fn jloop_n70853, l_index2 ->
                  if (l_index2 < JR.lget(f, :rows)) do
                    JR.lset(f, :y, JR.int32(JR.lget(f, :cellHeight) * l_index2))
                    (jloop_n70899 = fn jloop_n70899, l_index3 ->
                      if (l_index3 < JR.lget(f, :columns)) do
                        JR.lset(f, :x, JR.int32(JR.lget(f, :cellWidth) * l_index3))
                        JR.aset(JR.aget(JR.lget(f, :generatedBufferedImageArray), l_index2), l_index3, JR.call(JR.lget(f, :bufferedImage), :jm_getSubimage, [JR.int32(JR.lget(f, :x) + p_widthReduction), JR.int32(JR.lget(f, :y) + p_heightReduction), JR.int32(JR.lget(f, :cellWidth) - (JR.int32(p_widthReduction * 2))), JR.int32(JR.lget(f, :cellHeight) - (JR.int32(p_heightReduction * 2)))]))
                        if ((p_increaseWidth != 0) || (p_increaseHeight != 0)) do
                            JR.aset(JR.aget(JR.lget(f, :generatedBufferedImageArray), l_index2), l_index3, JR.call(ImageUtil.jm_getInstance(), :jm_createBufferedImageAllowTranslate, [JR.aget(JR.aget(JR.lget(f, :generatedBufferedImageArray), l_index2), l_index3), JR.int32(JR.lget(f, :cellWidth) + p_increaseWidth), JR.int32(JR.lget(f, :cellHeight) + p_increaseHeight), false, true]))
                        end
                        JR.lset(f, :nameEnding, JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.aget(JR.get(JR.get(this, :commonStrings), :DIRECTION_NAME), l_index2)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :UNDERSCORE)]), :jm_appendint, [l_index3]), :jm_toString, []))
                        JR.call(p_visitor, :jm_visit, [JR.aget(JR.aget(JR.lget(f, :generatedBufferedImageArray), l_index2), l_index3), JR.lget(f, :nameEnding), l_index])
                        jloop_n70899.(jloop_n70899, JR.int32(l_index3 + 1))
                      end
                    end
                    jloop_n70899.(jloop_n70899, 0))
                    jloop_n70853.(jloop_n70853, JR.int32(l_index2 + 1))
                  end
                end
                jloop_n70853.(jloop_n70853, 0))
                JR.lset(f, :imageUnifierProperties, ImageUnifierProperties.jnew())
                JR.call(JR.lget(f, :imageUnifierProperties), :jm_setRows, [1])
                JR.call(JR.lget(f, :imageUnifierProperties), :jm_setColumns, [JR.lget(f, :columns)])
                JR.lset(f, :imageUnifierCell, ImageUnifierCell.jnew(JR.add(JR.int32(JR.lget(f, :cellWidth) - (JR.int32(2 * p_widthReduction))), p_increaseWidth), JR.int32(JR.int32(JR.lget(f, :cellHeight) - (JR.int32(2 * p_heightReduction))) + p_increaseHeight)))
                JR.call(JR.lget(f, :imageUnifierProperties), :jm_setImageUnifierCell, [JR.lget(f, :imageUnifierCell)])
                JR.call(JR.get(this, :logUtil), :jm_putF, ["Processing Rows from Cells for each Direction", this, JR.get(JR.get(this, :commonStrings), :RUN)])
                (jloop_n72052 = fn jloop_n72052, l_index2 ->
                  if (l_index2 < JR.lget(f, :rows)) do
                    JR.lset(f, :y, JR.int32(JR.lget(f, :cellHeight) * l_index2))
                    JR.lset(f, :tempBufferedImageArray, JR.anew(JR.lget(f, :columns), nil))
                    (jloop_n72164 = fn jloop_n72164, l_index3 ->
                      if (l_index3 < JR.lget(f, :columns)) do
                        JR.aset(JR.lget(f, :tempBufferedImageArray), l_index3, JR.aget(JR.aget(JR.lget(f, :generatedBufferedImageArray), l_index2), l_index3))
                        JR.lset(f, :nameEnding, JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.aget(JR.get(JR.get(this, :commonStrings), :DIRECTION_NAME), l_index2)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :UNDERSCORE)]), :jm_appendint, [1]), :jm_append, [JR.get(this, :_ROW)]), :jm_toString, []))
                        jloop_n72164.(jloop_n72164, JR.int32(l_index3 + 1))
                      end
                    end
                    jloop_n72164.(jloop_n72164, 0))
                    JR.lset(f, :generatedBufferedImage, JR.call(ImageUnifierUtil.jm_getInstance(), :jm_getImage, [JR.lget(f, :tempBufferedImageArray), JR.lget(f, :imageUnifierProperties)]))
                    JR.call(p_visitor, :jm_visit, [JR.lget(f, :generatedBufferedImage), JR.lget(f, :nameEnding), l_index])
                    jloop_n72052.(jloop_n72052, JR.int32(l_index2 + 1))
                  end
                end
                jloop_n72052.(jloop_n72052, 0))
            end
            end
            end
            jloop_n70249.(jloop_n70249, JR.int32(l_index + 1))
          end
        end
        jloop_n70249.(jloop_n70249, 0))
    end)
  end
end


