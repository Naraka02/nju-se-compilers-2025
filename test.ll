int main() {
    int x = 8;
    int y = 16;
    
    if (x * 2 == y) {  // 16==16→恒真
        if (y / x == 2) { // 2==2→恒真
            if (x + y == 24) { // 24==24→恒真
                return x * y;   // 128
            }
        }
    }
    
    return 0; // 死代码
}