# MATLAB Codes – Nyrio 6-DOF Serial Robot

This folder contains MATLAB scripts and functions developed for the
**Nyrio 6 Degrees of Freedom (6-DOF) serial robot**.

The codes implement **kinematic, velocity, and acceleration models**
using standard robotics formulations.

---

## Project Overview

The MATLAB implementation covers:
- **Direct (Forward) and Inverse Kinematics**
- **Direct and Inverse Velocity Models**
- **Direct Acceleration Model**
- Orientation representation using **Euler angles** and **Roll–Pitch–Yaw (RPY) angles**
- Joint limit validation for the Nyrio robot

The code is modular, well-structured, and suitable for educational and research purposes.

---

## Scripts

The scripts implement the main robot models:

### 🔹 Direct (Forward) Kinematics
- Computes the end-effector position and orientation
- Based on **Denavit–Hartenberg (DH) parameters**

### 🔹 Inverse Kinematics
- Computes joint angles corresponding to a desired end-effector pose
- Validates solutions against joint limits

### 🔹 Direct Velocity Model
- Maps joint velocities to end-effector linear and angular velocities
- Uses the robot Jacobian matrix

### 🔹 Inverse Velocity Model
- Computes joint velocities from a desired end-effector velocity

### 🔹 Direct Acceleration Model
- Computes end-effector acceleration from joint velocities and accelerations
- Includes Jacobian and its time derivative

Scripts are used to run simulations, test robot configurations,
and demonstrate the kinematic models.

To run a script:
```matlab
run('script_name.m')
