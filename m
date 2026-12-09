Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817441;
	b=LLBr+bN5nOLXtKpQHFH0LqmLT+8ImP0Z1ATFnAcAlP9TFJUjjweFV8IgOWqqceiex6ll
	 v4wzR/sZn9xlZ8eLBJxJTjPHnqhZNbQbpZjDBdxRMcgo8az1LdIab3kfjzOHA0wZKQz6X
	 NMyk3D7EQPmU19m6EtcuwDF09UK+QXq4IbvlX71EbQT4WHK1vo9sprYLE+Dcf9MteXUJz
	 EWwZEt/iin94zxnTtzl4iD7cm+DZ9pGZ1Hz8xGfiRAT6Xb3ubRvyWeTGX2CQtwEONWMsR
	 SMt0k5uRlv0f8yfNXKJfbErxdIF0av6FfCQ1IolQb5bNTSf2tBLAhwss3NAyZXnWhaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
	b=CcNm6SoWfIjXqxs2SLelQD0gxOjgGDh0MFlF9FcqVTo8soXgnzotl8bGOGykF/H6zeqT
	 UN0WuU4i0SQk077Yz3kZeFjKg10ADOeD8ax/WyOEiwJMeeegKB9dk4YfaZVNm8aDcIpF9
	 1dx7hs7zdw/DVOlvO9MU0w728dfhTcOUqlawvRv4X7NDCiYScWaRJHOjp5ejKWxcL/9JW
	 AnxnecjCKOy+/NkOHci+cugoHFvd5BGGDI8Hbtokte27A6Yc88uJMKfvtXFG0hHzJJKxe
	 xtJIOwt27qnIHcnNKiF3OIMWpCaT/cRDrdeSnxrCb8R70lgZQBqF4K2UaebhpXxXaMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=H3aEZwaW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80424606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 11:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80424606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=H3aEZwaW
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71ae5389c00so491129eaf.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 03:57:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817439; cv=none;
        d=google.com; s=arc-20260327;
        b=nPc9RawP1rxhSmA6CayMM24XStSPl1bI2wkkiHCPK4MFMYq1Bjtf3pxoloBH7PDooh
         TMyl0T3L2KNX002/4bWIWqiN7ZOtIH2QuD80WecoykjzRV11PhU9smJ7nI2HrdNV8rZ3
         5XXrG4qEFXd1tr3YLKY97ptvP+RbAPTYrPzfVOsqq0INt3BD9t3qCd2kO1OCs8BuHNAA
         hXLrmPsS1azYnpHcfT3v5S8h5cQpzhWKB+eAz9VorSva7KgT1+I644sgGwNG3s5KKLY1
         SPBbg9FmkOD7Qj7ho6SNh1qyXEtaFI+ewHLdPc46YGGUixf8WtFSWuvB4mVmgSQmdbWQ
         cu2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
        fh=YVGsOqfA+4Qy/ToHUcGqUYIH5yF9BFQbdR8eqwW7KPY=;
        b=pmSpgR2Hcs/JDR5k+RJV1W4Vki4CYq6cTcV9YsYLtMX8DUsw2+7tZIlWWwsObUNz7U
         BU72OrbPQY7eoI14rMFqT+pa0UbSovakqioMJrbfnZt5azXEXB3ui+9f7YUgKwL1a0uC
         R4zPQntjkiB0XNbDgqpA5HBgz8i8l8PcGn5WePRi3cbOwDIAi5wsq5oL01xkCOLYij/o
         VYzN0ZPHuyn9PapAFEuvg7e5S1jSn39ZFXMM5WAPJTCUp5h0UfwlwYSw6L/y0oNMBt4N
         Sqw2F3VrC7YEMQzy1156MwuIwN43pYuy8DJzkzSydMjFMzRYoR3ArqBnXh7E5z18gq28
         homQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796817439; x=1797422239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
        b=H3aEZwaWUKbJa7yJmqGCYG/4oZFyJWnTjzZG7lHZkMd+esAA5g8LmsohBshOpgzkZE
         M/I8Pl7WP3OoBZ+z5+9pdOlP3gvoikTe7YpWBE+c+rM0fh6OgqRAYvCDgvJkNviIxDj2
         uWTrHAODAhCpHj08zsDrc7JTrfdXeoBDvgn6NKViVEww1AoSWaJDKD3ypWwRuABV0/gD
         x6bGhuLHNMnW/Pi4MOf8fn8LgJMpR85R4iWCsJWSYeHIYJsamH/LhZqAh/+EGHAd5d14
         BiB2PYG3EmeVwMrbUkF3i2aryp5p6tFlsT+v3buRWDIQRkcF8sfdyrqaAyY6n4Td+qpQ
         b8nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817439; x=1797422239;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
        b=wJfI48QOljzUtUj/2ytTwWzYLMJGVnDg1KLnED7BPclj8+uGKswOb7Dm/+UDbHbzCT
         +Q5HSdUKmwC+7mhaC3PFjL6y1O+9rEukJ3SawfgL+21xGFE9NxXp0miJ9e1XjLbr4SkI
         3vTkuWu1wiJNPUzfxv6S+y8pT1ddAs9t9E68JirMORlLYDILki4nRjtazAia2aLy1Kyp
         4pPwebcDcyEgyo34TYp4Ftl/iywMhA1V43owiw4G600t5t9KP8PAa7qwT6YEsZl30kND
         imcI0LwIQvoeZjV/52n+n86rzSYNPqc1Nygzc1tlWhLi85L4JupIfgspsF93H1NMqEpH
         5q7Q==
