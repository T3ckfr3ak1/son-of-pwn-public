#!/bin/bash -e

on_chroot <<- EOF
	set -e
	mkdir -p /var/log/communitywatch /var/lib/communitywatch
	python3 -m venv /opt/communitywatch/sensor-venv
	/opt/communitywatch/sensor-venv/bin/pip install --upgrade pip setuptools wheel
	/opt/communitywatch/sensor-venv/bin/pip install /opt/communitywatch/sensor-src
	ln -sf /etc/systemd/system/communitywatch-provision-ap.service \
		/etc/systemd/system/multi-user.target.wants/communitywatch-provision-ap.service
	ln -sf /etc/systemd/system/communitywatch-sensor.service \
		/etc/systemd/system/multi-user.target.wants/communitywatch-sensor.service
EOF
