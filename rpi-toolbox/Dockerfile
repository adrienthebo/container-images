ARG FEDORA_VERSION
FROM registry.fedoraproject.org/fedora-toolbox:$FEDORA_VERSION

ARG RPI_EEPROM_TAG=v2026.10.30-2712

# rpi-eeprom-config needs python3; rpi-eeprom-digest needs only sha256sum
# when no signing key is given
RUN dnf install -y python3 && dnf clean all

# Raspberry Pi EEPROM tools and bootloader images, at /opt/rpi-eeprom
RUN curl -fsSL "https://github.com/raspberrypi/rpi-eeprom/archive/refs/tags/${RPI_EEPROM_TAG}.tar.gz" \
      | tar -xz -C /opt && \
    mv "/opt/rpi-eeprom-${RPI_EEPROM_TAG#v}" /opt/rpi-eeprom && \
    ln -s /opt/rpi-eeprom/rpi-eeprom-config /opt/rpi-eeprom/rpi-eeprom-digest /usr/local/bin/
