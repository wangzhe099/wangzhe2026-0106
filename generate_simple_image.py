from PIL import Image, ImageDraw, ImageFont

# 创建图片
width, height = 1080, 1080
image = Image.new('RGB', (width, height), color='#f5f5f7')
draw = ImageDraw.Draw(image)

# 定义颜色
colors = {
    'dark': '#1d1d1f',
    'gray': '#86868b',
    'accent': '#0071e3',
    'light': '#e8e8ed'
}

# 加载中文字体
try:
    font_title = ImageFont.truetype("msyh.ttc", 64)
    font_subtitle = ImageFont.truetype("msyh.ttc", 36)
    font_body = ImageFont.truetype("msyh.ttc", 28)
    font_small = ImageFont.truetype("msyh.ttc", 24)
except:
    try:
        font_title = ImageFont.truetype("simhei.ttf", 64)
        font_subtitle = ImageFont.truetype("simhei.ttf", 36)
        font_body = ImageFont.truetype("simhei.ttf", 28)
        font_small = ImageFont.truetype("simhei.ttf", 24)
    except:
        font_title = ImageFont.load_default()
        font_subtitle = ImageFont.load_default()
        font_body = ImageFont.load_default()
        font_small = ImageFont.load_default()

# 主标题
title = "从不会到会，才是最难的"
bbox = draw.textbbox((0, 0), title, font=font_title)
text_width = bbox[2] - bbox[0]
draw.text(((width - text_width) // 2, 280), title,
          fill=colors['dark'], font=font_title)

# 副标题
subtitle = "第714天"
bbox = draw.textbbox((0, 0), subtitle, font=font_subtitle)
text_width = bbox[2] - bbox[0]
draw.text(((width - text_width) // 2, 380), subtitle,
          fill=colors['gray'], font=font_subtitle)

# 日期
date = "2026.03.10"
bbox = draw.textbbox((0, 0), date, font=font_body)
text_width = bbox[2] - bbox[0]
draw.text(((width - text_width) // 2, 440), date,
          fill=colors['accent'], font=font_body)

# 分割线
line_y = 520
draw.line([180, line_y, 900, line_y], fill=colors['light'], width=1)

# 三条核心收获
items = [
    "AI实战从0到1闭环",
    "遇事优先问AI",
    "每一次试错都是资产"
]

y_offset = 580
for item in items:
    # 小圆点
    draw.ellipse([440, y_offset + 8, 452, y_offset + 20], fill=colors['accent'])
    # 文字
    bbox = draw.textbbox((0, 0), item, font=font_body)
    text_width = bbox[2] - bbox[0]
    draw.text((468, y_offset), item, fill=colors['gray'], font=font_body)
    y_offset += 60

# 底部进度
progress_width = 300
progress_height = 4
progress_x = (width - progress_width) // 2
progress_y = 800

# 进度条背景
draw.rectangle([progress_x, progress_y, progress_x + progress_width, progress_y + progress_height],
               fill=colors['light'])

# 进度条填充 (714/3653)
fill_width = int(progress_width * 0.714)
draw.rectangle([progress_x, progress_y, progress_x + fill_width, progress_y + progress_height],
               fill=colors['dark'])

# 进度文字
progress_text = "714/3653"
bbox = draw.textbbox((0, 0), progress_text, font=font_small)
text_width = bbox[2] - bbox[0]
draw.text(((width - text_width) // 2, 820), progress_text,
          fill=colors['gray'], font=font_small)

# 保存
image.save('diary_714_simple.png', 'PNG')
print("简洁版图片生成成功：diary_714_simple.png")
