make -C plugins/
mkdir -p .testroot
pushd .testroot
ln -s ../lomiri-compat/qml compat
ln -s ../qml/*.qml .
ln -s ../qml/sprites .
ln -s ../qml/boards .
ln -s ../qml/sfx .
ln -s ../assets/logo.png cover-background.png
ln -s ../SailfishOS/harbour-amazons.qml
mkdir -p plugins/Amazons
pushd plugins/Amazons
ln -s ../../../plugins/Amazons/qmldir .
ln -s ../../../plugins/Amazons/Amazons/*so .
popd
qmlscene -P $PWD/plugins -I $PWD/plugins -I $PWD harbour-amazons.qml
popd
