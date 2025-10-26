import { Router } from 'express'
import UsersController from './Users'
import FileController from './File'
import ConfigController from './Config'
import CommonController from './Common'
import ForumController from './Forum'
import NewsController from './News'
import XueshengController from './Xuesheng'
import JiaoshiController from './Jiaoshi'
import ZiliaoleixingController from './Ziliaoleixing'
import ZiliaofenxiangController from './Ziliaofenxiang'
import StoreupController from './Storeup'
import WendangleixingController from './Wendangleixing'
import ZiyuanwendangController from './Ziyuanwendang'
import HuodongxinxiController from './Huodongxinxi'
import MenuController from './Menu'
import DiscussziliaofenxiangController from './Discussziliaofenxiang'
import DiscussziyuanwendangController from './Discussziyuanwendang'

export default ({ config, db }) => {
	let api = Router()

	api.use('/users', UsersController({ config, db }))

	api.use('/file', FileController({ config, db }))

	api.use('/config', ConfigController({ config, db }))

	api.use('/', CommonController({ config, db }))

	api.use('/config', ConfigController({ config, db }))

	api.use('/users', UsersController({ config, db }))

	api.use('/forum', ForumController({ config, db }))

	api.use('/news', NewsController({ config, db }))

	api.use('/xuesheng', XueshengController({ config, db }))

	api.use('/jiaoshi', JiaoshiController({ config, db }))

	api.use('/ziliaoleixing', ZiliaoleixingController({ config, db }))

	api.use('/ziliaofenxiang', ZiliaofenxiangController({ config, db }))

	api.use('/storeup', StoreupController({ config, db }))

	api.use('/wendangleixing', WendangleixingController({ config, db }))

	api.use('/ziyuanwendang', ZiyuanwendangController({ config, db }))

	api.use('/huodongxinxi', HuodongxinxiController({ config, db }))

	api.use('/menu', MenuController({ config, db }))

	api.use('/discussziliaofenxiang', DiscussziliaofenxiangController({ config, db }))

	api.use('/discussziyuanwendang', DiscussziyuanwendangController({ config, db }))

	return api
}
