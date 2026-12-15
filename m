Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797351104;
	b=Y68152Pq6hohYgN1QedN7yy4hwX9G4Hm5f3ptg+hm1ufHfXMAcgOIu1PqrBWjWEeXgY+
	 pPVcI9isKi7BC0NNkYGvWjeqXyYoCmJq4p38Icxdw/l/R3JyQVr0LmTKSSvkgJLcYLoNZ
	 Z4Qb7Prhw93NJpbR9wAbCz/zcRwrpSXRChcaNi1Kd4dJWspD2Yi0nZTpdcuNmrN9zqEj/
	 Rpo2QyFaia6mAmX2Hrw23PL+V/1qI1gDuMRwZ8HStq1mBuQ/AbDRIyRpUSPR2zu3LSzZF
	 7686Xu8OXw6BnC5eTMVilBjzH3mIgb3FRIE217SJikDbfPuz5saMPedHtdUS2YRKiqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rzyMaAaQQf/i+kaNScRjhWaseL7/7jrCmHM9juNRQnA=;
	b=QEy/lmRU9ieVd/s0cPT1CGAoGBU/EnqRfG9eLHA4LOE9hIUjhjOM4d8tphySkkdGvVxS
	 5CxfUZ8N/qXJI6vxhxv01evgoQIbIQxNB4II5f1eaECKsqsIzw98KFgIlUhSairCuDCRB
	 vmYsS43j08sDa84VusF4qsA06RSfkX+jepyScnJyD61GEk9U8BAqmWiXQv4B2LUKUau/q
	 lQ5s6UG+ejCUVfVKsG+zrL3LtV1qqhagcRx2TJNHePDR5b8KnGxolLiJE/9PldnjD2ejl
	 wn00yuroAWH+VmuLskzf+gaxU6VH+jk7VPIoNphxR6EDho/wyARFjmFzy4fHpNJIWPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=JHilfNzy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBC0606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EBC0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=JHilfNzy
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so7473745e9.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:11:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797351102; cv=none;
        d=google.com; s=arc-20260327;
        b=p4h84vlxRj0fMGtdf8b3+WvkHBxlOIoN3RDKbWHNQb9Fs/DvlQVzlaBgMQ9Wvtkpe9
         kEbmS8V7OvysUAR+jVbMR99HjSwTQdqZrhkJr5Hcce1gKvfz2nYTgmGXapzPuWaSJ3P2
         TE8yymhz7czA25cvSd2Zkg1n9riDg49EqG2ZCq4crB/1IzcKSVmcE/+qliytMvcNTyAh
         G5D1WOd3UxgQQ5oD9K7i20GeeyDBLwiuD/2f/IbMtn+z6aBLal5XXIdJbcJU5fz1IQMQ
         4lXXabRvmsefAXXECcPydvEVgO+nKYhdmBopqDXKGXcbTbA24RPfrymZUnmbL8KncRiT
         /3kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rzyMaAaQQf/i+kaNScRjhWaseL7/7jrCmHM9juNRQnA=;
        fh=mWww7FBpLylgdG6FpvmN00Hv8AiCKQNwHIKLcLvEABc=;
        b=G3ZO4BpyCoH3HT972W3PmMuIr+ot2Q7wPN8QHZhRqYRfuqxykr+fbTLtRpdma7QA/s
         SUYnD8pvIOx4LEA5GaqUuAMDeHUu5UQuZhVB7Oq+5QewirODlfPOGE2yPZTy6JiZkFO4
         S6JHB/HF2OyZGVHoo+PnZIHlrErns4hUn40uzzKbP5PMUW2JIavARYHwXvAP4tfQ7PS3
         bNz38cMBMJV/I35azaxuaHcHB3qR1nMmJ3Us+Mg43DTr2MgiMQ97jlIdFMdf0UPM5zE4
         rVDQddECCinBQJHg4rTQ+flOSTDpFlpqPWdwzFnUQqKk7SiNSzl6wSF0F4jhVPP2WyU4
         oQFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797351102; x=1797955902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rzyMaAaQQf/i+kaNScRjhWaseL7/7jrCmHM9juNRQnA=;
        b=JHilfNzyeDI3KFhquG9m7MsFZo36XM1orGMlqE/X//zpAqFFclHRbfh8RuodP25K0F
         1dvD756jgBb+MDsZ3VqK503e+447a/u/dTDAZZ8UdS6zSlXimVX7jwjt8P7ThhINB0WC
         AGVDGnvk46Yc30Eh7iGGUc+aD53P58EXRdlVUXq/zv4VI/5XBA3Xl+UVxGtU+TO7bUFg
         j6FOrfa09RrNFXLDOnryo056okvtuB8LZckEfuvRqI99TfvCz7WzfQeptHkNhKHiQjH3
         2jts3cLP6J8YMYrkAVX2OBU/DIOFhkA58r1+STLI3PFhpzHMCfTKGY9MvifDqrto4+F5
         V5Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351102; x=1797955902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rzyMaAaQQf/i+kaNScRjhWaseL7/7jrCmHM9juNRQnA=;
        b=tMHPcekf47Knb52BSbjd8NXFR6quptSYJ/i+t7LBeV5er+mIe9C/2zqxr940+qL/ks
         Dsy5+JnyNcVST+6YEUNuOyRT/77dCxccHSSkSI5b7j5WdI0oS7cJy62tir0hrn4rIHb/
         1dAM/AjSOMVVgFJISHl84VZiqY5ZmgYgLhTRzqVEmMOELjmIuuw/yzOFmASZHBqDxw60
         iJYIcVcJyKpU6+E2rDUcAIR3SE7BSJDQ3bDXWGxZIkmEckdcKUcaW23em16EFHvknoXP
         ESj/UO3S8zNW18bytxBLmrkr4aWGPJ76I23UKV7c2LTwRdcu7du96nc2Ebpc67jQhwcu
         2R0Q==
