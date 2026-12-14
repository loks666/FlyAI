package service

import (
	"github.com/loks666/FlyAI/client"
	"github.com/loks666/FlyAI/model/entity"
)

func GetReplySetting() (entity.ReplySetting, error) {
	setting := entity.ReplySetting{Id: 1}
	err := client.MySQL.FirstOrCreate(&setting, entity.ReplySetting{Id: 1}).Error
	return setting, err
}

func SaveReplySetting(enabled bool) (entity.ReplySetting, error) {
	setting, err := GetReplySetting()
	if err != nil {
		return setting, err
	}
	err = client.MySQL.Model(&setting).Update("enabled", enabled).Error
	setting.Enabled = enabled
	return setting, err
}

func NonOwnerRepliesEnabled() bool {
	setting, err := GetReplySetting()
	return err == nil && setting.Enabled
}
