#!/usr/bin/dash
cd /home/user
export LD_LIBRARY_PATH=/usr/lib/x86_64-linux-gnu:/lib/x86_64-linux-gnu:/usr/share/swirl-mc/lib
L=/home/user/.minecraft/libraries
exec > /home/user/minecraft.log 2>&1
CP=
N=0
for f in "$L"/*/*/*.jar "$L"/*/*/*/*.jar "$L"/*/*/*/*/*.jar "$L"/*/*/*/*/*/*.jar "$L"/*/*/*/*/*/*/*.jar; do
  [ -f "$f" ] || continue
  case "$f" in
    */org/lwjgl/*/3.2.2/*) ;;
    */org/lwjgl/*) continue ;;
  esac
  CP="$CP$f:"
  N=$((N+1))
done
GAME=/home/user/.minecraft/versions/1.16.5/1.16.5.jar
[ -f "$GAME" ] || GAME=$L/com/mojang/minecraft/1.16.5/minecraft-1.16.5-client.jar
echo "DEBUG jars found: $N"
echo "DEBUG game jar: $GAME"
J=$L/net/sf/jopt-simple/jopt-simple/5.0.3/jopt-simple-5.0.3.jar
if [ -f "$J" ]; then echo "DEBUG jopt: found"; else echo "DEBUG jopt: MISSING at $J"; fi
exec /usr/share/swirl-mc/jre/bin/java -Xmx1G -XX:+UseSerialGC -Xshare:off -XX:-UsePerfData -Dlog4j2.formatMsgNoLookups=true -Djava.net.preferIPv4Stack=true -Duser.home=/home/user -Duser.name=swirl -Dorg.lwjgl.librarypath=/usr/share/swirl-mc/natives -Djava.library.path=/usr/share/swirl-mc/natives -Dorg.lwjgl.glfw.libname=/usr/share/swirl-mc/libglfw.so.3 -Dorg.lwjgl.opengl.libname=/usr/share/swirl-mc/libglfw.so.3 -cp "$CP$GAME" net.minecraft.client.main.Main --username Player --version 1.16.5 --gameDir /home/user/.minecraft --assetsDir /home/user/.minecraft/assets --assetIndex 1.16 --uuid 00000000000000000000000000000000 --accessToken 0 --userType legacy --versionType release
