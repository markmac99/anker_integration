# README for anker_integration

This folder contains configuration and other files for running the anker-mqtt gateway as a systemd user service,
to capture data from your Solarbank E5000 to an MQTT broker.

## Setup

* Clone  `anker-mqtt-gateway` to the host where you will run the software

``` bash
cd $HOME/src
git clone https://github.com/netwdev/anker-mqtt-gateway.git
```

* Create a miniconda environment named `anker` and install the required libraries with pip:

```bash
conda create -n anker python=3.14
conda activate anker
pip install -r $HOME/src/anker-mqtt-gateway/requirements.txt
```

* Clone this repo `anker_integration` to where you will maintain the configuration.

``` bash
git clone https://github.com/markmac99/anker_integration.git
```

* Using the Anker app, enable Modbus TCP by tapping on the `Settings` cog, then selecting `Third Party Control Settings`. Make a note of the IP address and port.
* On your MQ broker, create a user `ankergateway` and make a note of the password.
* Edit the hidden file `.env`. and replace the placeholders `ANKERIP` `MQHOST` and `MQPASSWORD`. The port and other details should already be correct.
* Edit `ankermq.service` and replace `DESTDIR` with the full path to `getLiveAnkerData.sh`.
* Edit `getLiveAnkerData` and replace `AMQDIR` with the full path to `anker-mqtt-gateway/app.py`
* Edit `installservice.sh` and replace `AMQDIR` with the full path to `anker-mqtt-gateway/`

* Finally, install and start the service

``` bash
bash ./installservice.sh
```

Note that it runs as a user-service.
