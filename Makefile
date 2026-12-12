CC     = gcc
CFLAGS = -Wall -std=c11
LDLIBS = -lm
TARGET = gaz_sim

all: $(TARGET)
$(TARGET): src/detection_gaz.c
	$(CC) $(CFLAGS) -o $@ $^ $(LDLIBS)
clean:
	rm -f $(TARGET)
run: all
	./$(TARGET)
.PHONY: all clean run
