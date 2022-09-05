
# make the Home.md file from _Sidebar.md cus its easier
home:
	@echo "Making Home.md from _Sidebar.md and .home"
	@cat .home > Home.md
	@tail -n +2 _Sidebar.md | sed -E "s/###\s(.*)/- [**\1**](\1)/g ; s/[0-9]*\.\s(.*)/\t- \1/g" >> Home.md
