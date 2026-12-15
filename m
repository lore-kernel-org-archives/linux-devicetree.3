Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319830;
	b=uiwZoUeTUycovZnJt+I8PfmN6A9Np1ybY5cPT44dY9pGq7pKGim+VACdaMyg/0Z9NO6a
	 KLAnL58CleIa/BGImOHx4OC3xHbKFHMPej+noJu16b/bT92lLrcs4GVBnue374yHyW2kk
	 zWBdNiJQCmnFeFmiJ54Pa9b8ZSbXkr/huZS+cFafx6BKSdU7cxMOfPnyupRbXduNnlvBi
	 aISdMfb6htFx+00Jv7HRYJVBg1c/tythQnjgAW1bORWp/dOT4JGvQTPabnU6Lck7GYZA+
	 mfasKBGCGybRmQuEWJpuiaMcqkOCwDN97DRuKgKG6sCAR9f5Mdkj2UTfZEUGf0UaDnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1cvCuovqJEDs3E7rIOrfMZDT3Vh0xsShF/AQC/W18X4=;
	b=yev9MbtZD2b26LZyZ+2Robtt6GEwq4kSPlruMoUj/wAiea+1mKyQGA4WMYDtXWpNZvey
	 mZvdT0D+FCw5vSVXYEfjCQM+7Y78/L3OIL4IYMSc9fUFSOTEUwjwfhz9A4Yi/x/CcS2Pe
	 Ou4fYW9tntG92/cJgYigPwaIiJvag3VsCFqzP5Yuj5Gq+nakt7pjYEh2LpWtlIR6t0YAA
	 F+HVeXggBCjniKN6ITHyG77rWs3/ghULPS6bteOM2l6XAdnUJQ2r3VWQizk3ekuc495Xt
	 LveuV/asy+AGX9cUPEuOnOZRPH88/Oxgeyz/5Y7T670YVuXongGvmjyJVwWR1GsL+2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vxYuJYSF;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2B2606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2B2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vxYuJYSF
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso207882a12.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319829; x=1797924629; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1cvCuovqJEDs3E7rIOrfMZDT3Vh0xsShF/AQC/W18X4=;
        b=vxYuJYSFRxlNWbBvuwrs+cBSRPkDW+Uu12e7k+nJ48V0o9AF+5cBat+CoxVa4Ms8eY
         RPOzHcNBayDTGandlmL76gKYf5abcLICX5AKqKwU+n0+niH9rvNJCpT4NmJw0d+Qnway
         QYcShlTN7P7LBJi57bnYWLEK6dvvdYdfdv3Zd4czAEcIoXc+0mxC1BVsURRSAfRlrGFn
         9HSZDDMOOlNB8aybf2TeuKUqRMv+QcaLRsoJ2t6p3g27OW92U8CPdO0a/Jbyyjc51P3n
         fB8Wmwz44qtpFG/enSYrt98WEdAVrbUXCmvS9AKTC9fAJKhB/awm5wVizL6XPoKt1bXL
         si2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319829; x=1797924629;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cvCuovqJEDs3E7rIOrfMZDT3Vh0xsShF/AQC/W18X4=;
        b=KzlrVa6aBtpGTqcrubFt/sSZ7klvXgvv9DWk2H19hVV0uxwMr5Mrhhh5czPvBp5Bcv
         6LylSNvk6AHN4mVA/bR2QeBK/by2N+t5pCyh7kdCbMPZcV6MEdQXqDWbCIhIfTfLZqnQ
         dM4F//VQKX6gTuoysRJK+PZo9BhsnanEQeiDGTImbQes5im8QVIM/qn1PbUee9hvTESb
         tbDbYl6FNBPlKSp6p8XACTcjIy/J95UAzAGs+7Oa+J93J35v9fmJjfdwPVU+AO995ZQ8
         8k8lhu35FWmeW7PVPPNQskr/BQZtsIKsOXSa1NCvqUhR1/S74nh5Cwd5MRZNFbEq7rbB
         4eww==
X-Forwarded-Encrypted: i=1; AL+hErHHk1hUwR6B+hsc0cDfLpaWOFC7bqnuqAK7MtC1HgFzY10Ykg/N5alVqyYp7VAwYCjY09zGESetKDSM@vger.kernel.org
X-Gm-Message-State: APuU4Z/Bc3mHc7ac2bHIEB86r1UKvDTYdNstgGYA/RkNavWgcjsKsNpk
	2Z1OmUGLERH2yPxPzwnUILG16zt3dAUgpnvyNPv03NYYLkuuWFzg//7h
