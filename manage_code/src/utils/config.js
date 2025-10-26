const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
            // 退出到首页链接
            indexUrl: 'http://localhost:8080/cl6228294/front/index.html'
        }
    },
    getProjectName(){
        return {
            projectName: "校园资料分享平台"
        } 
    }
}
export default config
