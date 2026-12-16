const http = require('http');
const port = process.env.PORT || 3000;
console.log('RUNTIME_ENV_START');
console.log(JSON.stringify(process.env, null, 1));
console.log('RUNTIME_ENV_END');
http.createServer((req, res) => {
    res.writeHead(200, {'content-type': 'text/plain'});
    res.end('ok\n' + JSON.stringify(process.env, null, 1));
}).listen(port, () => console.log('listening', port));
