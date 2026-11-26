#obj-$(CONFIG_BLOCKSYS_FS) += blocksys.o

THREADLIB = -lpthread
EXTRA_CFLAGS = -Wall -O2

obj-m := blocksys.o

all:	modules modules_install mklatency
	@echo Done

modules:
	make -C /lib/modules/$(shell uname -r)/build M=$(PWD) modules

modules_install:
	make -C /lib/modules/$(shell uname -r)/build M=$(PWD) modules_install

mklatency.c: version.h

mklatency.o: mklatency.c
	$(CC) $(EXTRA_CFLAGS) $^ -o $@ -c

mklatency: mklatency.o
	$(CC) $^ -o $@ $(THREADLIB)

clean:
	make -C /lib/modules/$(shell uname -r)/build M=$(PWD) clean
	@rm -f *.o Module.markers modules.order

tar:	clean
	@rm -f mklatency
	$(shell bn=`basename $$PWD`; cd ..; tar -zcf $$bn.tgz $$bn)
