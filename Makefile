LUA = lua53
FILE = sets.lua

run:
	$(LUA)

test:
	$(LUA) -e "dofile('$(FILE)'); \
	set1 = newSet(); \
	set2 = newSet(); \
	add(set1, 'A'); \
	add(set1, 'B'); \
	add(set1, 'C'); \
	add(set1, 'D'); \
	add(set2, 'B'); \
	add(set2, 'C'); \
	add(set2, 'E'); \
	add(set2, 'F'); \
	local commonSetResult = intersect(set1, set2); \
	local unionSetResult = union(set1, set2); \
	local differenceSetResult = difference(set2, set1); \
	show(commonSetResult); \
	show(unionSetResult); \
	show(differenceSetResult); \
	show(set1); \
	"

clean:
	@echo Nothing to clean