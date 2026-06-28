# 中国象棋 (Xiangqi Chess)

基于 Qt6 + C++17 开发的中国象棋游戏，支持本地双人对战和人机对战。

## 功能特性

- 双人对战模式：本地两人轮流走棋
- 人机对战模式：AI 使用 Minimax + Alpha-Beta 剪枝算法
- 3 档 AI 难度（搜索深度 2/3/4）
- 完整的中国象棋规则实现
  - 将帅对面（飞将）规则
  - 将军/将杀检测
  - 走法合法性验证
  - 悔棋功能
- 棋盘高亮：选中棋子、合法走法提示、上一步标记、将军指示

## 项目结构

```
├── main.cpp              # 程序入口
├── mainwindow.h/cpp      # 主窗口（菜单、游戏状态管理）
├── boardwidget.h/cpp     # 棋盘绘制与鼠标交互
├── chessgame.h/cpp       # 游戏规则引擎（走法生成、合法性检查）
├── chessboard.h/cpp      # 棋盘数据模型（10×9 网格）
├── chesspiece.h/cpp      # 棋子类型定义
├── ai.h/cpp              # AI 引擎（Minimax + Alpha-Beta 剪枝）
├── images/               # 棋子图片资源（红黑双方 × 7 种棋子）
├── resources.qrc         # Qt 资源文件
├── CMakeLists.txt         # CMake 构建配置
└── ChessGame.pro          # qmake 构建配置
```

## 构建

### 环境要求

- Qt 6.5+（推荐 6.8+）
- MinGW GCC 13.1+ 或 MSVC 2019+
- CMake 3.16+

### CMake 构建

```bash
mkdir build && cd build
cmake -G "MinGW Makefiles" -DCMAKE_BUILD_TYPE=Release -DCMAKE_PREFIX_PATH="D:/Qt/6.9.1/mingw_64" ..
mingw32-make -j4
```

### qmake 构建

```bash
qmake ChessGame.pro -spec win32-g++ CONFIG+=release
mingw32-make -j4
```

构建完成后，可执行文件位于 `build/xiangqi.exe`。

## 游戏截图

启动后进入主菜单，选择游戏模式即可开始对弈。

- 红方先行
- 点击棋子选中后，合法走法位置会以绿色标记显示
- 将军时棋盘会以红色圆圈指示被将军的将/帅

## 技术架构

采用 MVC 设计模式：

- **Model 层**：`ChessBoard` + `ChessGame` — 棋盘数据与游戏规则
- **View/Controller 层**：`BoardWidget` + `MainWindow` — 界面渲染与用户交互
- **AI 层**：`AI` — 独立的搜索与评估引擎

通过 Qt 信号槽机制 (`BoardWidget::moveMade` → `MainWindow::onMoveMade`) 实现层间通信。

## 许可证

本项目仅供学习交流使用。
