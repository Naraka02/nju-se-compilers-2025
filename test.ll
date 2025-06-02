; ModuleID = 'module'
source_filename = "module"

@x = global i32 1
@y = global i32 2
@z = global i32 3
@a = global i32 4
@b = global i32 5
@c = global i32 6
@d = global i32 7
@e = global i32 8
@f = global i32 9
@g = global i32 10
@h = global i32 11
@i = global i32 12
@j = global i32 13
@k = global i32 14
@l = global i32 15
@m = global i32 16
@n = global i32 17
@o = global i32 18
@p = global i32 19
@q = global i32 20

define i32 @main() {
mainEntry:
  %AccessLoad = load i32, i32* @x, align 4
  %Add = add i32 %AccessLoad, 1
  store i32 %Add, i32* @x, align 4
  %AccessLoad1 = load i32, i32* @y, align 4
  %Add2 = add i32 %AccessLoad1, 2
  store i32 %Add2, i32* @y, align 4
  %AccessLoad3 = load i32, i32* @z, align 4
  %Add4 = add i32 %AccessLoad3, 3
  store i32 %Add4, i32* @z, align 4
  %AccessLoad5 = load i32, i32* @a, align 4
  %Add6 = add i32 %AccessLoad5, 4
  store i32 %Add6, i32* @a, align 4
  %AccessLoad7 = load i32, i32* @b, align 4
  %Add8 = add i32 %AccessLoad7, 5
  store i32 %Add8, i32* @b, align 4
  %AccessLoad9 = load i32, i32* @c, align 4
  %Add10 = add i32 %AccessLoad9, 6
  store i32 %Add10, i32* @c, align 4
  %AccessLoad11 = load i32, i32* @d, align 4
  %Add12 = add i32 %AccessLoad11, 7
  store i32 %Add12, i32* @d, align 4
  %AccessLoad13 = load i32, i32* @e, align 4
  %Add14 = add i32 %AccessLoad13, 8
  store i32 %Add14, i32* @e, align 4
  %AccessLoad15 = load i32, i32* @f, align 4
  %Add16 = add i32 %AccessLoad15, 9
  store i32 %Add16, i32* @f, align 4
  %AccessLoad17 = load i32, i32* @g, align 4
  %Add18 = add i32 %AccessLoad17, 10
  store i32 %Add18, i32* @g, align 4
  %AccessLoad19 = load i32, i32* @h, align 4
  %Add20 = add i32 %AccessLoad19, 11
  store i32 %Add20, i32* @h, align 4
  %AccessLoad21 = load i32, i32* @i, align 4
  %Add22 = add i32 %AccessLoad21, 12
  store i32 %Add22, i32* @i, align 4
  %AccessLoad23 = load i32, i32* @j, align 4
  %Add24 = add i32 %AccessLoad23, 13
  store i32 %Add24, i32* @j, align 4
  %AccessLoad25 = load i32, i32* @k, align 4
  %Add26 = add i32 %AccessLoad25, 14
  store i32 %Add26, i32* @k, align 4
  %AccessLoad27 = load i32, i32* @l, align 4
  %Add28 = add i32 %AccessLoad27, 15
  store i32 %Add28, i32* @l, align 4
  %AccessLoad29 = load i32, i32* @m, align 4
  %Add30 = add i32 %AccessLoad29, 16
  store i32 %Add30, i32* @m, align 4
  %AccessLoad31 = load i32, i32* @n, align 4
  %Add32 = add i32 %AccessLoad31, 17
  store i32 %Add32, i32* @n, align 4
  %AccessLoad33 = load i32, i32* @o, align 4
  %Add34 = add i32 %AccessLoad33, 18
  store i32 %Add34, i32* @o, align 4
  %AccessLoad35 = load i32, i32* @p, align 4
  %Add36 = add i32 %AccessLoad35, 19
  store i32 %Add36, i32* @p, align 4
  %AccessLoad37 = load i32, i32* @q, align 4
  %Add38 = add i32 %AccessLoad37, 20
  store i32 %Add38, i32* @q, align 4
  %AccessLoad117 = load i32, i32* @x, align 4
  %Add118 = add i32 420, %AccessLoad117
  %AccessLoad119 = load i32, i32* @y, align 4
  %Add120 = add i32 %Add118, %AccessLoad119
  %AccessLoad121 = load i32, i32* @z, align 4
  %Add122 = add i32 %Add120, %AccessLoad121
  %AccessLoad123 = load i32, i32* @a, align 4
  %Add124 = add i32 %Add122, %AccessLoad123
  %AccessLoad125 = load i32, i32* @b, align 4
  %Add126 = add i32 %Add124, %AccessLoad125
  %AccessLoad127 = load i32, i32* @c, align 4
  %Add128 = add i32 %Add126, %AccessLoad127
  %AccessLoad129 = load i32, i32* @d, align 4
  %Add130 = add i32 %Add128, %AccessLoad129
  %AccessLoad131 = load i32, i32* @e, align 4
  %Add132 = add i32 %Add130, %AccessLoad131
  %AccessLoad133 = load i32, i32* @f, align 4
  %Add134 = add i32 %Add132, %AccessLoad133
  %AccessLoad135 = load i32, i32* @g, align 4
  %Add136 = add i32 %Add134, %AccessLoad135
  %AccessLoad137 = load i32, i32* @h, align 4
  %Add138 = add i32 %Add136, %AccessLoad137
  %AccessLoad139 = load i32, i32* @i, align 4
  %Add140 = add i32 %Add138, %AccessLoad139
  %AccessLoad141 = load i32, i32* @j, align 4
  %Add142 = add i32 %Add140, %AccessLoad141
  %AccessLoad143 = load i32, i32* @k, align 4
  %Add144 = add i32 %Add142, %AccessLoad143
  %AccessLoad145 = load i32, i32* @l, align 4
  %Add146 = add i32 %Add144, %AccessLoad145
  %AccessLoad147 = load i32, i32* @m, align 4
  %Add148 = add i32 %Add146, %AccessLoad147
  %AccessLoad149 = load i32, i32* @n, align 4
  %Add150 = add i32 %Add148, %AccessLoad149
  %AccessLoad151 = load i32, i32* @o, align 4
  %Add152 = add i32 %Add150, %AccessLoad151
  %AccessLoad153 = load i32, i32* @p, align 4
  %Add154 = add i32 %Add152, %AccessLoad153
  %AccessLoad155 = load i32, i32* @q, align 4
  %Add156 = add i32 %Add154, %AccessLoad155
  ret i32 %Add156
}
