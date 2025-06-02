int main() {
    int a = 1;
    int b = 2;
    
    if (a < b) {  // 恒真
        if (b > a) {  // 恒真
            if (a != b) {  // 恒真
                if (b - a > 0) {  // 恒真
                    int c = 5;
                    if (c * 0 == 0) {  // 恒真
                        int d = 10;
                        if (d % 2 == 0) {  // 恒真
                            return a + b + c + d;  // 1+2+5+10=18
                        }
                    }
                }
            }
        }
    }
    return 0;
}