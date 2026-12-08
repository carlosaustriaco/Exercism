"""Functions to prevent a nuclear meltdown."""


def is_criticality_balanced(temperature, neutrons_emitted):
    return (temperature < 800) and (neutrons_emitted > 500) and (temperature * neutrons_emitted < 500000)


def reactor_efficiency(voltage, current, theoretical_max_power):
    generated_power = voltage * current
    efficency = generated_power / theoretical_max_power

    if efficency >= 0.8:
        return 'green'
    elif efficency >= 0.6:
        return 'orange'
    elif efficency >= 0.3:
        return 'red'
    else:
        return 'black'


def fail_safe(temperature, neutrons_produced_per_second, threshold):
    criticality = temperature * neutrons_produced_per_second

    if criticality < 0.9 * threshold:
        return 'LOW'
    elif (0.9 * threshold) <= criticality <= (1.1 * threshold):
        return 'NORMAL'
    else:
        return 'DANGER'
