	iwctl	
	device list	
	station wlan0 scan	
	station wlan0 get-networks	
	station wlan0 connect movistar	
		
100M,4G,nG	cfdisk	select lable gpt
		station wlan0 scan
		
		
	mkswap /dev/sda2	
	mkfs.ext4 /dev/sda3	
	mkfs.fat -F 32 /dev/sda1	
		
		
	mount /dev/sda3 /mnt	
	mkdir -p /mnt/boot/efi	
	mount /dev/sda1 /mnt/boot/efi	
		
		
	lsblk	
	swapon /dev/sda2	
	pacstrap /mnt base linux linux-firmware sof-firmware base-devel grub  efibootmgr vim networkmanager	
	genfstab /mnt	
	genfstab /mnt > /mnt/etc/fstab	
	cat /mnt/etc/fstab	
		
		
		
		
	arch-chroot /mnt	
	lsblk	
	ln -sf /usr/share/zoneinfo/America/Lima /etc/localtime	
	date	
	hwclock --systohc	
	vim /etc/locale.gen	
		
		
		
		
	locale-gen	
	vim /etc/locale.conf	
	write LANG=en_US.UTF-8	
	vim /etc/vconsole.conf	
write	KEYMAP=us	
	vim /etc/hostname	docker
	passwd	
	useradd -m -G wheel -s /bin/bash luchks	
	passwd luchks	
	su luchks	
	sudo pacman -Syu	
	***	
	exit	
	EDITOR=vim visudo	
	%wheel ALL=(ALL) ALL	
	su luchks	
	sudo pacman -Syu	
	exit	
	systemctl enable NetworkManager	
	grub-install /dev/sda	
	grub-mkconfig -o /boot/grub/grub.cfg	
	umount -a	
	reboot	
	setfont -d	
	sudo systemctl enable sddm	
	sudo systemctl enable now sddm	
		
	sudo pacman -S neofetch; neofetch	
	https://github.com/JaKooLit/Arch-Hyprland.git	
		
	git clone --depth=1 https://github.com/JaKooLit/Arch-Hyprland.git ~/Arch-Hyprland	
	cd ~/Arch-Hyprland	
	chmod +x install.sh	
	./install.sh	