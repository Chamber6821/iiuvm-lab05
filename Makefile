BUILD_DIR = build
COMPILE_COMMANDS = $(BUILD_DIR)/compile_commands.json
CPP_FLAGS = -I./src/ --std=c++20 -static
GPP = x86_64-w64-mingw32-g++ $(CPP_FLAGS)
SOURCES = ./src/Device.cpp

.PHONE: app
app: $(BUILD_DIR)/main.exe

.PHONE: bear
bear:
	make clean
	mkdir -p $(dir $(COMPILE_COMMANDS))
	bear --output $(COMPILE_COMMANDS) -- make app

$(BUILD_DIR)/main.exe: src/main.cpp $(SOURCES) $(BUILD_DIR)
	$(GPP) -o $@ $< $(SOURCES) -lsetupapi -lhid
	
$(BUILD_DIR): %:
	mkdir $@

clean:
	rm -rf $(BUILD_DIR)