X-Forwarded-Encrypted: i=1; AL+hErG0c6D/v/or5JJKLm2kp4iQcclKQyMEqjYzs1tSrKDPBXOuz3Liknv7qP3OwgbsJ+Zd41HPQPRlLUOi@vger.kernel.org
X-Gm-Message-State: AB4q+uGcY3zT5Zk6e0juYA5H8q5X4O4lAxrf2I61hrmZPTmQLiRMZKUc
	1lRiAC+QZb+fI2GvaRXNyODVEBeDy5v6Ez4a7dcpwnVrWztDuTr+jGfG6/2ZYRAVc+SNAB/UREJ
	jU4bOYnpdTWRUpH+RAtk8PeYlJboi0YWvVuw8z6Hk7Q==
X-Gm-Gg: AZFdTZfma2zGvtK1KJDdCavIPb/09QxZnD3+wsZ3rJLHQKM7LG+X0yKBxaN/VWxlYLB
	5cLA8dQdPLul5GCHAzmssLd37fTGR2doIyT7O78hw7q87PvLtI25Ly/xL65SULD4UTjaerO4ACs
	zPvViJRxSI8svq/bT6DegHQCADbIMoqpK1jIM6KsQwwcoKRDWuL1EkBUJt2YRSlD+JRyoyQK7F6
	FtjxZX6GMNjxkQ2s3UHiVOzGCzoqw86KiQgXAzH6KxmcIFDN3qqYlwk+r7lvuXDvwL6TNLmaCOP
	3HghqYxktEmR5UX3ku6F3h+9zfK+rOrjdjz9iWAHKOY9s8oO2BY/zouJhaLwHuWVZq9pzXi9KML
	c28K6NyT8gjVM9eegNy6LvINcjcMzXHQjSsKzfAG64vvTZI9uIzqwndwVXWmFkOVgn0vX/1vDD+
	WukikoIn9anhfN3Fi+5kzJjwVg1xDtJd07AVgcRaRSvaihy/fYDgRygJKDfR6xBxc3CMwelJQgt
	l4PmA==
