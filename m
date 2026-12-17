Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519777;
	b=zPvUNjdOBrTV+4EFyWa/ZrrVMjc/VCRqIlSht9uZxNxhDGKB/8mDe/Azry4JZGvl0zWS
	 5m/auCUo5R6UOF/zvsD7rRqJo7pwIR0hzWRArFuK6Jq3Pj86iJvufXCfS+yNVFV85QHel
	 mJ812CRp4BLkmDRF0KVyKLaBr4OS3bNHscHtgAqqTCx9FsjqD5W+pzhzjC1aaQXKaglIP
	 GewSS1Il/KoEKwKss4d5UFx6YY8fbqYPqyWoRgn8fsu56OCegwRLZ3Q4ZZyScJyEg1GBQ
	 OXiMq6E0fWsuUfVthmgZoXosIr+Kh1YX+kZE7bcVuEiy6c6vJRT9nnwR8W7KpOVufJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519777;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RjukrjeN5h0NuPU8bzgoM4b8x1fm8P+mrKbtftgBmDE=;
	b=WhSC+dlKhKsN7QnhsvB+VH/tBnbwKHhuXsrf11l9Wqr6MgJPGjKJ19Y+7gby9flurdzl
	 HinfiAW/Q+/P9Ok45qnPNl+Fs3EMu6ob2SKeT6bwQJUaz6R7rWnDqVy6la+Z3kmWzMukq
	 JIDQwsTBCNPHmOEMWZhnK/3PSrW/fKnVWeLyD/crc0JhCrlRoxNIuvxM2TJ1E8G0DrUtj
	 iRIDqXxU8uJMzN/wyTK1y1+qP6azX62yy+qGgdAsipXlezWlFcw3MFzsVKPqF4aTrfbim
	 45NmP7QrQ71g2cRO9reAHqwLyrt6epEkINImBoHLTn4aQy+jHfGsBEL9WSrkhNfFLxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVywE5cc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A01C606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVywE5cc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014D51F0156C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519777;
	bh=RjukrjeN5h0NuPU8bzgoM4b8x1fm8P+mrKbtftgBmDE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OVywE5ccaeojjGlqS1uMb4FBNHHN+d3VhijiuxxOuyxIuL/hz3AugO3/FzcxFLIr6
	 BOgJ/vRGcYHy4QMu1tQfCZh9KcKE33qGHu1probcw8+vTCUZxmZYVbn+OlXiUUcbnY
	 1ZW/NHWlKSATqtX85JtWV2cFxN8o77S8B6TMSnvm+ysS2FyJu/ANCcDD3k7ha7Z9Ed
	 RM7rcyonjWCcy0Hxvnwq0iWwJwzt+IV9GTR//4A+NS+QDsH6ZW0vD5HPxYXGOq6epp
	 dltoMRdozn+xN0e9xiAhXWcmtHiC7C8SMpPGOgtPdB/qVZv8kIgJ7eAd7xe2Cx6k+E
	 nb2L1j68MDN3w==
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso961227a12.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:02:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH2aDowgm+knoz1JCV0xo/zgbYhh6ckvlBS/JfYBo6NRyhW1vH4AdyOqnQ5Hs8ITAChF2OaFzrgduEt@vger.kernel.org
X-Gm-Message-State: AB4q+uG7JcKdCPXOpiZK3mwXWOOps8UwHK0uMxlWBG/bxQUg7ebbIMlA
	c67XtXFORDpOAFBH+YpwOiwuIuOwjbSzEl9R9SNF4B0DSIJwiJi4suVHWrYjzQKx0N2yE2xQUih
	RnTfpOq6LoQI6t0oEjfoYLKzOZlLsqA==
X-Received: by 2002:a05:6402:2710:b0:6bc:a8dc:54d9 with SMTP id
 4fb4d7f45d1cf-6cb345d6ad2mr1192111a12.22.1797519775598; Thu, 17 Dec 2026
 07:02:55 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216102159.1434-1-kazuruuni@gmail.com>
In-Reply-To: <20261216102159.1434-1-kazuruuni@gmail.com>
From: Rob Herring <robh@kernel.org>
Date: Thu, 17 Dec 2026 09:02:43 -0600
X-Gmail-Original-Message-ID: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
X-Gm-Features: Aa3M54qUiNoYaPa3HnDqLZs3V2C7gLPvsiDIeewj5bCLoUuaYMnuVAMsLQu30Nc
Message-ID: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
To: Seke Kazuru <kazuruuni@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org, 
	linux-mm@kvack.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 4:22=E2=80=AFAM Seke Kazuru <kazuruuni@gmail.com> w=
rote:
>
> Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
> renamed the /chosen property that carries the KHO boot memory range,
> from "linux,kho-scratch" to "linux,kho-bootmem". The writer
> (drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
> together, so a kernel only finds the range when the previous kernel
> uses the same name.
>
> The property is part of the handover between two different kernels.
> A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
> "linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
> returns without calling kho_populate(). The new kernel then boots as
> if from a cold boot, and the preserved state is lost without a
> message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
> The KHO and LUO compatible strings are equal in both kernels, so
> nothing refuses the pair. x86 is not affected, since it passes the
> range in setup_data.
>
> The /chosen binding in dt-schema documents "linux,kho-scratch", and
> no released kernel writes "linux,kho-bootmem". Restore the old name in
> both places, with a comment so that the name is not changed again. The
> rest of the rename stays.
>
> Tested on QEMU arm64 (virt) with the liveupdate selftest
> luo_kexec_simple: with this patch the preserved session is retrieved
> after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
> direction retrieves it.
>
> The fault was found with a cross-version live update test harness
> written for an ongoing study. The harness, this patch and its
> changelog were prepared with an AI coding assistant (Claude Code,
> Anthropic) and reviewed by the submitter.

The incompatibility was discussed during review of the rename and it
was a conscious decision that compatibility was not needed. Are you
saying that was wrong and there's real users in production?

Rob
