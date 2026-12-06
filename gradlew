#!/usr/bin/env bash

##############################################################################
#
# Gradle start up script for UN*X
#
##############################################################################

# Add default JVM options here. You can also use JAVA_OPTS and GRADLE_OPTS to pass JVM options to this script.
DEFAULT_JVM_OPTS=""

# Use the maximum available, or set MAX_FD != -1 to use that value.
MAX_FD="maximum"

warn () {
    echo "$*"
}

die () {
    echo
    echo "$*"
    echo
    exit 1
}

# OS specific support (must be 'true' or 'false').
cygwin=false
msys=false
darwin=false
nonstop=false
case "`uname`" in
  CYGWIN*)
    cygwin=true
    ;;
  Darwin*)
    darwin=true
    ;;
  MINGW*)
    msys=true
    ;;
  NONSTOP*)
    nonstop=true
    ;;
esac

# Attempt to set APP_HOME

# Resolve links - $0 may be a link
APP="$0"

# Need this for relative symlinks.
while [ -h "$APP" ] ; do
  ls=`ls -ld "$APP"`
  link=`expr "$ls" : '.*-> \(.*\)$'`
  if expr "$link" : '/.*' > /dev/null; then
    APP="$link"
  else
    APP="`dirname "$APP"`/$link"
  fi
  done

APP_HOME=`dirname "$APP"`

# Make it fully qualified
APP_HOME=`cd "$APP_HOME" > /dev/null && pwd`

if [ -z "$APP_HOME" ] ; then
  ## //TODO the logic to handle this case has been removed
  die "Could not resolve symbolic links in path to script: $APP"
fi

# Determine the Java command to use to start the JVM.
if [ -n "$JAVA_HOME" ] ; then
  if [ -x "$JAVA_HOME/jre/sh/java" ] ; then
    # IBM's JDK on AIX uses strange locations for the executables
    JAVACMD="$JAVA_HOME/jre/sh/java"
  else
    JAVACMD="$JAVA_HOME/bin/java"
  fi
  if [ ! -x "$JAVACMD" ] ; then
    die "ERROR: JAVA_HOME is set to an invalid directory: $JAVA_HOME

Please set the JAVA_HOME variable in your environment to match the
location of your Java installation."
  fi
else
  JAVACMD="java"
  which java >/dev/null 2>&1 || die "ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH.

Please set the JAVA_HOME variable in your environment to match the
location of your Java installation."
fi

# Increase the maximum file descriptors if we can.

if [ "$cygwin" = "false" -a "$darwin" = "false" -a "$nonstop" = "false" ] ; then
  MAX_FD_LIMIT=`ulimit -H -n`
  if [ "$?" -eq 0 ] ; then
    if [ "$MAX_FD" = "maximum" -o "$MAX_FD" = "max" ] ; then
      # use the hard limit
      MAX_FD="$MAX_FD_LIMIT"
    fi
    ulimit -n "$MAX_FD"
    if [ "$?" -ne 0 ] ; then
      warn "Could not set maximum file descriptor limit: $MAX_FD"
    fi
  else
    warn "Could not query maximum file descriptor limit: $MAX_FD_LIMIT"
  fi
fi

# For Darwin, add options to specify how the application appears in the dock
if $darwin; then
  GRADLE_OPTS="$GRADLE_OPTS "-Xdock:name=Gradle;-Xdock:icon=$APP_HOME/media/gradle.icns"
fi