X-Received: by 2002:a05:600c:8b35:b0:49f:ce78:356d with SMTP id
 5b1f17b1804b1-4bd8c4fce50mr49172425e9.30.1797351101530; Tue, 15 Dec 2026
 08:11:41 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125083942.3695072-1-vikram.singh3@oss.qualcomm.com> <20261125083942.3695072-7-vikram.singh3@oss.qualcomm.com>
In-Reply-To: <20261125083942.3695072-7-vikram.singh3@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 15 Dec 2026 21:41:29 +0530
X-Gm-Features: Aa3M54o5wles_GR7qoqerWxYQkUomor6Xm6O88PdSYyEiZvG1ux9hO9h429T7OU
Message-ID: <CAAhSdy1D4c0Rdt_cp1qjnNZajqT7vib4TF3hCVkj8w5Nu6vVog@mail.gmail.com>
Subject: Re: [PATCH v6 6/7] riscv: pmu: Integrate CTR Ext support in
 riscv_pmu_dev driver
To: Vikram Singh <vikram.singh3@oss.qualcomm.com>
Cc: peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, irogers@google.com, adrian.hunter@intel.com, 
	paul.walmsley@sifive.com, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, atishp@rivosinc.com, anup.patel@oss.qualcomm.com, 
	will@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	beeman@rivosinc.com, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, Conor Dooley <conor@kernel.org>, 
	devicetree@vger.kernel.org, Rajnesh Kanwal <rajnesh.kanwal49@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 2:11=E2=80=AFPM Vikram Singh
