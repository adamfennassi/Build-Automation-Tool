CC=clang
CFLAGS=-ftest-coverage -O2
LDFLAGS=
EXEC=fakeProj

SRC_DIR=.
OBJ_DIR=obj
BCK_DIR=backup

SOURCES = main.c calc.c
OBJECTS = $(patsubst \%,$(OBJ_DIR)/\%,$(SOURCES:.c=.o))

all: $(EXEC)

$(EXEC): $(OBJECTS)
	$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(OBJ_DIR)
	$(CC) $(CFLAGS) -c -o $@ $<

clean:
	rm -rf $(OBJ_DIR)

fclean: clean
	rm -f $(EXEC)

re: fclean all

archive:
	@mkdir -p $(BCK_DIR)
	$(ZIP) $(ZIPFLAGS) $(BCK_DIR)/backup_$(shell date +"%Y%m%d%H%M%S").tar $(SRC_DIR)/* $(HEADERS_DIR)/* $(LIBS_DIR)/* $(EXEC)
	echo 'Backup archive generated.'

revert:
	$(UNZIP) $(UNZIPFLAGS) $(shell ls -t $(BCK_DIR)/*.tar | head -1) -C $(PROJECT_DIR)

num:
	@ls $(BCK_DIR)/*.tar | wc -l

delete:
	rm -f $(shell ls -t $(BCK_DIR)/*.tar | head -1)
