 I want a tool that will allow me to catalog the crafting supplies that I have. I want to keep track of how much of what kind of items I have then I want to be able to add a catalogue of patterns. Based off of patterns or based off of requirements entered manually I want to know if I have everything that I need on hand to complete a project.

 I think yarn and fabric should be separate tables. I think embroidery floss should also be a separate table. Patterns for things are going to have a lot of different types of requirements. I'm not sure yet if pattern should be stored in separate tables by craft or if it would make more sense to have them all in one table with a series of tags associated with each record.

 The initial implementation of this can be yarn as that is the most straightforward.

 Yarns
 - id
 - weight - fk
 - fibre - fk
 - color_type: fk solid, variegated, gradient
 - color_family: fk roygbv pink black white
 - grams/meter, float
 - meterage, float
 - accent (optional), text
 - name (optional) text
 - dye lot (optional) int

 YarnWeight
 id
 number int

 YarnType
 id
 name text
 weight fk

Fibre
id
name - cotton, bamboo, wool, acrylic, superwash
natural - bool
washable - bool

---
Patterns
- id
- name
- creator
- type
- weight
- meterage
- craft

Crafts
- crochet
- knitting
- sewing
- cross-stitch
- embroidery
- machine embroidery