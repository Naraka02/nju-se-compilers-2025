; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge24, %mainEntry
  br i1 true, label %WhileLoop, label %WhileMerge27

WhileLoop:                                        ; preds = %WhileCond
  %is_prime = alloca i32, align 4
  store i32 1, i32* %is_prime, align 4
  br label %WhileCond2

WhileCond2:                                       ; preds = %IfMerge, %WhileLoop
  br i1 false, label %WhileLoop6, label %WhileMerge

WhileLoop6:                                       ; preds = %WhileCond2
  br i1 true, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop6
  store i32 0, i32* %is_prime, align 4
  br label %WhileMerge

IfFalse:                                          ; preds = %WhileLoop6
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse
  br label %WhileCond2

WhileMerge:                                       ; preds = %IfTrue, %WhileCond2
  %AccessLoad10 = load i32, i32* %is_prime, align 4
  %Eq11 = icmp eq i32 %AccessLoad10, 1
  br i1 %Eq11, label %IfTrue12, label %IfFalse22

IfTrue12:                                         ; preds = %WhileMerge
  br i1 false, label %IfTrue17, label %IfFalse20

IfTrue17:                                         ; preds = %IfTrue12
  br label %IfMerge21

IfFalse20:                                        ; preds = %IfTrue12
  br label %IfMerge21

IfMerge21:                                        ; preds = %IfFalse20, %IfTrue17
  br label %IfMerge24

IfFalse22:                                        ; preds = %WhileMerge
  br label %IfMerge24

IfMerge24:                                        ; preds = %IfFalse22, %IfMerge21
  br label %WhileCond

WhileMerge27:                                     ; preds = %WhileCond
  br label %WhileCond28

WhileCond28:                                      ; preds = %IfMerge43, %WhileMerge27
  br i1 true, label %WhileLoop31, label %WhileMerge51

WhileLoop31:                                      ; preds = %WhileCond28
  br i1 true, label %IfTrue35, label %IfFalse39

IfTrue35:                                         ; preds = %WhileLoop31
  br label %IfMerge43

IfFalse39:                                        ; preds = %WhileLoop31
  br label %IfMerge43

IfMerge43:                                        ; preds = %IfFalse39, %IfTrue35
  br label %WhileCond28

WhileMerge51:                                     ; preds = %WhileCond28
  br label %WhileCond52

WhileCond52:                                      ; preds = %IfMerge69, %WhileMerge51
  br i1 true, label %WhileLoop56, label %WhileMerge70

WhileLoop56:                                      ; preds = %WhileCond52
  br i1 false, label %IfTrue63, label %IfFalse66

IfTrue63:                                         ; preds = %WhileLoop56
  br label %IfMerge69

IfFalse66:                                        ; preds = %WhileLoop56
  br label %IfMerge69

IfMerge69:                                        ; preds = %IfFalse66, %IfTrue63
  br label %WhileCond52

WhileMerge70:                                     ; preds = %WhileCond52
  br i1 false, label %IfTrue74, label %IfFalse78

IfTrue74:                                         ; preds = %WhileMerge70
  br label %IfMerge90

IfFalse78:                                        ; preds = %WhileMerge70
  br i1 false, label %IfTrue82, label %IfFalse86

IfTrue82:                                         ; preds = %IfFalse78
  br label %IfMerge89

IfFalse86:                                        ; preds = %IfFalse78
  br label %IfMerge89

IfMerge89:                                        ; preds = %IfFalse86, %IfTrue82
  br label %IfMerge90

IfMerge90:                                        ; preds = %IfMerge89, %IfTrue74
  br label %WhileCond91

WhileCond91:                                      ; preds = %IfMerge112, %IfMerge90
  br i1 false, label %WhileLoop94, label %WhileMerge113

WhileLoop94:                                      ; preds = %WhileCond91
  br i1 true, label %IfTrue98, label %IfFalse101

IfTrue98:                                         ; preds = %WhileLoop94
  br label %IfMerge112

IfFalse101:                                       ; preds = %WhileLoop94
  br i1 false, label %IfTrue105, label %IfFalse108

IfTrue105:                                        ; preds = %IfFalse101
  br label %IfMerge111

IfFalse108:                                       ; preds = %IfFalse101
  br label %IfMerge111

IfMerge111:                                       ; preds = %IfFalse108, %IfTrue105
  br label %IfMerge112

IfMerge112:                                       ; preds = %IfMerge111, %IfTrue98
  br label %WhileCond91

WhileMerge113:                                    ; preds = %WhileCond91
  ret i32 0
}
