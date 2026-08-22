@echo off
REM 智能优化算法实验 - MATLAB启动脚本
REM 自动运行全部实验，生成图表和Word报告

echo ========================================
echo  智能优化算法实验 - 启动脚本
echo ========================================
echo.
echo 当前目录: %CD%
echo.
echo 将要运行的实验:
echo   1. 生成函数三维图 (generate_3d_plots.m)
echo   2. 运行主实验 - SA, PSO, GA, CLPSO (main_experiment.m)
echo   3. 生成Word实验报告 (generate_report.m)
echo.
echo 注意: 实验需要较长时间，请耐心等待
echo       独立运行次数: 30
echo       测试函数: 7个
echo       优化算法: 4种
echo       预估耗时: 30-60分钟
echo.
pause

echo 启动MATLAB并运行实验...
echo 请确保MATLAB已安装并在PATH中

REM 直接启动MATLAB运行脚本
start "" matlab -nodisplay -nosplash -r "cd('%CD%'); run_all; exit;"

echo.
echo MATLAB已启动，实验正在进行...
echo 请查看MATLAB命令行窗口获取进度信息
echo.
pause
