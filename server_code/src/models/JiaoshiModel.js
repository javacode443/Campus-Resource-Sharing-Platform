import { Sequelize, DataTypes } from 'sequelize'
import moment from 'moment'
import sequelize from './sequelize'

// 教师
const JiaoshiModel = sequelize.define('JiaoshiModel', {
	id: {
		type: DataTypes.BIGINT,
		primaryKey: true,
		autoIncrement: true,
		allowNull: false,
		comment: '主键id'
	},
	jiaoshigonghao: {
		type: DataTypes.STRING,
		defaultValue: '',
		allowNull: true,
		comment: '教师工号'
	},
	jiaoshimima: {
		type: DataTypes.STRING,
		defaultValue: '',
		allowNull: true,
		comment: '教师密码'
	},
	jiaoshixingming: {
		type: DataTypes.STRING,
		defaultValue: '',
		allowNull: true,
		comment: '教师姓名'
	},
	touxiang: {
		type: DataTypes.TEXT,
		defaultValue: '',
		allowNull: true,
		comment: '头像'
	},
	xingbie: {
		type: DataTypes.STRING,
		defaultValue: '',
		allowNull: true,
		comment: '性别'
	},
	lianxidianhua: {
		type: DataTypes.STRING,
		defaultValue: '',
		allowNull: true,
		comment: '联系电话'
	},
	addtime: {
  		type: DataTypes.DATE,
  		defaultValue: DataTypes.NOW,
    	allowNull: false,
    	get() {
            return moment(this.getDataValue('addtime')).format('YYYY-MM-DD HH:mm:ss')
        },
		comment: '添加时间'
	}
}, {
	timestamps: false,
	freezeTableName: true,
	tableName: 'jiaoshi'
})

export default JiaoshiModel
