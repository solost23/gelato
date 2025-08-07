class BaseApi {
  final String domain; 
  final Map<String, String> headers;
  final String platform;  

  BaseApi({
    this.domain = 'https://coffee.htcbot.com', 
    Map<String, String>? headers,  
    this.platform = 'admin', 
  }) : headers = {
          'Content-Type': 'application/json', 
          'Accept': '*/*', 
          'Accept-Encoding': 'identity',  // 禁用压缩 
          'Connection': 'keep-alive', 
          ...?headers, // 合并自定义 headers
  }; 
}