X-Forwarded-Encrypted: i=1; AL+hErFDVr3nAwEhf+1guPiYZX/CPKlgwq0I5Fco3+rZ6+bUNCUIh32K97A9dVUe/Nyzox+bk5F9d0UhKP8J@vger.kernel.org
X-Gm-Message-State: APuU4Z8+rWp6w/9NY4+eYOE+ZzK7ki9OTYZumB7feSKy7pspPe4T6YI/
	HZqwcMQIZNwx+7vDcdH6mfixUFlw1SjVHirHk0jQT61JN/IiUJMheUAspEV2czK9tvBj1NsPIqb
	3R8V1Vb210vhkTXFnrTViKg6a1F0ukRsRzS60oqIaLA==
X-Gm-Gg: AZFdTZcexaR7e0VLFBm5S/+GXRY4NH9Z0y3lc3OpJ7XcSub28b45d/Y4GrH2GSERiu4
	UbO7qzs5gqa1lVv1H8vfFG6AEdn2CxMW2viBMTIiBGWnsGc0b11xw/1AL5pDsTgPIF7Fw8ItNay
	3bmmXVFac56b0Q+ygSsXqcKl3/0JNv96Y0QzOKeXEdKadpO+Fol5GKbtHVtJYo7irNFlgGMld9Y
	TjQwV1N8yUYC63/5ocfuYDe04gHUix1aDHIWLP8LlQExibnay2Fz6wj2aq8a+AqgyQhU5fcwKOr
	yTYdNSFw7YglJcAZhJNAf52Dl7bAwg5ZrJOU/0sccUSLZCeZY7OFZBN0CVJ0c+pUzBryMXvQijs
	aQK0vICdcoj79zfASjsEFvDamAZFDFTpc0FfTFbzuJEiSyOdf4dTCfC20RWeg
X-Received: by 2002:a05:6820:61e:b0:71a:f900:5348 with SMTP id
 006d021491bc7-71c299e08c8mr1724891eaf.32.1796817439250; Wed, 09 Dec 2026
 03:57:19 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <20260807-counter_delegation-v9-14-58658104e487@meta.com> <af832d45-c73f-8ccc-45a5-d9e2633ef7da@kernel.org>
In-Reply-To: <af832d45-c73f-8ccc-45a5-d9e2633ef7da@kernel.org>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 9 Dec 2026 19:57:07 +0800
X-Gm-Features: Aa3M54ql2QF5YK8pEuQSQgGpE-MHkRCmDJbsMaX-RCltfi2gVtSn3wbr5PFkGMs
Message-ID: <CAEEQ3wm7LxfJMXkeGfuLc5u1Ni5a__2wOUV4kJZxCAJ2JGCxHA@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v9 14/20] RISC-V: perf: Implement
 supervisor counter delegation support
To: Paul Walmsley <pjw@kernel.org>
Cc: Atish Patra <atish.patra@linux.dev>, Will Deacon <will@kernel.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Anup Patel <anup@brainfault.org>, Ian Rogers <irogers@google.com>, 
	Rob Herring <robh@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, James Clark <james.clark@linaro.org>, 
	Namhyung Kim <namhyung@kernel.org>, linux-riscv@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, Conor Dooley <conor@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paul,

On Wed, Dec 9, 2026 at 4:19=E2=80=AFPM Paul Walmsley <pjw@kernel.org> wrote=
:
>
> On Fri, 7 Aug 2026, Atish Patra wrote:
>
> > From: Atish Patra <atishp@rivosinc.com>
> >
> > There are few new RISC-V ISA exensions (ssccfg, sscsrind, smcntrpmf) wh=
ich
> > allows the hpmcounter/hpmevents to be programmed directly from S-mode. =
The
> > implementation detects the ISA extension at runtime and uses them if
> > available instead of SBI PMU extension. SBI PMU extension will still be
> > used for firmware counters if the user requests it.
> >
> > The current linux driver relies on event encoding defined by SBI PMU
> > specification for standard perf events. However, there are no standard
> > event encoding available in the ISA. In the future, we may want to
> > decouple the counter delegation and SBI PMU completely. In that case,
> > counter delegation supported platforms must rely on the event encoding
> > defined in the perf json file or in the pmu driver.
> >
> > For firmware events, it will continue to use the SBI PMU encoding as
> > one can not support firmware event without SBI PMU.
> >
> > Signed-off-by: Atish Patra <atishp@rivosinc.com>
> > Reviewed-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
> > Tested-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
>
> Thanks, queued for v7.5.  As with some of the previous patches, I had to
> make some changes in order to apply it, so I'd appreciate it if you could
> take a look at what was applied.

In the applied d03059d268, cinfo is a local union that is never
initialized, yet cinfo.type is read directly:

union sbi_pmu_ctr_info cinfo;
...
if (ret.error)
        continue;

if (cinfo.type =3D=3D SBI_PMU_CTR_TYPE_FW) {

The v9 patch had "cinfo.value =3D ret.value;" before the type check; it
was dropped when the masks were switched to DECLARE_BITMAP. The
surrounding code still reads cinfo, so the applied version uses an
uninitialized local.

Thanks,
Yunhui

>
>
> - Paul
>
