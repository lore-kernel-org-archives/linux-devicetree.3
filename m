Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430120;
	b=yis8Y/Lkp09U5peAxVSO2jCjtDq9l6+cBzyBKMIaXacbradOiuRl5CY4klLKOGfd0OW6
	 ekuar3JGZe+9s4Pw7FwQ2PWNo+jkx0BWZnD8bgx13RLqFRsHOyMzA5MdhEipOqf30vMQU
	 O3ornXGAeDjEIPPSZJMSGjBmBGAuC4w7R/4qYTc9C8HQocrCpzdfoePrphcrgC5JfRdb6
	 qYoQZ2vaQceyznKZ470P+3cED3sQax1BpVFR6n+Bl2S1GiFCmTc/gWJSSbVQ6sYneg6Wz
	 jE01TlowhAzeQCREHpUNPDObos/folzdso/Xh6oOmlqcoPxBywaskBWg7hMfnQhc1YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qCdanTa8mJTp74BGHh3U42vPyc5iNX3ziA10aEK987M=;
	b=heRYJd7uh165nQ5pdDM6onENSkjMSV6PYB/aIj3rkS1ujB4T/UnyPCFuNxxPJkEzMOYy
	 KQg48KLMJHY+rYMcqg4PyxARVbOv8vqhCJ4mIRSJ9z9MDT0Zg5mnDiD0rJTMm0w2yWGJq
	 tTLwzhsWTsmzbr4FBsbz9zgkFdeqUiqMa/Ffym8b9YpNnpwZkH+o52MEAu5lsQCWDgiZz
	 uhWl91UvyjYDmyPcJ4t1t5TylNjUot1dCxe97iqEMOFA8vOmWQKXiIlUlHET2WyRQuL6v
	 wEXC9O3+vEQhnXfYDWLZ5ma3mrafvP3PChatV827yQno51oocCp71oKmf9TkcvkPRcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqQ6FzZu;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79506606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79506606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqQ6FzZu
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b955bb851aso54068a91.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430119; x=1798034919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qCdanTa8mJTp74BGHh3U42vPyc5iNX3ziA10aEK987M=;
        b=fqQ6FzZuw4K3cOTYQaKw+2wteOrqie0Rr6Lodfvk3MbELPkNzQKrxRjUbUz2XQ3258
         GksLE1cEGl/Mj5DvO4en67pA6Ust61TchBZp40uZKnspwHCiHhg3PlMQ5xHEiVtSNnch
         bXAgnPIqDboAvFZkeKAjxp9vn47PN9OrCLDJ/hXWJunWlEPmP+LJKRsUG78XinbJ34cx
         tAyxqKerdE7jXN7BpD+MhWZVsLe/Skw7ga5srKfDuZFINiqeUrcFx4XaDh7K7Zo16LCT
         lwHcjk0DNB4puAYv7ZQUAamwd2AFGxykcegpBDNHB4XbmJyj8FT6aHkRN/yU9pk6cPao
         USlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430119; x=1798034919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qCdanTa8mJTp74BGHh3U42vPyc5iNX3ziA10aEK987M=;
        b=CUWJCuenhiKuev+4XdOzZiS/LZ1QM7WAftkHrdlhuHEu8mN2zd1badN+BtAZh3mEwq
         Auevaq1VG9OqtHhsOwQW6odXR3xnvRqglIFnm7L91eJ053eID5/VwjTI8Be0oStJMkAQ
         csQ7XOZIjiQQUmrrleljC8fOoK0GWrvgsJ6d/g3NitXhbm1d4qNx7lrGt0mSydvrvSST
         2WnGZi80HGnQA00QXnQT36waARGiQjXsiLtpXMlCnQmBCGSh6c4k6/P3eFJvoEMd0khp
         EiCmhklX+pMHgQ9YstojKyONjOPOGz2B3CFaZ2HJT2JSkH2uXvyKYs/w1i6vx+N+o3nc
         cKog==
X-Forwarded-Encrypted: i=1; AL+hErExsIVXfxEqN/PvuaP/xSm4uIiktGQ/qwryW+w4amSdYf8FhsXdqBkBHIej40lxZkXDrootiYd8Xjgv@vger.kernel.org
X-Gm-Message-State: AB4q+uFNUCwkHsX/uBGSRT6MV7ati1kOGXnjf2StHBE/ujNv6ZtpMZQt
	ecQHGyI7Y0F/MOloq0MlAsXHdOZuhz7hSlurDhn0ZqFrPYiZbjFKAWuz
