MAKE https://intra.42.fr GO TO YOUR WEBSITE:
Go into /etc/hosts and add a line:
127.0.0.1	intra.42.fr www.intra.42.fr

DOWNLOAD EXISTING PAGE INTO FILE:
wp option get page_on_front --allow-root
To get the index of that page
And then running
wp post get <index> --field=content --allow-root > <filename>
<index>: Index of the page you just received
<filename>: Name and extension of file to store as
(example:page.html)

CREATE PAGE BASED OF FILE
wp post create <filename> --post_type=page --post_status=publish
<filename>: Name and extension of file that holds content

CREATE HOMEPAGE AND STORE INDEX AS VARIABLE
PAGE_ID=$(wp post create homepage.html \
  --post_type=page \
  --post_status=publish \
  --post_title=Inception \
  --allow-root \
  --porcelain)

STORE INDEX OF PAGE WITH SPECIFIC TITLE
HOME_INDEX=$(wp post list \
  --post_type=page \
  --name="<name here>" \
  --field=ID \
  --allow-root)
<name here>: Title of the Page

UPLOAD IMAGE:
IMG_ID=$(wp media import <filepath> \
  --porcelain \
  --allow-root)



--porcelain:
Instead of outputting a message like:
Succes: Created Post 43.
it simply writes:
43

Only create file if it exists:
if [-z "$HOME_INDEX"] ; then
echo "Creating Homepage in Volume"
# Upload Image
IMG_ID=$(wp media import <filepath> \
  --porcelain \
  --allow-root)
IMG_PATH=$(wp post get $IMG_ID \
  --field=guid \
  --allow-root)
# Make Page reference Image
sed -i -e "s/REPLACE_ME_WITH_THE_IMG_ID/$IMG_ID/" ./tools/homepage.html
sed -i -e "s/REPLACE_ME_WITH_THE_IMG_PATH/$IMG_PATH/" ./tools/homepage.html
HOME_INDEX=$(wp post create homepage.html \
  --post_type=page \
  --post_status=publish \
  --post_title=Inception \
  --allow-root \
  --porcelain)
wp option update page_on_front $HOME_INDEX --allow-root
else
echo "Homepage already exists in Volume"
fi