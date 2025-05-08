include Makefile.git

ANTLR = java -jar /usr/local/lib/antlr-*-complete.jar -listener -visitor -long-messages
JAVAC = javac -g
JAVA = java

PFILE = $(shell find . -name "SysYParser.g4")
LFILE = $(shell find . -name "SysYLexer.g4")
JAVAFILE = $(shell find . -name "*.java")
ANTLRPATH = $(shell find /usr/local/lib -name "antlr-*-complete.jar")
LLVMPATH = /usr/local/lib/llvm-13.0.1-1.5.7.jar:/usr/local/lib/llvm-13.0.1-1.5.7-linux-x86_64.jar:/usr/local/lib/llvm-platform-13.0.1-1.5.7.jar
JAVACPPATH = /usr/local/lib/javacpp-1.5.7.jar:/usr/local/lib/javacpp-1.5.7-linux-x86_64.jar
KOTLINPATH = $(shell find /usr/local/lib -name "kotlin-*.jar")
LLVM4JPATH = $(shell find /usr/local/lib -name "llvm4j-*.jar")

export CLASSPATH = $(ANTLRPATH):$(LLVMPATH):$(JAVACPPATH):$(KOTLINPATH):$(LLVM4JPATH)

compile: antlr
	$(call git_commit,"make")
	mkdir -p classes
	$(JAVAC) -classpath $(CLASSPATH) $(JAVAFILE) -d classes

run: compile
	java -classpath ./classes:$(CLASSPATH) Main $(FILEPATH) $(ASMPATH)


antlr: $(LFILE) $(PFILE)
	$(ANTLR) $(PFILE) $(LFILE)

# test configuration
COMPILE_COMMAND := java -classpath ./classes:$(CLASSPATH) Main $(FILEPATH) $(ASMPATH)

TEST_DIR := tests/code-gen
EXPECT_DIR := $(TEST_DIR)/expect
OUTPUT_DIR := $(TEST_DIR)/out
TEST_EXT := .sy
TEST_FILES := $(shell find $(TEST_DIR) -name "*$(TEST_EXT)")
TEST_OUTPUTS := $(addprefix $(OUTPUT_DIR)/,$(notdir $(TEST_FILES:.sy=.out)))
TEST_MODE ?= OUTPUT  # OUTPUT/DIFF two modes
TIMEOUT := 10s

# make a output dir
$(shell mkdir -p $(OUTPUT_DIR))

.PHONY: test-all test-file
test-all: clean-out compile $(TEST_OUTPUTS) test-report

test-report:
	@printf "\n\033[34m=== 测试汇总 ===\033[0m\n"
	@printf "总测试用例数: %d\n" $(words $(TEST_FILES))
	@if [ "$(TEST_MODE)" = "DIFF" ]; then \
		pass=$$(find $(OUTPUT_DIR) -name "*.pass" | wc -l); \
		fail=$$(find $(OUTPUT_DIR) -name "*.fail" | wc -l); \
		warn=$$(find $(OUTPUT_DIR) -name "*.warn" | wc -l); \
		printf "\033[32m通过: %d\033[0m | \033[31m失败: %d\033[0m | \033[33m未配置预期: %d\033[0m\n" $$pass $$fail $$warn; \
	else \
		echo "原始输出模式结果保存在: $(OUTPUT_DIR)"; \
	fi

# single out file
$(OUTPUT_DIR)/%.out: $(TEST_DIR)/%.sy
	@printf "测试 \033[34m%-25s\033[0m ... " "$*"
	@-timeout $(TIMEOUT) $(COMPILE_COMMAND) $< > $@ 2>&1
	@if [ "$(TEST_MODE)" = "DIFF" ]; then \
		if [ -f "$(EXPECT_DIR)/$*.out" ]; then \
			if diff -q $@ $(EXPECT_DIR)/$*.out >/dev/null; then \
				printf "\033[32m✓ PASS\033[0m\n"; \
				touch $(OUTPUT_DIR)/$*.pass; \
			else \
				printf "\033[31m✗ FAIL\033[0m (差异文件: $*.diff)\n"; \
				diff -u $@ $(EXPECT_DIR)/$*.out > $(OUTPUT_DIR)/$*.diff || true; \
				touch $(OUTPUT_DIR)/$*.fail; \
			fi; \
		else \
			printf "\033[33m⚠ WARN\033[0m (缺少预期文件)\n"; \
			touch $(OUTPUT_DIR)/$*.warn; \
		fi; \
	else \
		printf "\033[34m→ 输出已保存\033[0m\n"; \
	fi

# single file test
test-file: compile
ifndef FILE
	$(error 请指定测试文件: make test-file FILE=path/to/test.sy)
endif
	@$(COMPILE_COMMAND) $(FILE) > $(OUTPUT_DIR)/$(basename $(notdir $(FILE))).out


test: compile
	@echo "旧测试目标已废弃，请使用："
	@echo "  make clean    clean掉所有的out文件来清除cache保证正确测试"
	@echo "  make test-all [TEST_MODE=DIFF]  测试全部用例[并且diff]"
	@echo "  make test-file FILE=path/to/file.sy"


# test: compile
# 	$(call git_commit, "test")
# 	nohup java -classpath ./classes:$(CLASSPATH) Main ./tests/test1.sy &


clean:
	rm -rf $(OUTPUT_DIR)
	rm -f src/*.tokens
	rm -f src/*.interp
	rm -f src/SysYLexer.java src/SysYParser.java src/SysYParserBaseListener.java src/SysYParserBaseVisitor.java src/SysYParserListener.java src/SysYParserVisitor.java
	rm -rf classes
	rm -rf out
	rm -rf src/.antlr

clean-out:
	rm -rf $(OUTPUT_DIR)/*

submit: compile
	git gc
	bash submit.sh


.PHONY: compile antlr test run clean submit clean-out
