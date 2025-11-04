@tool
extends Resource
class_name BulletData

enum BulletType {
	GOSSIP, # 碎语
	GENDAN, # 言弹
}

@export var bullet_type: BulletType = BulletType.GOSSIP
@export var speed: float = 200.0
@export var text: String = "ABCD"
@export var label_settings: LabelSettings = null