<vikram.singh3@oss.qualcomm.com> wrote:
>
> This integrates recently added CTR ext support in riscv_pmu_dev driver
> to enable branch stack sampling using PMU events.
>
> This mainly adds CTR enable/disable callbacks in rvpmu_ctr_stop()
> and rvpmu_ctr_start() function to start/stop branch recording along
> with the event.
>
> PMU overflow handler rvpmu_ovf_handler() is also updated to sample
> CTR entries in case of the overflow for the particular event programmed
> to records branches. The recorded entries are fed to core perf for
> further processing.
>
> Co-developed-by: Rajnesh Kanwal <rajnesh.kanwal49@gmail.com>
> Signed-off-by: Rajnesh Kanwal <rajnesh.kanwal49@gmail.com>
> Signed-off-by: Vikram Singh <vikram.singh3@oss.qualcomm.com>
> ---
>  drivers/perf/riscv_pmu.c     |  2 +-
>  drivers/perf/riscv_pmu_sbi.c | 72 ++++++++++++++++++++++++++++++++++--
>  2 files changed, 70 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/perf/riscv_pmu.c b/drivers/perf/riscv_pmu.c
> index d4826eb73b16..fa9ae4e659d2 100644
> --- a/drivers/perf/riscv_pmu.c
> +++ b/drivers/perf/riscv_pmu.c
> @@ -327,7 +327,7 @@ static int riscv_pmu_event_init(struct perf_event *ev=
ent)
>         uint64_t cmask;
>
>         /* driver does not support branch stack sampling */
> -       if (has_branch_stack(event))
> +       if (has_branch_stack(event) && !riscv_pmu_ctr_supported(rvpmu))
>                 return -EOPNOTSUPP;
>
>         hwc->flags =3D 0;
> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index b14b3acf7567..637b9d97e20a 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -678,6 +678,9 @@ static int pmu_sbi_event_map(struct perf_event *event=
, u64 *econfig)
>          */
>         flush_work(&check_std_events_work);
>
> +       if (needs_branch_stack(event) && !riscv_pmu_ctr_valid(event))
> +               return -EOPNOTSUPP;
> +
>         return riscv_pmu_get_event_info(type, config, econfig);
>  }
>
> @@ -827,10 +830,14 @@ static void pmu_sbi_reset_scounteren(void *arg)
>
>  static void pmu_sbi_ctr_add(struct perf_event *event, int flags)
>  {
> +       if (needs_branch_stack(event))
> +               riscv_pmu_ctr_add(event);
>  }
>
>  static void pmu_sbi_ctr_del(struct perf_event *event, int flags)
>  {
> +       if (needs_branch_stack(event))
> +               riscv_pmu_ctr_del(event);
>  }
>
>  static void pmu_sbi_ctr_start(struct perf_event *event, u64 ival)
> @@ -847,6 +854,10 @@ static void pmu_sbi_ctr_start(struct perf_event *eve=
nt, u64 ival)
>         ret =3D sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, hwc->id=
x,
>                         1, flag, ival);
>  #endif
> +
> +       if (needs_branch_stack(event))
> +               riscv_pmu_ctr_enable(event);
> +
>         if (ret.error && (ret.error !=3D SBI_ERR_ALREADY_STARTED))
>                 pr_err("Starting counter idx %d failed with error %d\n",
>                         hwc->idx, sbi_err_map_linux_errno(ret.error));
> @@ -864,6 +875,9 @@ static void pmu_sbi_ctr_stop(struct perf_event *event=
, unsigned long flag)
>         struct cpu_hw_events *cpu_hw_evt =3D this_cpu_ptr(pmu->hw_events)=
;
>         struct riscv_pmu_snapshot_data *sdata =3D cpu_hw_evt->snapshot_ad=
dr;
>
> +       if (needs_branch_stack(event) && flag !=3D RISCV_PMU_STOP_FLAG_RE=
SET)
> +               riscv_pmu_ctr_disable(event);
> +
>         if ((hwc->flags & PERF_EVENT_FLAG_USER_ACCESS) &&
>             (hwc->flags & PERF_EVENT_FLAG_USER_READ_CNT))
>                 pmu_sbi_reset_scounteren((void *)event);
> @@ -896,7 +910,7 @@ static void pmu_sbi_ctr_stop(struct perf_event *event=
, unsigned long flag)
>  static void pmu_sbi_sched_task(struct perf_event_pmu_context *pmu_ctx, s=
truct task_struct *task,
>                                bool sched_in)
>  {
> -       /* Call CTR specific Sched hook. */
> +       riscv_pmu_ctr_sched_task(pmu_ctx, task, sched_in);
>  }
>
>  static int pmu_sbi_find_num_ctrs(void)
> @@ -1179,6 +1193,12 @@ static irqreturn_t pmu_sbi_ovf_handler(int irq, vo=
id *dev)
>                 hw_evt->state |=3D PERF_HES_UPTODATE;
>                 perf_sample_data_init(&data, 0, hw_evt->last_period);
>                 if (riscv_pmu_event_set_period(event)) {
> +                       if (needs_branch_stack(event)) {
> +                               riscv_pmu_ctr_consume(cpu_hw_evt, event);
> +                               perf_sample_save_brstack(&data, event,
> +                                                        &cpu_hw_evt->bra=
nches->branch_stack, NULL);
> +                       }
> +
>                         /*
>                          * Unlike other ISAs, RISC-V don't have to disabl=
e interrupts
>                          * to avoid throttling here. As per the specifica=
tion, the
> @@ -1222,6 +1242,8 @@ static int pmu_sbi_starting_cpu(unsigned int cpu, s=
truct hlist_node *node)
>                 enable_percpu_irq(riscv_pmu_irq, IRQ_TYPE_NONE);
>         }
>
> +       riscv_pmu_ctr_starting_cpu();
> +
>         if (sbi_pmu_snapshot_available())
>                 return pmu_sbi_snapshot_setup(pmu, cpu);
>
> @@ -1237,6 +1259,8 @@ static int pmu_sbi_dying_cpu(unsigned int cpu, stru=
ct hlist_node *node)
>         /* Disable all counters access for user mode now */
>         csr_write(CSR_SCOUNTEREN, 0x0);
>
> +       riscv_pmu_ctr_dying_cpu();
> +
>         if (sbi_pmu_snapshot_available())
>                 return pmu_sbi_snapshot_disable();
>
> @@ -1367,7 +1391,30 @@ static void riscv_pmu_destroy(struct riscv_pmu *pm=
u)
>                 cpuhp_state_remove_instance(CPUHP_AP_PERF_RISCV_STARTING,=
 &pmu->node);
>  }
>
> -static void pmu_sbi_event_init(struct perf_event *event)
> +static int branch_records_alloc(struct riscv_pmu *pmu)
> +{
> +       struct branch_records __percpu *tmp_alloc_ptr;
> +       struct branch_records *records;
> +       struct cpu_hw_events *events;
> +       int cpu;
> +
> +       if (!riscv_pmu_ctr_supported(pmu))
> +               return 0;
> +
> +       tmp_alloc_ptr =3D alloc_percpu_gfp(struct branch_records, GFP_KER=
NEL);
> +       if (!tmp_alloc_ptr)
> +               return -ENOMEM;
> +
> +       for_each_possible_cpu(cpu) {
> +               events =3D per_cpu_ptr(pmu->hw_events, cpu);
> +               records =3D per_cpu_ptr(tmp_alloc_ptr, cpu);
> +               events->branches =3D records;
> +       }
> +
> +       return 0;
> +}
> +
> +static int pmu_sbi_event_init(struct perf_event *event)
>  {
>         /*
>          * The permissions are set at event_init so that we do not depend
> @@ -1379,6 +1426,11 @@ static void pmu_sbi_event_init(struct perf_event *=
event)
>                 event->hw.flags |=3D PERF_EVENT_FLAG_USER_ACCESS;
>         else
>                 event->hw.flags |=3D PERF_EVENT_FLAG_LEGACY;
> +
> +       if (branch_sample_call_stack(event))
> +               event->attach_state |=3D PERF_ATTACH_TASK_DATA;
> +
> +       return 0;
>  }
>
>  static void pmu_sbi_event_mapped(struct perf_event *event, struct mm_str=
uct *mm)
> @@ -1516,9 +1568,16 @@ static int pmu_sbi_device_probe(struct platform_de=
vice *pdev)
>                 pmu->pmu.capabilities |=3D PERF_PMU_CAP_NO_EXCLUDE;
>         }
>         irq_requested =3D (ret =3D=3D 0);
> -
>         pmu->pmu.attr_groups =3D riscv_pmu_attr_groups;
>         pmu->pmu.parent =3D &pdev->dev;
> +       ret =3D riscv_pmu_ctr_init(pmu);
> +       if (ret)
> +               goto out_free;
> +
> +       ret =3D branch_records_alloc(pmu);
> +       if (ret)
> +               goto out_ctr_finish;
> +
>         bitmap_copy(pmu->cmask, cmask, RISCV_MAX_COUNTERS);
>         pmu->ctr_add =3D pmu_sbi_ctr_add;
>         pmu->ctr_del =3D pmu_sbi_ctr_del;
> @@ -1535,6 +1594,10 @@ static int pmu_sbi_device_probe(struct platform_de=
vice *pdev)
>         pmu->csr_index =3D pmu_sbi_csr_index;
>         pmu->sched_task =3D pmu_sbi_sched_task;
>
> +       ret =3D cpuhp_state_add_instance(CPUHP_AP_PERF_RISCV_STARTING, &p=
mu->node);
> +       if (ret)
> +               goto out_ctr_finish;
> +

There is already a cpuhp_state_add_instance() below in the
upstream drivers/perf/riscv_pmu_sbi.c so this results in CPU
power-off hangs.

>         ret =3D riscv_pm_pmu_register(pmu);
>         if (ret)
>                 goto out_destroy;
> @@ -1592,6 +1655,9 @@ static int pmu_sbi_device_probe(struct platform_dev=
ice *pdev)
>                 riscv_pmu_irq =3D 0;
>         }
>
> +out_ctr_finish:
> +       riscv_pmu_ctr_finish(pmu);
> +
>  out_free:
>         free_percpu(pmu->hw_events);
>         kfree(pmu_ctr_list);
> --
> 2.43.0
>
>

Regards,
Anup
