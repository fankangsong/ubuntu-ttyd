运行ttyd在Docker容器中。了解[ttyd](https://github.com/tsl0922/ttyd)

## 部署

修改deploy.sh脚本中：

- `YOUR_PASSWD`:登录密码
- `VERSION`:本地构建的镜像版本号
- `2288`:网页访问ttyd的端口号

## 构建镜像

```
bash build.sh
```