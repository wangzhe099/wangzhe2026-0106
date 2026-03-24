from PIL import Image, ImageDraw, ImageFont
import random

# 创建图片
width, height = 1080, 1080
image = Image.new('RGB', (width, height), color='#1a1a2e')
draw = ImageDraw.Draw(image)

# 定义颜色方案
colors = {
    'primary': '#4ecca3',      # 青绿色
    'accent': '#fca311',       # 橙色
    'purple': '#9d4edd',       # 紫色
    'white': '#ffffff',
    'light': '#e0e0e0',
    'dark': '#16213e'
}

# 绘制背景渐变效果（模拟）
for i in range(height):
    alpha = int(255 * (i / height) * 0.15)
    color = f'#{26:02x}{26:02x}{46 + int(i * 0.03):02x}'
    draw.rectangle([0, i, width, i + 1], fill=color)

# 绘制装饰性圆圈
for _ in range(20):
    x = random.randint(0, width)
    y = random.randint(0, height)
    radius = random.randint(10, 60)
    alpha = random.randint(10, 40)
    color = random.choice([colors['primary'], colors['accent'], colors['purple']])
    # 简化透明度处理
    draw.ellipse([x - radius, y - radius, x + radius, y + radius],
                  fill=color, outline=color)

# 绘制0到1的路径示意图
start_x, start_y = 180, 750
end_x, end_y = 900, 750

# 绘制路径
path_points = []
for i in range(100):
    t = i / 99
    x = start_x + (end_x - start_x) * t
    y = start_y - 100 * (1 - (t - 0.5) ** 4)  # 曲线路径
    path_points.append((x, y))

for i in range(len(path_points) - 1):
    draw.line([path_points[i], path_points[i + 1]],
              fill=colors['primary'], width=4)

# 在路径上绘制关键节点
nodes = [0, 25, 50, 75, 99]
labels = ['不会', '尝试', '突破', '成长', '会']
for node in nodes:
    x, y = path_points[node]
    # 绘制节点圆
    draw.ellipse([x - 15, y - 15, x + 15, y + 15],
                  fill=colors['accent'], outline=colors['white'], width=3)
    # 绘制标签
    draw.text((x - 15, y + 25), labels[nodes.index(node)],
              fill=colors['white'])

# 主标题
title_lines = ['从不会到会', '才是最难的']
y_offset = 200

# 尝试使用中文字体
try:
    # 尝试常见的中文字体
    font_large = ImageFont.truetype("msyh.ttc", 72)
    font_medium = ImageFont.truetype("msyh.ttc", 48)
    font_small = ImageFont.truetype("msyh.ttc", 32)
except:
    try:
        font_large = ImageFont.truetype("simhei.ttf", 72)
        font_medium = ImageFont.truetype("simhei.ttf", 48)
        font_small = ImageFont.truetype("simhei.ttf", 32)
    except:
        font_large = ImageFont.load_default()
        font_medium = ImageFont.load_default()
        font_small = ImageFont.load_default()

# 绘制主标题
for i, line in enumerate(title_lines):
    bbox = draw.textbbox((0, 0), line, font=font_large)
    text_width = bbox[2] - bbox[0]
    x = (width - text_width) // 2
    draw.text((x, y_offset + i * 90), line,
              fill=colors['white'], font=font_large)

# 副标题
subtitle = "三横王者｜十年见证日记 第714天"
bbox = draw.textbbox((0, 0), subtitle, font=font_medium)
text_width = bbox[2] - bbox[0]
draw.text(((width - text_width) // 2, 420), subtitle,
          fill=colors['primary'], font=font_medium)

# 底部关键信息
info_lines = [
    "• AI实战从0到1闭环",
    "• 遇事优先问AI",
    "• 每一次试错都是资产"
]

y_offset = 520
for line in info_lines:
    bbox = draw.textbbox((0, 0), line, font=font_small)
    text_width = bbox[2] - bbox[0]
    draw.text(((width - text_width) // 2, y_offset), line,
              fill=colors['light'], font=font_small)
    y_offset += 50

# 底部日期
date_text = "2026.03.10"
bbox = draw.textbbox((0, 0), date_text, font=font_small)
text_width = bbox[2] - bbox[0]
draw.text(((width - text_width) // 2, height - 100), date_text,
          fill=colors['accent'], font=font_small)

# 绘制进度条装饰
progress_width = 400
progress_height = 6
progress_x = (width - progress_width) // 2
progress_y = 850

# 进度条背景
draw.rectangle([progress_x, progress_y, progress_x + progress_width, progress_y + progress_height],
               fill=colors['dark'], outline=colors['primary'])

# 进度条填充（71.4%对应第714天）
fill_width = int(progress_width * 0.714)
draw.rectangle([progress_x, progress_y, progress_x + fill_width, progress_y + progress_height],
               fill=colors['primary'])

# 进度文字
progress_text = "714/3653天 | 已完成19.55%"
bbox = draw.textbbox((0, 0), progress_text, font=font_small)
text_width = bbox[2] - bbox[0]
draw.text(((width - text_width) // 2, progress_y + 15), progress_text,
          fill=colors['light'], font=font_small)

# 保存图片
image.save('diary_714.png', 'PNG')
print("图片生成成功：diary_714.png")
