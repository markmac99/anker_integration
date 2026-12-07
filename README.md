# README for anker_integration

This folder contains configuration and other files for running the anker-mqtt gateway to capture data from your Solarbank E5000 to an MQTT broker.

## Setup

Clone  `anker-mqtt-gateway` to the host where you will run the software

``` bash
cd $HOME/src
git clone https://github.com/netwdev/anker-mqtt-gateway.git
```

Create a miniconda environment named `anker` and install the requirements with pip:

```bash
conda create -n anker python=3.14
conda activate anker
pip install -r $HOME/src/anker-mqtt-gateway/requirements.txt
```

Clone this repo `anker_integration` to where you will maintain the configuration.

``` bash
git clone https://github.com/markmac99/anker_integration.git
```

Copy the below files from this repo to `$HOME/src/anker-mqtt-gateway`:

``` bash
getdata.sh
ankermq.service
installservice.sh
.env
```

Update the .env file with your Anker's IP address and the details of your MQ server.

Check that `ankermq.service` points to the correct location of `getdata.sh`.

Finally, install and start the service

``` bash
bash ./installservice.sh
```
