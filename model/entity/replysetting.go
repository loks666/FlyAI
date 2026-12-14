package entity

// ReplySetting persists the global opt-in for non-owner group replies.
type ReplySetting struct {
	Id      uint `json:"-" gorm:"primaryKey"`
	Enabled bool `json:"enabled" gorm:"not null;default:false"`
}

func (ReplySetting) TableName() string { return "t_reply_setting" }
