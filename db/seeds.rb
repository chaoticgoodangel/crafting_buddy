weight_names = [
    { number: 0, name: "Thread" },
    { number: 0, name: "Cobweb" },
    { number: 0, name: "Lace" },
    { number: 0, name: "Light Fingering" },
    { number: 1, name: "Fingering" },
    { number: 2, name: "Sport" },
    { number: 3, name: "DK" },
    { number: 4, name: "Worsted" },
    { number: 4, name: "Aran" },
    { number: 5, name: "Bulky" },
    { number: 6, name: "Super Bulky" },
    { number: 7, name: "Jumbo" },
]

weight_categories = [
    { number: 0, category: "Lace" },
    { number: 1, category: "Super Fine" },
    { number: 2, category: "Fine" },
    { number: 3, category: "Light" },
    { number: 4, category: "Medium" },
    { number: 5, category: "Bulky" },
    { number: 6, category: "Super Bulky" },
    { number: 7, category: "Jumbo" }
]

weight_names.each do |weight|
    YarnWeight.find_or_create_by!(
        name: weight[:name],
        number: weight[:number],
        category: weight_categories[weight[:number]][:category]
    )
end

