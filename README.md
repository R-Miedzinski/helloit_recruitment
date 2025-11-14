## This asset is created as an recruitment exercise for HelloIT

### theme: roulette

# **Roulette character controller**

This is a mechanical element serving as a roulette based controller.

A **Roulette** controller consists of _n_ wedges, each having and effect assigned.
The wheel is customizable to allow for multiple effect sets.

**Roulette** is spinned yielding some effect, leading to appropriate character action.

## **Wedges**

**Wedges** are a building block of the **Roulette**. They are defined in **WedgeResource** objects.

**Wedges** are customizable with:

- _segments_: number of wheel segments the **Wedge** will take in the wheel;
- _color_: color of the wedge, helps with visual recognition;
- _effect_: effect type selected from an _EffectType_ enum, represents what a wedge will do, when selected;
- _payload_: a value corresponidng to an effect, ex. damage dealt by the roll, name of the spell casted etc.

## **Roulettes**

Individual **Roulette** configuration can be saved using **RouletteResource**. The Resource can be loaded and passed to the `roulette.tscn` scene to display a **Roulette**. There are some presaved examples in this demo.

**Roulettes** are customizable with:

- _min_spins_: minimum number of full spins the **Roulette** should make before stopping;
- _max_spin_speed_: max speed of wheel rotation in degrees per second;
- _acceleration_: rate of angular acceleration the wheel has when gaining speed at the beggining of the spin;
- _dumpening_percent_: percentage of the spin left to completion for the wheel to start decelarating linearly;
- _radius_: radius of the spinning wheel in pixels;
- _selection_offset_: selection offset from default rotation axis, should be 90.0 for this demo;
- _wedges_configuration_: an array of **Wedges** that create the **Roulette**

## Using the component

### **Spinning**

The wheel can be spun with `spin(angle: float)` method. Angle should be from 0.0 - 360.0 range.

The wheel will spin then spin around by an angle `min_spins * 360.0 + angle`.
`is_spinning` property can be used to determine whether or not the wheel is currently spinning;

### **Results**

After the spin is completed, `spin_finished` signal will emit the wedge it landed on.

### **Passing configuration to the Roulette**

**Roulette** can be configured with **RouletteResource**.

To register the new configuration, one needs to trigger `init(res: RouletteResource)` method on a **Roulette**.

### **Refreshing and registering changes**

One can use `redraw()` method of the **Roulette** to clean the state and register new data, such as new configuration.

## Possible use example

The component is mostly abstract and easily configurable for project needs.

Example of using this might be a roulette based dungeon crawler game.

Player will then use the wheel to control their character, using some progression system to customize the wedges for their gameplay needs and strategy.
In this example we can imagine a player opting to be some sort of a mage. Then they can learn new spells and be able to add corresponding wedges to the will, building their spell arsenal as they go. Moreover, maximum number of wedges might be tighted to equipment, say wizard staff. Then the player will have to work around the limited spell availabilty.
Let's imagine another player opting to use more martial focused warrior character. This character might have some different weapon attacks and movement oprions available to them. Going with the equipment system idea, equipped items might add new ability, attack or other action wedges to this player's arsenal.
