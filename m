Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818844;
	b=X+WeFXNr4KDtNqYipoTaMA0YrCdLzFEYLnIjxpLsQX7poDS6/NNws/1ziLtgmncFwzv/
	 x4RV5XuwxhDdvHaNIiNili+Yw9vo7tjQ/yvpPYBvAIKU29WFtFC0B1l8ylpTIylFa0W4r
	 Txy3Mh+zX2gW3wUp5cDWkYt6RLnUv3giIVcwxTxlOtJiSBCDE2A8jZSxvb6QK20HUOqfE
	 fHo9Q31JmKiWk77rKIRHLoeVk8gQvyrD1IuyMAwqzyU6tAF38z4UwJoLIbT9BFjPGa8u0
	 UuKlkAFIQ9X0X9NgHFjRPtIt0ru7wZ70O3lp0bBKe0ZJrJUNa1mQpLgwo/ro2uMBUSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
	b=4aZu/QUQ+CA0mujXZcUJyFK7zZCp9GER3nXlQoyDsPH+QVXLg3/hpp3Y2YtEOK+16DIV
	 n/kZc5CUB21HBBeVgOPd2TMIWFknrcrMIA62WMRnc7mg9aUdFmj4ItvXNs7qiTFK/IaZ5
	 RbO88LeizuNqMex5+kJN84audFBJIR4DpW1InvwD6vqNzNsbqlcbV4AbFZwe8Cng+pI2+
	 FSy24MCUguUwKZSP6GjxpO0wJ76bBDtLsdWKorMiJIMXo7TV/4OJrovQkyOp2v8wUYauC
	 er0V5hGbZr1TluP0JWVlszAS0YPgkrNMlqRiOLcOERCxEGnacv/ok/8XBncO1NJadCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gvFALcXP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F12606A695
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 12:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07F12606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gvFALcXP
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-57f86354295so403185b6e.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 04:20:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818843; cv=none;
        d=google.com; s=arc-20260327;
        b=kKeVbQey0XDCW10Wv9Wi9E5gBEbh3t7qF35GEh2M/MtxoAdvE5J5wJqMyaGf6CkMg9
         8AUVoywChwwwSAHEp3sRf5DRit5rzh0AYjB5RAxGV0GJp1NK/ZB8PeWB84TWcrqs4aMR
         3py4UifE/vT23DuOGyIT60aus4i1FBIJvtsLwZuxIGz0ax3M8X+8upUX1OEEQvUqsBjm
         xz4cMCBiXqqkdbyEcdAtSecxrZc/0EAS5sImQxPJGQKL8cxVgL2/9FyEYcnBFS7uSY5s
         MCRdsfvrS3kausIcXr7MH6BY4p+bR6KmvqVVj1eOXYrZ0umypxgkDJS07QhLEBby380C
         Ms1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
        fh=YCG4KgEiFSLJhmS/u0F5+vfWG8KRexGhb8LgPbp1vhQ=;
        b=hBjX1ItYP0O9bliPfOzts0CpI/2okGI5B4K/DPOcLC3u7WIlEAS97ZpyrvZGkK4duO
         LvYa2Ubl8vC9wcGDwLAnyJI68moMPJiD93zfZGhjsCFCvBrI/5ihBO5UwlbRYzK0ZQrf
         bjAKBAdvVhVOTZfMr022bMB6cRxJYIRU+xtFGK/RdQn4E2Jh8b4H+9bFm8tvW4xFLmD8
         lqD5ZsBYYRjm+1jk9355h3EMSdWdr4tWH5ZoUfAUEIfy9cQafqjoycTVOEN94rYVJRv5
         gpBKJuLjM1GUSj31kkW/MR5uuxmXOwNssi/O38gBfJ7b2mBUzkByXlKqEIWJyT6ZYUhI
         l19A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796818843; x=1797423643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
        b=gvFALcXPWJlvI6K4RFB3iYo1EPxAIyin7Xuks8OFNDIiBRmip/t8MhOFLG3K/GeZVc
         SlUabY1cq3WBaAJRz4Jd6+3hhtiuZB3CzdlGG08aESMyK+jNg1w9boOuberH4FEnVgWe
         ji/mlK00imwStHMhuYEoRAZdAt5UnASlELpUx3lb3zu9OtPhHK4ato8GSs80Jn1oUZxh
         ft8RF+vOiilW0j9bzJsxruGC8vkX5uqCPY8TJXTo8hI4XFER3lWnbDjcHdnA0GUFwhty
         LfmyTBgGYXjSHFCIc3vca03By7XZJCq3I+xgxOn8uHsVeBwWfw/BOz/VoxNnyMZj2nab
         G1Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818843; x=1797423643;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
        b=x1fv4/9nY2TSoDi3mMcN9LSyMFiWF0W2uGKtclqTY0hsd9zDl9HbWS3I/dBbx6FGpZ
         MFDg1Q31NGqy2Z0B622fjpRmrZJbj9BYtDwoT/WcPfihdDhDDkTxQyLLa3SGnVSw0xKS
         m8DEqrfbcOL5Q+T8WykAkpiLpRbTBb1Rp6EvhjAYkazpFTqHfzr5ehY9OZL29aoKnSGE
         eVlNKksYZbMJ2jJMZPTKJ/PS1iFUmktEIiEgt9BCbnlaI/cEaq59fvCNCTm0zpJXQMlQ
         UWFuZo9s4WfjAQFkEQRImdPEKCJewqs1Y4QKBClBxsM3GN395KcgnqtJ9CaAeLY0x79d
         XOeA==
