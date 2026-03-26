<template>
  <div class="writing-page">
    <!-- 标题区 -->
    <section class="writing-hero">
      <div class="container">
        <h1><span>短文写作</span></h1>
        <p class="hero-subtitle">先从"烂"的开始</p>
      </div>
    </section>

    <!-- 两列方块 -->
    <section class="writing-cards-section">
      <div class="container">
        <div class="writing-cards">
          <div class="writing-card">
            <h2 class="card-title">📝 什么是短文写作？</h2>
            <div class="card-content">
              <p>用最少的字，把一件事说明白。</p>
              <p>不需要华丽词汇，不追求长篇大论，</p>
              <p>只有一个标准——<strong>对方听懂了</strong>。</p>
            </div>
          </div>

          <div class="writing-card">
            <h2 class="card-title">🎯 短文写作的要领</h2>
            <div class="card-content">
              <p>文字简洁有力，逻辑可以复制，方法能够落地。</p>
              <p>不需要天赋，不需要文笔，</p>
              <p><strong>普通人照着做，也能拿到结果</strong>。</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- 三格图片框 -->
    <section class="writing-images-section">
      <div class="container">
        <div class="writing-images">
          <div class="writing-img-box">
            <img src="/images/writing-1.jpg.png" alt="打卡截图1" />
          </div>
          <div class="writing-img-box">
            <img src="/images/writing-2.jpg.png" alt="打卡截图2" />
          </div>
          <div class="writing-img-box">
            <img src="/images/writing-3.jpg.png" alt="打卡截图3" />
          </div>
        </div>
      </div>
    </section>

    <!-- 下方链接区 -->
    <section class="writing-links-section">
      <div class="container">
        <div class="writing-links">
          <a
            href="https://wx.zsxq.com/mweb/views/checkins/checkin.html?group_id=15555225415882&checkin_id=5458225824"
            class="link-button"
            target="_blank"
          >
            短文写作打卡挑战
          </a>
          <a
            href="https://wx.zsxq.com/mweb/views/checkins/checkin.html?group_id=15555225415882&checkin_id=8421552152"
            class="link-button"
            target="_blank"
          >
            微信读书输出
          </a>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
// 无需额外逻辑，纯展示页面
</script>

<style scoped>
/* ===== Hero Section ===== */
.writing-hero {
  background: linear-gradient(135deg, #007bff 0%, #0056b3 50%, #003d80 100%);
  color: #fff;
  padding: 100px 24px 80px;
  text-align: center;
}

.writing-hero h1 {
  font-size: 42px;
  font-weight: 800;
  margin-bottom: 12px;
}

.writing-hero h1 span {
  display: inline-block;
  border-bottom: 4px solid #ffd700;
  padding-bottom: 6px;
}

.hero-subtitle {
  font-size: 22px;
  opacity: 0.9;
  margin-top: 16px;
  font-weight: 500;
}

/* ===== Two Cards Section ===== */
.writing-cards-section {
  background: #fff;
  padding: 60px 24px;
}

.writing-cards {
  max-width: 1100px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 28px;
}

.writing-card {
  background: #fff;
  border-radius: 12px;
  padding: 40px 36px;
  border-left: 4px solid #007bff;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
  transition: all 0.3s ease;
}

.writing-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 24px rgba(0, 123, 255, 0.15);
}

.card-title {
  font-size: 20px;
  font-weight: 700;
  color: #007bff;
  margin-bottom: 24px;
}

.card-content {
  font-size: 16px;
  color: #444;
  line-height: 1.95;
}

.card-content p {
  margin-bottom: 12px;
}

.card-content p:last-child {
  margin-bottom: 0;
}

.card-content strong {
  color: #1a1a1a;
  font-weight: 600;
}

/* ===== Three Images Section ===== */
.writing-images-section {
  background: #f8f9fa;
  padding: 60px 24px;
}

.writing-images {
  max-width: 1100px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 24px;
}

.writing-img-box {
  background: #fff;
  border-radius: 12px;
  border: 2px dashed #ccc;
  overflow: hidden;
  display: flex;
  align-items: center;
  justify-content: center;
}

.writing-img-box img {
  width: 100%;
  height: auto;
  display: block;
  border-radius: 10px;
}

/* ===== Links Section ===== */
.writing-links-section {
  background: #fff;
  padding: 40px 24px 80px;
}

.writing-links {
  max-width: 1100px;
  margin: 0 auto;
  display: flex;
  gap: 24px;
  justify-content: center;
  flex-wrap: wrap;
}

.link-button {
  display: inline-block;
  padding: 12px 28px;
  background: #007fff;
  color: #fff;
  border-radius: 6px;
  font-size: 15px;
  font-weight: 600;
  text-decoration: none;
  transition: all 0.2s ease;
}

.link-button:hover {
  background: #0052cc;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 127, 255, 0.3);
}

/* ===== Responsive ===== */
@media (max-width: 768px) {
  .writing-hero {
    padding: 60px 20px 40px;
  }

  .writing-hero h1 {
    font-size: 28px;
  }

  .hero-subtitle {
    font-size: 16px;
  }

  .writing-cards-section,
  .writing-images-section {
    padding: 40px 16px;
  }

  .writing-cards {
    grid-template-columns: 1fr;
    gap: 20px;
  }

  .writing-card {
    padding: 28px 20px;
  }

  .writing-images {
    grid-template-columns: 1fr;
    gap: 16px;
  }

  .writing-links {
    flex-direction: column;
    gap: 12px;
  }

  .link-button {
    width: 100%;
    text-align: center;
  }
}
</style>
