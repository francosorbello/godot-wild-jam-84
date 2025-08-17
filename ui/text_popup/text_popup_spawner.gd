extends Marker2D

@export var animation_length = 1

func create_text(text : String, font_color : Color = Color.WHITE):
    var label = Label.new()
    
    var label_settings = LabelSettings.new()
    label_settings.font_color = font_color
    label_settings.font_size = 7
    label_settings.outline_size = 1
    label_settings.outline_color = Color.BLACK

    label.text = text
    label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
    label.label_settings = label_settings
    add_child(label)
    animate_label(label)

func animate_label(label : Label):
    var tween = create_tween()
    tween.tween_property(label,"position:y",position.y-15,animation_length)
    tween.tween_callback(func():
        label.queue_free()
    )