X-Forwarded-Encrypted: i=1; AL+hErGAWT5cBE/AQu52sWoUOZ8RLGGNdQF4NUjY+P8aQzx3bfS1lffGh4QY4aq/INo+RAnVc86jvEGaZ6rj@vger.kernel.org
X-Gm-Message-State: APuU4Z84zgcw6lZ8/fmocGxagXP+faTHR2CwpawFET6tfcIXrNObf1F9
	IOoPQu2N7HywTKK9oMQvccCn4NL7iZjRcwisuEMTYkctcJadulMQd9aAlrgPm7yVk75SmFKgYMR
	8VMbjXw6IMpDMR9LfNVoI1W7libCqj5afb0ADxR4zAg==
X-Gm-Gg: AZFdTZct5zx8UfTMTFViMVzuIVgA/0b53SmtHSpoNvnott7h5d0RkAT2ixCL0qwvFWo
	o+pwMVLxfpp0bKH4A4/MOu666Bk71lCKz/0Q12A61UogBeAB5MBpD8QEntNXRzmvQMAsqALV4Sn
	PQYDp4D4CjEP7G9bvfHYw/5+tjddSgcgwS3VtDL7Pj9UchV/z9YYqnwwCO1kWiQN0tblMZNmWxy
	aOFSMRsQ54g5uCe20QX9JSsrCdbDTKmSYPo3xwQjz1i/H6FtEzoGzoy75Wcbt26SX828O8MYeLh
	4K2T3LVP/d+dCWcNU5lO1Wa0zSLFtAxTQs7gKCSMNqSYF649XvIkzxfmBXdtTuzdB8N9CIQNlVi
	8of2Vae/MgpZWqlhMWLuHzj+ESbKzlaeQMikTryA=
X-Received: by 2002:a05:6808:660f:b0:55c:8ee:a9c4 with SMTP id
 5614622812f47-57f93df7931mr2067554b6e.43.1796818842720; Wed, 09 Dec 2026
 04:20:42 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
In-Reply-To: <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 9 Dec 2026 20:20:31 +0800
X-Gm-Features: Aa3M54o8QWKYq_DyZaaizIpwxKTmoukjFMJvPfNI3nXoJfYYBC-CL0JHUxrT01E
Message-ID: <CAEEQ3wmS6Lg5HiEcPMYBpRigS5dMTUiAhDWBa72eV2XHSjkhYg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v9 00/20] Add Counter delegation ISA
 extension support
To: patchwork-bot+linux-riscv@kernel.org
Cc: Atish Patra <atish.patra@linux.dev>, linux-riscv@lists.infradead.org, will@kernel.org, 
	acme@kernel.org, anup@brainfault.org, irogers@google.com, robh@kernel.org, 
	pjw@kernel.org, mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org, 
	james.clark@linaro.org, namhyung@kernel.org, 
	linux-arm-kernel@lists.infradead.org, conor@kernel.org, 
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paul,

