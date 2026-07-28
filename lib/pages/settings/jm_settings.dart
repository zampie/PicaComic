part of pica_settings;

class SetJmComicsOrderController extends StateController{
  int settingsOrder;
  SetJmComicsOrderController(this.settingsOrder);
  late String value = appdata.settings[settingsOrder];

  void set(String v){
    value = v;
    appdata.settings[settingsOrder] = v;
    appdata.writeData();
    App.globalBack();
  }
}


class JmSettings extends StatefulWidget {
  const JmSettings(this.popUp, {Key? key}) : super(key: key);
  final bool popUp;

  @override
  State<JmSettings> createState() => _JmSettingsState();
}

class _JmSettingsState extends State<JmSettings> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          title: Text("禁漫天堂".tl),
        ),
        ListTile(
          leading: const Icon(Icons.favorite_border),
          title: Text("收藏夹中漫画排序模式".tl),
          trailing: Select(
            initialValue: int.parse(appdata.settings[42]),
            values: [
              "最新收藏".tl, "最新更新".tl
            ],
            onChange: (i){
              appdata.settings[42] = i.toString();
              appdata.updateSettings();
            },
          ),
        ),
        SelectSettingWithAppdata(
          icon: const Icon(Icons.domain),
          settingsIndex: 17,
          title: "Api Domain",
          options: ["分流1".tl, "分流2".tl, "分流3".tl, "分流4".tl],
          onChanged: () => JmNetwork().loginFromAppdata(),
        ),
        ListTile(
          leading: const Icon(Icons.image),
          title: Text("图片分流".tl),
          trailing: Select(
            initialValue: int.parse(appdata.settings[37]),
            values: [
              "分流1".tl,"分流2".tl,"分流3".tl,"分流4".tl, "分流5".tl, "分流6".tl
            ],
            onChange: (i){
              appdata.settings[37] = i.toString();
              appdata.updateSettings();
              JmNetwork().refreshImgHost();
            },
          ),
        ),
        ListTile(
          leading: const Icon(Icons.refresh),
          title: Text("刷新线路".tl),
          subtitle: Text("从服务器获取最新可用域名".tl),
          onTap: () async {
            showToast(message: "刷新中...".tl);
            await JmNetwork().refreshApiDomains();
            await JmNetwork().refreshImgHost();
            JmNetwork().loginFromAppdata();
            showToast(
                message: "当前线路: ".tl + JmNetwork.apiDomains.join(", "));
          },
        ),
        ListTile(
          leading: const Icon(Icons.dns),
          title: Text("自定义 API 域名".tl),
          subtitle: Text(
              appdata.settings[56] == "https://18comic.vip" || appdata.settings[56].isEmpty
                  ? "未设置".tl
                  : appdata.settings[56]),
          onTap: () => changeDomain(context),
        ),
      ],
    );
  }

  void changeDomain(BuildContext context){
    var controller = TextEditingController();

    void onFinished() {
      var text = controller.text;
      if(!text.contains("https://")){
        text = "https://$text";
      }
      App.globalBack();
      if(!text.isURL){
        showToast(message: "Invalid URL");
      }else {
        appdata.settings[56] = text;
        appdata.updateSettings();
        setState(() {});
        JmNetwork().loginFromAppdata();
      }
    }

    showDialog(context: context, builder: (context){
      return SimpleDialog(
        title: const Text("Change Domain"),
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            width: 400,
            child: TextField(
              decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Domain")
              ),
              controller: controller,
              onEditingComplete: onFinished,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(onPressed: onFinished, child: Text("完成".tl)),
              const SizedBox(width: 16,),
            ],
          )
        ],
      );
    });
  }
}