import requests
import hashlib
import json
import sys

TOKEN = 'nfp_XvNk8DWY81ixrpCzz5WBr1o441j3mw8K3728'
SITE_ID = '987aacf9-8cf6-4887-a62d-60158c8494b0'  # uget-oral-training
SITE_URL = 'https://uget-oral-training.netlify.app'
HTML_FILE = r'D:\优盖特客户数据\外贸口语培训小程序\飞书微应用\training_app.html'

headers = {
    'Authorization': f'Bearer {TOKEN}',
    'Content-Type': 'application/json'
}

print('=== 外贸口语训练小程序 Netlify 部署 ===')
print(f'目标站点: {SITE_URL}')

# 读取文件
with open(HTML_FILE, 'rb') as f:
    content = f.read()

file_sha1 = hashlib.sha1(content).hexdigest()
print(f'文件大小: {len(content)} bytes')
print(f'文件SHA1: {file_sha1}')

# 步骤1: 创建部署（告知要上传的文件列表和SHA1）
print('\n[1/3] 创建部署任务...')
r1 = requests.post(
    f'https://api.netlify.com/api/v1/sites/{SITE_ID}/deploys',
    headers=headers,
    json={
        'files': {'/index.html': file_sha1},
        'async': False
    }
)
print(f'状态码: {r1.status_code}')

if r1.status_code not in [200, 201]:
    print(f'部署任务创建失败: {r1.text[:500]}')
    sys.exit(1)

deploy_result = r1.json()
deploy_id = deploy_result.get('id')
required_files = deploy_result.get('required', [])
print(f'部署ID: {deploy_id}')
print(f'需要上传: {required_files}')

# 步骤2: 上传文件内容
print('\n[2/3] 上传文件内容...')
if file_sha1 in required_files or not required_files:
    r2 = requests.put(
        f'https://api.netlify.com/api/v1/deploys/{deploy_id}/files/index.html',
        headers={
            'Authorization': f'Bearer {TOKEN}',
            'Content-Type': 'application/octet-stream'
        },
        data=content
    )
    print(f'上传状态码: {r2.status_code}')
    if r2.status_code not in [200, 201, 204]:
        print(f'上传失败: {r2.text[:300]}')
        sys.exit(1)
    print('文件上传成功！')
else:
    print('文件未变化，跳过上传')

# 步骤3: 等待部署完成
print('\n[3/3] 等待部署完成...')
import time
for i in range(20):
    time.sleep(3)
    r3 = requests.get(
        f'https://api.netlify.com/api/v1/deploys/{deploy_id}',
        headers=headers
    )
    if r3.status_code == 200:
        state = r3.json().get('state', 'unknown')
        print(f'  部署状态: {state}')
        if state == 'ready':
            break
        elif state in ['error', 'failed']:
            print('部署失败！')
            sys.exit(1)

print(f'\n=== 部署成功 ===')
print(f'访问地址: {SITE_URL}')
print(f'直接发给同事，不需要密码，Chrome/Edge 打开即用')
