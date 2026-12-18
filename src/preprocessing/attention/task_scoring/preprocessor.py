import os
import scipy
import numpy as np

def basic(mfile):
    try:
        subject = mfile['subject']
        sub_num = subject['number'][0][0][0][0]
        sub_id = subject['id'][0][0][0]
        sub_gender = subject['gender'][0][0][0]
        sub_age = round(subject['age'][0][0][0][0], 2)
        return [sub_num, sub_id, sub_gender, sub_age]
    except: raise Exception(f"Error while running <basic>: SUB#{sub_num}")

def colsh_bin_criterion(sub_range, exception_subs, data_directory="./CATTASK/SUBJECT_LOGS/"):
    cattask_dir = os.listdir(data_directory)
    result = {}
    for sub_num in sub_range:
        if sub_num in exception_subs:
                continue
        try:
            subject = [folder for folder in cattask_dir if f"{sub_num}" in folder][0]
        except Exception as e: print("NO FOLDER [colsh_bin_criterion]: SUB#" + str(sub_num))
        sub_dir = data_directory + '//' + subject
        sub_file = [file for file in os.listdir(sub_dir) if file.endswith(".mat")][0]
        mfile = scipy.io.loadmat(sub_dir + '/' + sub_file)

        cond = mfile['COND']['BLOCK'][0]
        block_num = mfile['bNum'][0][0]
        set_size = mfile['setSize'][0][0]
        log = mfile['LOG']['REAL'][0][0]['BLOCK'][0]

        nonswitch_RT = []
        nonswitch_correct = []
        switch_RT = []
        switch_correct = []
        for block in range(block_num):
            rule = cond[block]['CUE'][0][0][2]
            for trial in range(3, set_size):
                newRule = cond[block]['CUE'][0][0][trial]
                if newRule != rule:
                    switch_RT.append(log[block]['RT'][0][0][0][trial])
                    switch_correct.append(log[block]['COR'][0][0][0][trial])
                else:
                    nonswitch_RT.append(log[block]['RT'][0][0][0][trial])
                    nonswitch_correct.append(log[block]['COR'][0][0][0][trial])
                rule = newRule

        switch_RT = [switch_RT[i] for i, x in enumerate(switch_correct) if x == 1]
        nonswitch_RT = [nonswitch_RT[i] for i, x in enumerate(nonswitch_correct) if x == 1]
        nsw_rt_mean = np.mean(nonswitch_RT)
        final_switch_scores = switch_RT - nsw_rt_mean
        result[subject] = final_switch_scores
    whole_RT = [value for value_list in result.values() for value in value_list]
    bins = np.linspace(min(whole_RT), max(whole_RT), num=11)
    return bins

def colsh(mfile, criterion):
    def _run(practice=False, mfile=mfile):
        TYPE = 'REAL'
        cond = mfile['COND']['BLOCK'][0]
        if practice:
            TYPE = 'PRAC'
            block_num = mfile['pbNum'][0][0]
            set_size = mfile['psetSize'][0][0]
            cond = mfile['PRAC']['BLOCK'][0]
        else:
            block_num = mfile['bNum'][0][0]
            set_size = mfile['setSize'][0][0]

        log = mfile['LOG'][TYPE][0][0]['BLOCK'][0]
        nonswitch_RT = []
        nonswitch_correct = []
        switch_RT = []
        switch_correct = []
        for block in range(block_num):
            rule = cond[block]['CUE'][0][0][2]
            for trial in range(3, set_size):
                newRule = cond[block]['CUE'][0][0][trial]
                if newRule != rule:
                    switch_RT.append(log[block]['RT'][0][0][0][trial])
                    switch_correct.append(log[block]['COR'][0][0][0][trial])
                else:
                    nonswitch_RT.append(log[block]['RT'][0][0][0][trial])
                    nonswitch_correct.append(log[block]['COR'][0][0][0][trial])
                rule = newRule

        switch_RT = [switch_RT[i] for i, x in enumerate(switch_correct) if x == 1]
        nonswitch_RT = [nonswitch_RT[i] for i, x in enumerate(nonswitch_correct) if x == 1]

        switch_correct_sum = np.mean(switch_correct)
        sw_rt_mean = np.mean(switch_RT)
        sw_rt_median = np.median(switch_RT)

        nsw_rt_mean = np.mean(nonswitch_RT)
        switch_scores_subtracted = switch_RT - nsw_rt_mean
        hist = np.histogram(switch_scores_subtracted, bins=criterion)[0]
        result = 0
        for i, bin in enumerate(hist):
            result += (i + 1) * bin
        return [result, switch_correct_sum, sw_rt_mean, sw_rt_median]
    try:
        real_result = _run()
    except: raise Exception(f"Error while running <colsh-real>: SUB#{mfile['subject']['number'][0][0][0][0]}")
    return real_result

def antisaccade(mfile):
    trial = mfile['TRIAL']
    a_acc = []
    a_rt = []
    for i in range(72):
        a_acc.append(trial['correct'][0][0][0][i])
    a_acc_b1 = np.mean(a_acc[:36])
    a_acc_b2 = np.mean(a_acc[36:])
    a_acc_w = np.mean(a_acc)
    return [a_acc_b1, a_acc_b2, a_acc_w]

def symspan(mfile):
    def _run(practice=False, mfile=mfile):
        limit = mfile['RT_LIMIT'][0][0]
        if practice:
            trial = mfile['PRACCOND3'][0]['SET']
        else:
            trial = mfile['COND'][0]['SET']
        size = trial[0]['SIZE'][0]
        block_num = len(trial[0][0])
        sym = trial[0]['SYM'][0]
        box = trial[0]['BOX'][0]
        s_s_acc = []
        s_b_acc = []
        total_size = 0
        for i in range(block_num):
            total_size += size[i][0][0]
            s_s_acc.append(np.sum(sym[i]['CORRECT'][0][0][0]))
            arr = sym[i]['RT_PIC'][0][0][0]
            if any(np.isnan(x) for x in arr):
                        arr = np.nan_to_num(arr, nan=limit)
            s_b_acc.append(np.sum(box[i]['CORRECT'][0][0][0]))
        s_s_acc = np.sum(s_s_acc) / total_size
        s_b_acc = np.sum(s_b_acc) / total_size

        if practice:
            prac_count = mfile['PRACCOND3'][0]['COUNT'][0][0][0]
            return [s_s_acc, s_b_acc, prac_count]
        else: return [s_s_acc, s_b_acc]
    try:
        real_result = _run()
    except: raise Exception(f"Error while running <symspan-real>")
    return real_result

def simple_process(mfile):
    trial = mfile['COND']
    ps_rt_mean = np.mean(trial['RT'][0][0][0])
    ps_rt_median = np.median(trial['RT'][0][0][0])
    ps_rt_std = np.std(trial['RT'][0][0][0])
    return [ps_rt_mean, ps_rt_median, ps_rt_std]

def choice_process(mfile):
    trial = mfile['COND']
    temp = trial['CORRECT'][0][0][0]
    temp[temp == 2] = 0

    pc_acc = np.sum(temp) / mfile['nTrials'][0][0]
    corr_rt = [trial['RT'][0][0][0][i] for i, x in enumerate(temp) if x == 1]
    pc_rt_mean = np.mean(corr_rt)
    pc_rt_median = np.mean(corr_rt)
    pc_rt_std = np.std(corr_rt)
    return [pc_acc, pc_rt_mean, pc_rt_median, pc_rt_std]
