int main() {
    int sum = 0;
    int i = 0;
    
    while (i < 3) {
        sum = sum + i;
        i = i + 1;
    }
    
    // 冗余条件
    if (sum > 0) {
        return sum;
    } else {
        return 0;
    }
}