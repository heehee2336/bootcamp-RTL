################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../src/driver/spi_fnd/spi_fnd.c 

OBJS += \
./src/driver/spi_fnd/spi_fnd.o 

C_DEPS += \
./src/driver/spi_fnd/spi_fnd.d 


# Each subdirectory must supply rules for building sources it contributes
src/driver/spi_fnd/%.o: ../src/driver/spi_fnd/%.c
	@echo 'Building file: $<'
	@echo 'Invoking: MicroBlaze gcc compiler'
	mb-gcc -Wall -O0 -g3 -c -fmessage-length=0 -MT"$@" -ID:/LeeSH/RTL/20261130_SPI_Master_Slave_MiniProject/vitis/design_1_wrapper/export/design_1_wrapper/sw/design_1_wrapper/standalone_domain/bspinclude/include -mlittle-endian -mcpu=v11.0 -mxl-soft-mul -Wl,--no-relax -ffunction-sections -fdata-sections -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


