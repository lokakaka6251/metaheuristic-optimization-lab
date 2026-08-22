function write_stats_rtf(varargin)
    sa_s_mean = varargin{1};
    sa_s_var = varargin{2};
    sa_r_mean = varargin{3};
    sa_r_var = varargin{4};
    sa_a_mean = varargin{5};
    sa_a_var = varargin{6};
    fs_s_mean = varargin{7};
    fs_s_var = varargin{8};
    fs_r_mean = varargin{9};
    fs_r_var = varargin{10};
    fs_a_mean = varargin{11};
    fs_a_var = varargin{12};

    rtf_file = fopen('表1_统计结果.doc', 'w');
    fprintf(rtf_file, '{\\rtf1\\ansi\\deff0\n');
    fprintf(rtf_file, '{\\fonttbl{\\f0 SimHei;}{\\f1 Times New Roman;}}\n');
    fprintf(rtf_file, '\\f0\\b\\fs28 统计结果表（30次独立运行）\\par\\par\n');
    fprintf(rtf_file, '\\b0\\fs21\n');
    fprintf(rtf_file, '\\trowd\\trgaph100\\trbrdrl\\brdrs\\trbrdrr\\brdrs\\trbrdrt\\brdrs\\trbrdrb\\brdrs\n');
    fprintf(rtf_file, '\\cellx2000\\cellx4500\\cellx7000\\cellx9500\\cellx12000\\cellx14500\\cellx17000\n');
    fprintf(rtf_file, '\\b \\cell 算法\\cell Sphere\\u22348?\\u20540?\\cell Sphere\\u26041?\\u24046?\\cell Rosenbrock\\u22348?\\u20540?\\cell Rosenbrock\\u26041?\\u24046?\\cell Ackley\\u22348?\\u20540?\\cell Ackley\\u26041?\\u24046?\\cell\\row\n');
    fprintf(rtf_file, '\\b0\\f1\n');
    fprintf(rtf_file, '\\trowd\\trgaph100\\trbrdrl\\brdrs\\trbrdrr\\brdrs\\trbrdrt\\brdrs\\trbrdrb\\brdrs\n');
    fprintf(rtf_file, '\\cellx2000\\cellx4500\\cellx7000\\cellx9500\\cellx12000\\cellx14500\\cellx17000\n');
    fprintf(rtf_file, '\\cell SA\\cell %.6f\\cell %.6f\\cell %.6f\\cell %.6f\\cell %.6f\\cell %.6f\\cell\\row\n', sa_s_mean, sa_s_var, sa_r_mean, sa_r_var, sa_a_mean, sa_a_var);
    fprintf(rtf_file, '\\trowd\\trgaph100\\trbrdrl\\brdrs\\trbrdrr\\brdrs\\trbrdrt\\brdrs\\trbrdrb\\brdrs\n');
    fprintf(rtf_file, '\\cellx2000\\cellx4500\\cellx7000\\cellx9500\\cellx12000\\cellx14500\\cellx17000\n');
    fprintf(rtf_file, '\\cell Fast-SA\\cell %.6f\\cell %.6f\\cell %.6f\\cell %.6f\\cell %.6f\\cell %.6f\\cell\\row\n', fs_s_mean, fs_s_var, fs_r_mean, fs_r_var, fs_a_mean, fs_a_var);
    fprintf(rtf_file, '}');
    fclose(rtf_file);
    disp('表1_统计结果.doc (RTF) 已保存');
end
