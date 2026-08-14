# SparkFun AS7265x Spectral Sensor Enclosure

A 3D-printable, fully parametric OpenSCAD enclosure designed specifically for the **SparkFun Spectral Sensor Triad (AS7265x)**.

This enclosure was explicitly engineered for taking surface reflectance measurements (such as plant leaves). It features a precisely calculated internal volume that places the sample exactly 15 mm away from the sensor array, allowing the built-in LEDs to evenly illuminate the target while capturing the full 40-degree field of view (FOV) from all three sensor chips.

<img src="as7265x.png" alt="drawing" height="200"/>

## Features
* **Optimized Focal Distance:** 15 mm sensor-to-sample distance to prevent FOV clipping while maintaining high signal strength.
* **Sample Alignment Lip:** A 2 mm raised lip on the top of the lid acts as a physical guide to perfectly center your sample (e.g., a plant leaf) and shield the sensors from ambient room light leaking in from the sides.
* **Qwiic Connector Access:** A perfectly aligned side-port to route standard Qwiic/I2C cables to your microcontroller.
* **Secure Mounting:** Internal 6.5 mm standoffs with pilot holes properly dimensioned for securely tapping M3 screws.
* **Friction-Fit Lid:** A snap-on lid that holds tight without hardware but removes easily for sensor access.
* **Printer-Friendly Tolerances:** Built-in 2.0 mm total clearance (1.0 mm per side) ensures the PCB drops in smoothly, compensating for common FDM printing artifacts like "elephant's foot" or slight over-extrusion.

## Hardware Requirements
* 1x [SparkFun Spectral Sensor Triad (AS7265x)](https://www.sparkfun.com/sparkfun-triad-spectroscopy-sensor-as7265x-qwiic.html)
* 4x M3 Screws (6mm or 8mm length recommended)
* 1x Qwiic / 4-pin JST-SH Cable
* 3D Printer and Filament (Matte black PLA/PETG is highly recommended to minimize internal light reflection).

## Software Requirements
* [OpenSCAD](https://openscad.org/)

## Assembly Instructions
1. **Print the Parts:** Generate the `.stl` files from the provided OpenSCAD script. Print both the base and the lid.
2. **Mount the PCB:** Drop the AS7265x board into the base cavity. It should easily slide onto the four mounting posts.
3. **Fasten:** Drive the four M3 screws into the standoff pilot holes to secure the board. The plastic will self-tap.
4. **Connect:** Plug your Qwiic cable through the right-side port and into the sensor.
5. **Measure:** Place your sample (e.g., a plant leaf) over the top aperture, resting it inside the raised alignment lip. *Tip: For slightly translucent targets like leaves, place a piece of matte black cardstock behind the sample to prevent background light interference.*

## Reference
* [Eagle Files](https://cdn.sparkfun.com/assets/8/6/1/4/1/Qwiic_Spectral_Sensor-AS7265x.zip)

## License
This project is licensed under the MIT License. See the LICENSE file for details.