# For Cygwin, switch paths to Windows format before running java
if $cygwin ; then
  APP_HOME=`cygpath --path --mixed "$APP_HOME"`
  CLASSPATH=`cygpath --path --mixed "$CLASSPATH"`

  # We build the pattern for arguments to be converted via cygpath
  ROOTDIRSRAW=`find -L / -maxdepth 1 -mindepth 1 -type d 2>/dev/null`
  SEP=""
  for dir in $ROOTDIRSRAW ; do
    ROOTDIRS="$ROOTDIRS$SEP$dir"
    SEP="|"
  done
  OURCYGPATHT='['"$ROOTDIRS"']'

  # Add a user-defined pattern to the cygpath arguments
  if [ "$GRADLE_CYGPATHT" != "" ] ; then
    OURCYGPATHT="$OURCYGPATHT|$GRADLE_CYGPATHT"
  fi

  # Now convert the arguments - kludge to limit ourselves to /bin/sh
  i=0
  for arg in "$@" ; do
    CHECK=`echo "$arg"|egrep -c "$OURCYGPATHT"`
    CHECK2=`echo "$arg"|egrep -c "^-"
    # Don't translate -X* options.  If you have any that contain paths, use --gradle-user-home.
    if [ $CHECK -ne 0 ] && [ $CHECK2 -eq 0 ] ; then
      eval `echo args$i`="`cygpath --path --ignore --mixed "$arg"`"
    else
      eval `echo args$i`="$arg"
    fi
    i=`expr $i + 1`
  done
  case $i in
    (0) set -- ;;
    (1) set -- "$args0" ;;
    (2) set -- "$args0" "$args1" ;;
    (3) set -- "$args0" "$args1" "$args2" ;;
    (4) set -- "$args0" "$args1" "$args2" "$args3" ;;
    (5) set -- "$args0" "$args1" "$args2" "$args3" "$args4" ;;
    (6) set -- "$args0" "$args1" "$args2" "$args3" "$args4" "$args5" ;;
    (7) set -- "$args0" "$args1" "$args2" "$args3" "$args4" "$args5" "$args6" ;;
    (8) set -- "$args0" "$args1" "$args2" "$args3" "$args4" "$args5" "$args6" "$args7" ;;
    (9) set -- "$args0" "$args1" "$args2" "$args3" "$args4" "$args5" "$args6" "$args7" "$args8" ;;
  esac
fi

# For MSYS, switch paths to Windows format before running java
if $msys ; then
  APP_HOME=`(cd "$APP_HOME" && pwd -W)`
  CLASSPATH=`cygpath --path --windows "$CLASSPATH"`
  JAVACMD=`cygpath --unix "$JAVACMD"`

  # Now convert the arguments - kludge to limit ourselves to /bin/sh
  i=0
  for arg in "$@" ; do
    CHECK=`echo "$arg"|egrep -c "^[-/]"
    # Don't translate -X* options.  If you have any that contain paths, use --gradle-user-home.
    if [ $CHECK -eq 0 ] ; then
      eval `echo args$i`="`cygpath --path --windows "$arg"`"
    else
      eval `echo args$i`="$arg"
    fi
    i=`expr $i + 1`
  done
  case $i in
    (0) set -- ;;
    (1) set -- "$args0" ;;
    (2) set -- "$args0" "$args1" ;;
    (3) set -- "$args0" "$args1" "$args2" ;;
    (4) set -- "$args0" "$args1" "$args2" "$args3" ;;
    (5) set -- "$args0" "$args1" "$args2" "$args3" "$args4" ;;
    (6) set -- "$args0" "$args1" "$args2" "$args3" "$args4" "$args5" ;;
    (7) set -- "$args0" "$args1" "$args2" "$args3" "$args4" "$args5" "$args6" ;;
    (8) set -- "$args0" "$args1" "$args2" "$args3" "$args4" "$args5" "$args6" "$args7" ;;
    (9) set -- "$args0" "$args1" "$args2" "$args3" "$args4" "$args5" "$args6" "$args7" "$args8" ;;
  esac
fi

# For NONSTOP, switch paths to Windows format before running java
if $nonstop ; then
  # We build the pattern for arguments to be converted via cygpath
  ROOTDIRSRAW=`find -L / -maxdepth 1 -mindepth 1 -type d 2>/dev/null`
  SEP=""
  for dir in $ROOTDIRSRAW ; do
    ROOTDIRS="$ROOTDIRS$SEP$dir"
    SEP="|"
  done
  OURCYGPATHT='['"$ROOTDIRS"']'

  # Add a user-defined pattern to the cygpath arguments
  if [ "$GRADLE_CYGPATHT" != "" ] ; then
    OURCYGPATHT="$OURCYGPATHT|$GRADLE_CYGPATHT"
  fi

  # Now convert the arguments - kludge to limit ourselves to /bin/sh
  i=0
  for arg in "$@" ; do
    CHECK=`echo "$arg"|egrep -c "$OURCYGPATHT"`
    # Don't translate -X* options.  If you have any that contain paths, use --gradle-user-home.
    if [ $CHECK -ne 0 ] ; then
      eval `echo args$i`="`cygpath --path --ignore --windows "$arg"`"
    else
      eval `echo args$i`="$arg"
    fi
    i=`expr $i + 1`
  done
  case $i in
    (0) set -- ;;
    (1) set -- "$args0" ;;
    (2) set -- "$args0" "$args1" ;;
    (3) set -- "$args0" "$args1" "$args2" ;;
    (4) set -- "$args0" "$args1" "$args2" "$args3" ;;
    (5) set -- "$args0" "$args1" "$args2" "$args3" "$args4" ;;
    (6) set -- "$args0" "$args1" "$args2" "$args3" "$args4" "$args5" ;;
    (7) set -- "$args0" "$args1" "$args2" "$args3" "$args4" "$args5" "$args6" ;;
    (8) set -- "$args0" "$args1" "$args2" "$args3" "$args4" "$args5" "$args6" "$args7" ;;
    (9) set -- "$args0" "$args1" "$args2" "$args3" "$args4" "$args5" "$args6" "$args7" "$args8" ;;
  esac
fi

# Collect all arguments for the java command, following the shell quoting and substitution rules
all_args=""
for arg in "$@" ; do
  # Exclude the debug agent from the list of program arguments
  if [ "$arg" = "-agentlib:jdwp=transport=dt_socket,server=y,suspend=y,address=5005" ] ; then
    continue
  fi
  if [ -n "$all_args" ] ; then
    all_args="$all_args "
  fi
  # escape quotes
  p="`echo "$arg" | sed -e "s/'/'\\\\''/g"`"
  # quote if it contains spaces, tabs, or starts with a quote
  if [ "`echo "$p" | grep -c "[ \"\''\t]\