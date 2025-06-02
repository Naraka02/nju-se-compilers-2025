; ModuleID = 'module'
source_filename = "module"

@STATE = global i32 0
@COUNT = global i32 0

define i32 @main() {
mainEntry:
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfTrue, %IfFalse, %IfTrue5, %mainEntry
  %AccessLoad = load i32, i32* @COUNT, align 4
  %LT = icmp slt i32 %AccessLoad, 5
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* @STATE, align 4
  %Eq = icmp eq i32 %AccessLoad1, 0
  br i1 %Eq, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad2 = load i32, i32* %result, align 4
  %Add = add i32 %AccessLoad2, 1
  store i32 %Add, i32* %result, align 4
  store i32 1, i32* @STATE, align 4
  br label %WhileCond

IfFalse:                                          ; preds = %WhileLoop
  %AccessLoad3 = load i32, i32* @STATE, align 4
  %Eq4 = icmp eq i32 %AccessLoad3, 1
  br i1 %Eq4, label %IfTrue5, label %WhileCond

IfTrue5:                                          ; preds = %IfFalse
  %AccessLoad6 = load i32, i32* %result, align 4
  %Mul = mul i32 %AccessLoad6, 2
  store i32 %Mul, i32* %result, align 4
  store i32 0, i32* @STATE, align 4
  %AccessLoad7 = load i32, i32* @COUNT, align 4
  %Add8 = add i32 %AccessLoad7, 1
  store i32 %Add8, i32* @COUNT, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad11 = load i32, i32* %result, align 4
  ret i32 %AccessLoad11
}
