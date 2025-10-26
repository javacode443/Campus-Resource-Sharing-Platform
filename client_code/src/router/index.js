import { createRouter, createWebHashHistory } from 'vue-router'
import index from '../views'
import home from '../views/pages/home.vue'
import AboutView from '../views/pages/AboutView.vue'
import login from '../views/pages/login.vue'
import forumList from '@/views/pages/forum/list'
import newsList from '@/views/pages/news/list'
import xueshengList from '@/views/pages/xuesheng/list'
import xueshengDetail from '@/views/pages/xuesheng/formModel'
import xueshengAdd from '@/views/pages/xuesheng/formAdd'
import xueshengRegister from '@/views/pages/xuesheng/register'
import xueshengCenter from '@/views/pages/xuesheng/center'
import jiaoshiList from '@/views/pages/jiaoshi/list'
import jiaoshiDetail from '@/views/pages/jiaoshi/formModel'
import jiaoshiAdd from '@/views/pages/jiaoshi/formAdd'
import ziliaoleixingList from '@/views/pages/ziliaoleixing/list'
import ziliaoleixingDetail from '@/views/pages/ziliaoleixing/formModel'
import ziliaoleixingAdd from '@/views/pages/ziliaoleixing/formAdd'
import ziliaofenxiangList from '@/views/pages/ziliaofenxiang/list'
import ziliaofenxiangDetail from '@/views/pages/ziliaofenxiang/formModel'
import ziliaofenxiangAdd from '@/views/pages/ziliaofenxiang/formAdd'
import storeupList from '@/views/pages/storeup/list'
import wendangleixingList from '@/views/pages/wendangleixing/list'
import wendangleixingDetail from '@/views/pages/wendangleixing/formModel'
import wendangleixingAdd from '@/views/pages/wendangleixing/formAdd'
import ziyuanwendangList from '@/views/pages/ziyuanwendang/list'
import ziyuanwendangDetail from '@/views/pages/ziyuanwendang/formModel'
import ziyuanwendangAdd from '@/views/pages/ziyuanwendang/formAdd'
import huodongxinxiList from '@/views/pages/huodongxinxi/list'
import huodongxinxiDetail from '@/views/pages/huodongxinxi/formModel'
import huodongxinxiAdd from '@/views/pages/huodongxinxi/formAdd'
import menuList from '@/views/pages/menu/list'
import menuDetail from '@/views/pages/menu/formModel'
import menuAdd from '@/views/pages/menu/formAdd'
import discussziliaofenxiangList from '@/views/pages/discussziliaofenxiang/list'
import discussziliaofenxiangDetail from '@/views/pages/discussziliaofenxiang/formModel'
import discussziliaofenxiangAdd from '@/views/pages/discussziliaofenxiang/formAdd'
import discussziyuanwendangList from '@/views/pages/discussziyuanwendang/list'
import discussziyuanwendangDetail from '@/views/pages/discussziyuanwendang/formModel'
import discussziyuanwendangAdd from '@/views/pages/discussziyuanwendang/formAdd'

const routes = [{
		path: '/',
		redirect: '/index/home'
	},
	{
		path: '/index',
		component: index,
		children: [{
			path: 'home',
			component: home
		}, {
			path: 'AboutView',
			component: AboutView
		}
		, {
			path: 'forumList',
			component: forumList
		}
		, {
			path: 'newsList',
			component: newsList
		}
		, {
			path: 'xueshengList',
			component: xueshengList
		}, {
			path: 'xueshengDetail',
			component: xueshengDetail
		}, {
			path: 'xueshengAdd',
			component: xueshengAdd
		}
		, {
			path: 'xueshengCenter',
			component: xueshengCenter
		}
		, {
			path: 'jiaoshiList',
			component: jiaoshiList
		}, {
			path: 'jiaoshiDetail',
			component: jiaoshiDetail
		}, {
			path: 'jiaoshiAdd',
			component: jiaoshiAdd
		}
		, {
			path: 'ziliaoleixingList',
			component: ziliaoleixingList
		}, {
			path: 'ziliaoleixingDetail',
			component: ziliaoleixingDetail
		}, {
			path: 'ziliaoleixingAdd',
			component: ziliaoleixingAdd
		}
		, {
			path: 'ziliaofenxiangList',
			component: ziliaofenxiangList
		}, {
			path: 'ziliaofenxiangDetail',
			component: ziliaofenxiangDetail
		}, {
			path: 'ziliaofenxiangAdd',
			component: ziliaofenxiangAdd
		}
		, {
			path: 'storeupList',
			component: storeupList
		}
		, {
			path: 'wendangleixingList',
			component: wendangleixingList
		}, {
			path: 'wendangleixingDetail',
			component: wendangleixingDetail
		}, {
			path: 'wendangleixingAdd',
			component: wendangleixingAdd
		}
		, {
			path: 'ziyuanwendangList',
			component: ziyuanwendangList
		}, {
			path: 'ziyuanwendangDetail',
			component: ziyuanwendangDetail
		}, {
			path: 'ziyuanwendangAdd',
			component: ziyuanwendangAdd
		}
		, {
			path: 'huodongxinxiList',
			component: huodongxinxiList
		}, {
			path: 'huodongxinxiDetail',
			component: huodongxinxiDetail
		}, {
			path: 'huodongxinxiAdd',
			component: huodongxinxiAdd
		}
		, {
			path: 'menuList',
			component: menuList
		}, {
			path: 'menuDetail',
			component: menuDetail
		}, {
			path: 'menuAdd',
			component: menuAdd
		}
		, {
			path: 'discussziliaofenxiangList',
			component: discussziliaofenxiangList
		}, {
			path: 'discussziliaofenxiangDetail',
			component: discussziliaofenxiangDetail
		}, {
			path: 'discussziliaofenxiangAdd',
			component: discussziliaofenxiangAdd
		}
		, {
			path: 'discussziyuanwendangList',
			component: discussziyuanwendangList
		}, {
			path: 'discussziyuanwendangDetail',
			component: discussziyuanwendangDetail
		}, {
			path: 'discussziyuanwendangAdd',
			component: discussziyuanwendangAdd
		}
		]
	},
	{
		path: '/login',
		component: login
	}
	,{
		path: '/xueshengRegister',
		component: xueshengRegister
	}
]

const router = createRouter({
  history: createWebHashHistory(process.env.BASE_URL),
  routes
})

export default router