X-Gm-Gg: AZFdTZdwiuRAQZTpHAPRjrkZmJtkHv13krMhfXv/KeHTcKtAKdjP/fFxYWeeCDMOEUL
	xiFYBesFwUdT8vclC4Wn/gwiB/quxMIXNRb7C7KZ1bg4WxBO2Q7r43WyaottA/ei8nXnRDmDhRh
	gDMB3pdD2xzTjcynbMlN3zwN5XsKaNS4G+RAswLNyElpniPFWj7s0VE7qixYF97wk0x+20/XxCX
	2YGChpErU91jKEj909c58n9wMLaVdO7PI0ckPaFXybDC2zgVVMb4wNflI7bX+ao4HxJ1ND9Pt8u
	T1/ZkgnuO/JY7ZlVKrZKi84Nmwf3cR+i6pTyllzITEP9BgzOwS58MgtPFA84T/R8v3ykeXOCQL/
	ocPiNG/woZ9X3xOcEUvPwxEkrHhpViRshrM8X2s+eTn3TjU040vco+nfYMAIwAEKN8anMlU95kD
	3esWWLmjS1sgXdgS8v8nAw7DRF3jm4mufCoyY1wXgInrgJGvHM4k/JxxGugDrigskHky38FTsXn
	Q7NbfdeOoCd18DA87uwaNEvBPA0fvsX+u1zT+Z2RAUUg0rVvzv/KmcgMzK7sic/BfIdrMvrs90E
	beBjrwVsXIz53Ua+weeVR7XqhdFJu6vvg27CvYujQBPqbj0p8gOPo5A74+AxMGxItdpRznqwPMN
	YYNRpz18gF8ev4qaOq1JuSIcvtCkkiKQLb8YYV2pLE0iru87fHU+FIkwh7QnUupa9n6+G5hbuL4
	f72t6rkToP1eWQxHxblqe1Jx2VppQdl0pSKAi60KW2PPw1CvTVv6CYBj+2ZpWATHEl3Q==
X-Received: by 2002:a05:6372:458d:b0:3eb:b9e1:4341 with SMTP id adf61e73a8af0-42707bff512mr1427093637.67.1797319828965;
        Mon, 14 Dec 2026 23:30:28 -0800 (PST)
Received: from lcwang-Precision-3630-Tower.. (125-227-154-99.hinet-ip.hinet.net. [125.227.154.99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c83c89d2sm840244a12.1.2026.12.14.23.30.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:30:28 -0800 (PST)
From: LiangCheng Wang <zaq14760@gmail.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: "Thakkar, Devarsh" <devarsht@ti.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Menon, Nishanth" <nm@ti.com>,
	"Raghavendra, Vignesh" <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	"SAHU, JEEVAN KUMAR" <j-sahu@ti.com>,
	"Hegde, Yogesh" <y-hegde@ti.com>,
	"Sadik, Shaik Mahammed" <s-sadik@ti.com>,
	"Bajjuri, Praneeth" <praneeth@ti.com>
Subject: Re: [PATCH v3 00/14] Add DRM driver for Solomon SSD16xx e-paper display controllers
Date: Tue, 15 Dec 2026 15:30:03 +0800
Message-Id: <20261215073003.3145228-1-zaq14760@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ax-zZGuTCiZkyrHR@houat>
References: <20261019213726.4145532-1-devarsht@ti.com> <xlv1o6bweu88.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb> <avMWcdpHuf8CX41p@houat> <ff738606-0ca7-44d9-8389-43bafd624b9e@ti.com> <ax-zZGuTCiZkyrHR@houat>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 01:26:39PM +0100, Maxime Ripard wrote:
> I guess part of that issue is that you don't have a compositor that
> always run, and maybe that's your issue right there. Having one always
> running would solve both of these issues.

Hi Maxime, Devarsh,

I'd like to share some experience that supports this.

I previously wrote a standalone DRM driver for the Mayqueen
PIXPAPER-426M (SSD1677) [1]. As discussed in that thread, the plan is
to fold support for this panel into Devarsh's SSD16xx driver.

Using a downstream version of that driver, I brought the panel up as
the primary display of an RK3588 board running Android 14, with
drm_hwcomposer and without any custom KMS properties. Since the driver
uses GEM SHMEM, drm_hwcomposer imports the ClientTarget through its
regular PRIME path. (The slides also mention a CPU-copy workaround in
drm_hwcomposer; it was only needed with GEM DMA and is no longer
used.)

SurfaceFlinger acts as an always-running compositor, so the DRM master
never changes; apps starting and exiting are handled entirely in
SurfaceFlinger. Screen off/on simply disables and re-enables the CRTC.

The main kernel-side gap was not a property but the vblank and commit
completion events. The panel has no scanout or vblank, and a refresh
takes several seconds, so the demo driver fakes a vblank (downstream
only) and sends the commit event only once the refresh has finished.
drm_hwcomposer waits for the previous present fence before the next
commit, so the pipeline throttles itself to the panel's speed.

The driver currently always does a full refresh with 1-bit monochrome
output.

I presented this at OSS Japan 2026; the slides are at [2].

[1] https://lore.kernel.org/all/20260529-bar-v3-0-5c2ac1c751ee@gmail.com/
[2] https://ossjapan2026.sched.com/event/2YNRL/

Best regards,
Liang-Cheng Wang