On Wed, Dec 9, 2026 at 4:30=E2=80=AFPM <patchwork-bot+linux-riscv@kernel.or=
g> wrote:
>
> Hello:
>
> This series was applied to riscv/linux.git (for-next)
> by Paul Walmsley <pjw@kernel.org>:
>
> On Fri, 07 Aug 2026 01:08:55 -0700 you wrote:
> > This series adds the counter delegation extension support. It is based =
on
> > very early PoC work done by Kevin Xue and mostly rewritten after that.
> > The counter delegation ISA extension(Smcdeleg/Ssccfg) actually depends
> > on multiple ISA extensions.
> >
> > 1. S[m|s]csrind : The indirect CSR extension[1] which defines additiona=
l
> >    5 ([M|S|VS]IREG2-[M|S|VS]IREG6) register to address size limitation =
of
> >    RISC-V CSR address space.
> > 2. Smstateen: The stateen bit[60] controls the access to the registers
> >    indirectly via the above indirect registers.
> > 3. Smcdeleg/Ssccfg: The counter delegation extensions[2]
> >
> > [...]
>
> Here is the summary with links:
>   - [v9,01/20] RISC-V: perf: fix resource cleanup on driver probe failure
>     (no matching commit)
>   - [v9,02/20] RISC-V: Add Smcsrind and Sscsrind ISA extension CSR defini=
tions
>     (no matching commit)
>   - [v9,03/20] RISC-V: Add Smcsrind and Sscsrind ISA extension definition=
 and parsing
>     (no matching commit)
>   - [v9,04/20] dt-bindings: riscv: add Smcsrind and Sscsrind ISA extensio=
n descriptions
>     (no matching commit)
>   - [v9,05/20] RISC-V: Define indirect CSR access helpers
>     (no matching commit)
>   - [v9,06/20] RISC-V: Add Smcntrpmf extension parsing
>     (no matching commit)
>   - [v9,07/20] dt-bindings: riscv: add Smcntrpmf ISA extension descriptio=
n
>     (no matching commit)
>   - [v9,08/20] RISC-V: Add Ssccfg extension CSR definition
>     (no matching commit)
>   - [v9,09/20] RISC-V: Add Ssccfg/Smcdeleg ISA extension definition and p=
arsing
>     (no matching commit)
>   - [v9,10/20] dt-bindings: riscv: add Counter delegation ISA extensions =
description
>     (no matching commit)
>   - [v9,11/20] RISC-V: perf: Restructure the SBI PMU code
>     https://git.kernel.org/riscv/c/2d54bac9e935
>   - [v9,12/20] RISC-V: perf: Modify the counter discovery mechanism
>     https://git.kernel.org/riscv/c/d03059d2681d
>   - [v9,13/20] RISC-V: perf: Add a mechanism to defined legacy event enco=
ding
>     https://git.kernel.org/riscv/c/e0cbd78868fe
>   - [v9,14/20] RISC-V: perf: Implement supervisor counter delegation supp=
ort
>     https://git.kernel.org/riscv/c/14e7a76e9638
>   - [v9,15/20] RISC-V: perf: Skip PMU SBI extension when not implemented
>     https://git.kernel.org/riscv/c/0a44572cfe1f
>   - [v9,16/20] RISC-V: perf: Use config2/vendor table for event to counte=
r mapping
>     https://git.kernel.org/riscv/c/9ef0496c5dfe
>   - [v9,17/20] RISC-V: perf: Add legacy event encodings via sysfs
>     https://git.kernel.org/riscv/c/b2fb86c9da47
>   - [v9,18/20] RISC-V: perf: Add Qemu virt machine events
>     https://git.kernel.org/riscv/c/8aed2e9fc76e
>   - [v9,19/20] tools/perf: Support event code for arch standard events
>     https://git.kernel.org/riscv/c/13c07cf38645
>   - [v9,20/20] tools/perf: Add RISC-V CounterIDMask event field
>     https://git.kernel.org/riscv/c/b06114f8e746
>
> You are awesome, thank you!
> --
> Deet-doot-dot, I am a bot.
> https://korg.docs.kernel.org/patchwork/pwbot.html

One issue in the applied 14/20 (14e7a76e9638): the firmware-counter
branch from the v9 patch is missing.

    } else if (pmu_sbi_is_fw_event(event)) {
            ctr_mask =3D firmware_cmask;
    }

Without it, rvpmu_sbi_ctr_get_idx() only searches *rvpmu->cmask, so a
firmware event can never match a counter. Together with the
uninitialized cinfo in 12/20 (d03059d268), firmware perf events are
unusable.

Since the applied patches differ from the v9 posting, Sashiko only saw
the v9 code. If the applied versions were posted, Sashiko could review
what actually goes into v7.5.

Sashiko still lists a number of findings on the v9 posting:
https://sashiko.dev/#/patchset/20260807-counter_delegation-v9-0-58658104e48=
7%40meta.com

Thanks,
Yunhui

>
>
>
