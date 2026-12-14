package app

import (
	"github.com/gin-gonic/gin"
	"github.com/loks666/FlyAI/service"
	"net/http"
)

func GetReplySetting(ctx *gin.Context) {
	setting, err := service.GetReplySetting()
	if err != nil {
		ctx.JSON(http.StatusInternalServerError, gin.H{"message": "读取回复开关失败"})
		return
	}
	ctx.JSON(http.StatusOK, setting)
}

func UpdateReplySetting(ctx *gin.Context) {
	var request struct {
		Enabled *bool `json:"enabled" binding:"required"`
	}
	if err := ctx.ShouldBindJSON(&request); err != nil {
		ctx.JSON(http.StatusBadRequest, gin.H{"message": "请提供回复开关状态"})
		return
	}
	setting, err := service.SaveReplySetting(*request.Enabled)
	if err != nil {
		ctx.JSON(http.StatusInternalServerError, gin.H{"message": "保存回复开关失败"})
		return
	}
	ctx.JSON(http.StatusOK, setting)
}
