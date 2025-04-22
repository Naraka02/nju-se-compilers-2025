TESTS := $(patsubst %.sy,%,$(wildcard *.sy))
TEST :=

all:
	@echo "Usage: 'make test TEST=test1' or 'make test-all'"


test:
	@cp $(TEST).sy $(TEST).c
	@gcc $(TEST).c -o $(TEST)
	@./$(TEST)
	@echo $$?
	@rm $(TEST) $(TEST).c
	
test-all:
	@echo "TESTS = $(TESTS)"
	@$(foreach test,$(TESTS), \
	echo "------------------------"; \
	echo "测试文件: $(test).sy"; \
	cp $(test).sy $(test).c; \
	gcc $(test).c -o $(test) && \
	./$(test);\
	echo "退出状态：$$?"; \
	rm -f $(test) $(test).c; \
	)

.PHONY: test-all test

