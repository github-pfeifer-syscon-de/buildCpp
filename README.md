# buildCpp

![buildCpp](buildCpp.png "buildCpp")

A simple build tool using meson & pacman.

## Linux
To build on (Lin)ux use :

As prerequisite genericImg is required so build/install this first:

to build use:
<pre>
meson setup build -Dprefix=/usr
cd build
meson compile
</pre>

The install/pacman step needs askpasscpp installed,
so this can't be tested from rundir 
(Alternative: use other graphical password util, in buildcpp.conf).

The settings file buildcpp.conf will be created with some values
that might not fit your needs adjust to your preferences 
(a config for settings this probably only once was not included). 

## Functions 

"Apply" will build the select project
"Forward" will git pull the select project
"Add" will create a basic Gtkmm-project 

The simple dependencies libxslt and its companion libxml were not sufficient 
for creating the non xml-files, so xalan-c xerces-c are now a requirement...  
(if you don't want to install those replace the used Template functions with dummies).

## Windows

Untested may need to switch:
<pre>
LineReaderData -> LineReaderChannel
</pre>