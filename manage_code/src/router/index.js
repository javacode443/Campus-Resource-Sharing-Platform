	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import news from '@/views/news/list'
	import wendangleixing from '@/views/wendangleixing/list'
	import xuesheng from '@/views/xuesheng/list'
	import ziliaofenxiang from '@/views/ziliaofenxiang/list'
	import jiaoshi from '@/views/jiaoshi/list'
	import huodongxinxi from '@/views/huodongxinxi/list'
	import discussziyuanwendang from '@/views/discussziyuanwendang/list'
	import storeup from '@/views/storeup/list'
	import users from '@/views/users/list'
	import forum from '@/views/forum/list'
	import ziliaoleixing from '@/views/ziliaoleixing/list'
	import discussziliaofenxiang from '@/views/discussziliaofenxiang/list'
	import ziyuanwendang from '@/views/ziyuanwendang/list'
	import config from '@/views/config/list'
	import jiaoshiRegister from '@/views/jiaoshi/register'
	import jiaoshiCenter from '@/views/jiaoshi/center'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/jiaoshiCenter',
			name: '教师个人中心',
			component: jiaoshiCenter
		}
		,{
			path: '/news',
			name: '公告信息',
			component: news
		}
		,{
			path: '/wendangleixing',
			name: '文档类型',
			component: wendangleixing
		}
		,{
			path: '/xuesheng',
			name: '学生',
			component: xuesheng
		}
		,{
			path: '/ziliaofenxiang',
			name: '资料分享',
			component: ziliaofenxiang
		}
		,{
			path: '/jiaoshi',
			name: '教师',
			component: jiaoshi
		}
		,{
			path: '/huodongxinxi',
			name: '活动信息',
			component: huodongxinxi
		}
		,{
			path: '/discussziyuanwendang',
			name: '资源文档评论',
			component: discussziyuanwendang
		}
		,{
			path: '/storeup',
			name: '我的关注',
			component: storeup
		}
		,{
			path: '/users',
			name: '管理员',
			component: users
		}
		,{
			path: '/forum',
			name: '我的发布',
			component: forum
		}
		,{
			path: '/ziliaoleixing',
			name: '资料类型',
			component: ziliaoleixing
		}
		,{
			path: '/discussziliaofenxiang',
			name: '资料分享评论',
			component: discussziliaofenxiang
		}
		,{
			path: '/ziyuanwendang',
			name: '资源文档',
			component: ziyuanwendang
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		]
	},
	{
		path: '/jiaoshiRegister',
		name: '教师注册',
		component: jiaoshiRegister
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