X-Gm-Gg: AZFdTZecBLK2t9V2gN22xaYtmssXEmc9whE89z/7STd+IqcasaStc5/25h/i7n7tW6q
	kRgra0cbo032cYphrtgdaxK5eG1AO5GUEfKh/XxiJNJXwyNgGGCmcERMXIUb9VdS39LsVGyXx9h
	P79eIx6byY8KHOSoFLLFDdTPlak6DrVjJThboDjVLfhEnayudkOZ2RhKrDv9G3lcjKHIdbTWt/o
	fjzUb+PSx+L8R9a8fKm+cdQ7gKLFF0LFlA7z07HPaOqwTXCHejcAWCY/uDXtibnmo4AIRaZpESJ
	hCg7Qxt5TzJGy+eNeouYpDpt5he5D9gpnEm+0G5e3r9YYpdlgkRUx2HDoo8ZgCHDDW/s2xmS8sP
	aJhJuGsr4WmnsbUr/G9ltNw2cMBqIZZdOMQJgjN8BgbxcacfS+lsGtQaa2VTxnfD4xWIpuOlM9B
	6Uv+Q1mW0bZPQ67vilIN1LOlg3qtzd/EZmRaj6Hmhy6k54Xsy1Eu51pbMHW+9WtZCw6e29wKGbr
	h1BfSQqZ72+RlVNps806Op94yQ8yNDWnOBG21RBLJlB+cerB2wT/XYowhs8vZODaoAAAOHDK/7y
	9ySRWnKFXHLh3YAvWBkGlDM0/xrm00DEnRSPTjxrvO6RLydt983iYw==
X-Received: by 2002:a17:90b:35cb:b0:3b4:9d6:5be1 with SMTP id 98e67ed59e1d1-3b9461c6e2amr4669072a91.4.1797430118773;
        Wed, 16 Dec 2026 06:08:38 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef797055f3sm5324638b3a.16.2026.12.16.06.08.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:08:38 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: git@fhannenheim.net
Cc: andersson@kernel.org,
	casey.connolly@linaro.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	drgitx@gmail.com,
	jf.bobier@gmail.com,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	robh@kernel.org
Subject: Re: [PATCH RESEND v6 2/3] arm64: dts: qcom: Add sm8250-oneplus-common.dtsi
Date: Wed, 16 Dec 2026 22:08:29 +0800
Message-ID: <20261216140829.3579858-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
References: <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Frieder,

> +			clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,

I hit an intermittent boot hang on a OnePlus 8T (kebab) running
Armbian's 7.3.8 kernel. The image combines this framebuffer node
with native MSM DSI support. Armbian carries a port of Caleb
Connolly's out-of-tree Samsung AMB655X panel driver from the
June 2024 OnePlus 8T series on dri-devel [1].

The hung-task stacks suggest a deadlock. While preparing a display
clock, simpledrm held the clock prepare mutex and waited in runtime
resume via clk_pm_runtime_get(). At the same time, the MDSS runtime
suspend worker was waiting for that mutex in clk_unprepare(). On
some successful boots, msm registered first and simpledrm registered
later, leaving both DRM cards present after boot.

I rebuilt and flashed an image with the clocks and MDSS_GDSC
power-domains properties removed from /chosen/framebuffer-0. The
image booted with the native display driver enabled and exposed one
DRM card.

The framebuffer's clock list includes the DSI pixel and byte
clocks. Those references let simpledrm prepare clocks in the same
display pipeline that msm is trying to runtime-suspend. Could we
omit the framebuffer's clocks property in this series if scanout
survives unused-clock cleanup with only the firmware framebuffer?
If that setup needs the clocks, could the follow-up that enables
the native DSI panel also drop the framebuffer clock references?

The upstream Elish and Samsung SM8250 device trees omit clocks and
power-domains from their simple-framebuffer nodes [2][3]. The Sony
Xperia Edo device tree carries the same clock list and documents why
it needs it to survive unused-clock cleanup without a panel driver
[4].

The cover letter mentions follow-up series for additional hardware.
Are there plans to pick up Caleb's AMB655X panel series again and
enable the Adreno 650 GPU on kebab? Armbian also carries the board
DT changes to enable the GPU.

Thanks,
Jianfeng

[1] https://marc.info/?l=dri-devel&m=171977260119406&w=2
[2] https://github.com/torvalds/linux/blob/v7.3/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi#L43-L50
[3] https://github.com/torvalds/linux/blob/v7.3/arch/arm64/boot/dts/qcom/sm8250-samsung-common.dtsi#L15-L22
[4] https://github.com/torvalds/linux/blob/v7.3/arch/arm64/boot/dts/qcom/sm8250-sony-xperia-edo.dtsi#L39-L52
