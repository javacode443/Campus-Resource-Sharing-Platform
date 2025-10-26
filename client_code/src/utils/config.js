const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
			menuList:[
				{
					name: '评论互动',
					icon: 'icon-common2',
					child:[
						{
							name:'评论互动',
							url:'/index/forumList'
						},
					]
				},
				{
					name: '新闻资讯管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'公告信息',
							url:'/index/newsList'
						},
					]
				},
				{
					name: '资料分享管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'资料分享',
							url:'/index/ziliaofenxiangList'
						},
					]
				},
				{
					name: '资源文档管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'资源文档',
							url:'/index/ziyuanwendangList'
						},
					]
				},
				{
					name: '活动信息管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'活动信息',
							url:'/index/huodongxinxiList'
						},
					]
				},
			]
        }
    },
    getProjectName(){
        return {
            projectName: "校园资料分享平台"
        } 
    }
}
export default config
