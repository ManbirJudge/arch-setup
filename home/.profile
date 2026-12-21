ANDROID_HOME=$HOME/Android/Sdk
export ANDROID_HOME

PATH=$HOME/.local/bin:$PATH
PATH=$HOME/bin:$PATH
PATH=$HOME/.cargo/bin:$PATH
PATH==$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools:$PATH
PATH=$HOME/android-studio/bin:$PATH
export PATH

LD_LIBRARY_PATH=/usr/local/lib
export LD_LIBRARY_PATH

export QT_QPA_PLATFORMTHEME=qt5ct
