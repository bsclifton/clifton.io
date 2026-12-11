echo "BUILDING"
bundle exec jekyll build
pushd .
cd _site
echo "PACKAGING"
tar -czf ../site.tar.gz .
popd
scp ./site.tar.gz brian@clifton.io:~/
echo "UPLOADING INSTALL SCRIPT"
scp ./install.sh brian@clifton.io:~/install_cliftonio.sh
rm site.tar.gz
echo "UPLOAD COMPLETE"
