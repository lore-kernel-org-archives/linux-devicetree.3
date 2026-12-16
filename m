Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436015;
	b=gxmQWqoVsZ1Ka6uprLHfd6jW8hPkeuxOhicN5y8oq0hMei8BwCLao6gkFxPwcF+gFUQm
	 VGYwsCGGuG9eKAkeSDNcClwD8yjs/YPoIAcQ2/+vvdUE2jQw1xW3uXyt3oFsBW5JionuL
	 s/7XLPx4T3Zxid0ejr9aZ4ws50592k+xSRTbXQV10xSK3+r5PNyhoqNsUqov/2qijU1Ay
	 mPg7w0jKfSWJ7kCHP8+wFzIYtkwf48k037qU5NxEfPPmE7trxfpcBgPp3bududp9WPa3x
	 ydWwbD/es4GRrEsQLJGZ7XjeD78umqY+lK3YRBQnET/1fbEB+ny8Ye8FJUvGvzALQ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436015;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3kpmRdCyNWXoR2A6Pix84bi2KzhlhIIvxYTtnD1WOsw=;
	b=Lk9oB63w83LbqJI1vVvdAOtS5QOQ/WJrRewTkLiMwGfJYq6YpGyBnvBpuaA+AVFVqj8c
	 kh0Fkx1MZvfUksH8plRlI9Y+BZP6MI9lczaul6c+/ztuK3RV8WuEGEAG1wDkUXLt8QQR4
	 GRS84DTLrNdLBq4Mdt9ViejCcVICNJnP4JxnRxTTenbSN3ZMNcehT2k6HnO1Hm9kEvGzf
	 4ShOhPdfniAM2RCzBx/npv9XzVvs6PzcAbh3zGuaMFUqFbkT+Ga+91qxu1qsH9V+INssi
	 86i3BjlhhTDVKPVgNwAOC0+dzt15tZxNIn5eQMpSzUc9MTx8bQq4+yF2WYw0gmiPmqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6A5606A32D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F6A5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so127647f8f.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:46:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436013; x=1798040813;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3kpmRdCyNWXoR2A6Pix84bi2KzhlhIIvxYTtnD1WOsw=;
        b=Jk8vB0sax3va4DpziAC/+gzkWfSahLDoLKnyWub2lAnQZFqHYC2V3J39drdT2J1tS8
         wd2gf1SPLobgAMTIORDg7cPOIeulv+gT5Tqe0WgoSbCjT+Anbwj42uWBRiem+DmPF0Ib
         eV0+4p0+2WoeJTE0bBFOXb1Y14zWF+YNWko6yevBz8UFln2YQ3wW2727zSxcXjK/nQB4
         HKnL16FgECfaVverx3EeafkJjI6iH1/+3HMr2RtKAee645nJ14MdT4mhJ3lrTv5JEvAR
         tVZXrIM11UBsurF8tCtc4eVWCSfDgfmy5/eMoQxE7503tPG6TQ/SkgxpCGyzp1/dHOpO
         syig==
X-Forwarded-Encrypted: i=1; AL+hErE+ok/bH4vb+tPZidrDqI3HVvK24AP+UgFi+AfkQ75XfhpLqrYHAfYg9hbG4Tb7ap9oDSMV+5c3+hsO@vger.kernel.org
X-Gm-Message-State: AB4q+uE4VKSigRH53zXAhKUzzgJ5Wv6OpU4azzLzZVTNynk/DmJCWv8N
	FJ8XI0g3UjlLQarCiGqN9Me9Mqn1SL3P5apr3BWm0ztlXX2jefhzJ8HS
X-Gm-Gg: AZFdTZeUFJRxgl0eSYZOcyLpNgI1j+19mxOrUjrgIQvCWEI7uw+Y56WanEiMFJADxKO
	A96vxTmLozCqxpcRtPQGW0VDqBI49NieMctdhd44ICzBEglnd8l5z/6bmhdNVyVhnh3eFS98PdM
	jMod81WPSk8cK2z1T6386Nsau0f7qGqW7YN9+lWBcG99U+FCWxFd7sRNZoBjRhz/jFvI8fmK3v0
	eEXzgHZ4zS1x/6n5X4o8Zn8bqSwoZEfb7v3umJE/NFzZvGZAceHlQ8bs5EPwj+3ZxpZXTo2SHMB
	RtKJR39wlWkrGsUpGi//s1zbET2CU4VJBj3w+mXsiv3o5DZ5+/7Me2fPjr7bnGsuKynU4Lf4eJu
	mm3/iBL/rlqIke+g7EdDv9GFxC8hjyaak0UQzImCDjCmramsN9ezAFgTom+ko+Fk7L87gkdh5MT
	VcwNSLBxGP9rsjAJLFyGoIkpBBetgR+GnuZTGRrxGkxGF+giwxmYpIQpQwHKULVKA7ao5wdm1mj
	SFNJcT4Uu1Szfh9Lq6dHhq0oDDb2I+JY3AtsMVCwVq0PpJaAELCd5Z8PgHlF5hN+3ZBU3/2euMH
	XbkFL8jEfze/iIh2Taje28PqOWZrWijN9RGNyAJxHema7mxiZAFx0zWoMOgND5rsgRTzwI07oMB
	O6FYE/5tTcVkDEM34K6jiFMNPUfhxvan0veOAfFgnVPL94Q==
X-Received: by 2002:a05:6000:2709:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4eb8483ec17mr766742f8f.19.1797436013376;
        Wed, 16 Dec 2026 07:46:53 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm6251570f8f.28.2026.12.16.07.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:46:52 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	Ronald Claveau <linux-kernel-dev@aliel.fr>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali GPU
Date: Wed, 16 Dec 2026 15:46:50 +0000
Message-ID: <20261216154650.1406363-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
References: <20261213100421.907799-1-tanure@linux.com> <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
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

Hi Neil,

On 12/14/26 09:51, Neil Armstrong wrote:
> It would be better to reuse the current drm/meson by making it more
> modular, try to move the current GX/G12 code into callbacks and implement
> the T7 with this.

OK, I will do that. I compared the registers: of the 81 VPU registers in
the T7 driver that meson_registers.h also defines, 79 have the same
address as on G12A. Only the two OSD scaler control registers moved. So
most of the T7 VPU code is already in drm/meson, and the T7 part becomes
small: the encoder routing through the secure monitor, the per-OSD
colour matrix, the OSD blend and scaler setup, and the video clocks
through CCF.

My plan:
1. A refactor with no functional change: a per-SoC ops structure in the
   match data replaces the meson_vpu_is_compatible() checks in the
   plane, CRTC, VIU, VPP and HDMI encoder code. I can test G12 on a VIM3
   (G12B). I have no GX board, so I would need help to test GXBB, GXL
   and GXM.
2. T7 VPU support as one more set of callbacks.

I would base this on Ronald's CCF series, because it also changes
meson_drv.c, meson_vclk.c and the VPU binding. Is that fine with you, or
should I wait until it is merged?

> Separate nodes, as today for GX/G12.

OK. The T7 HDMI transmitter becomes its own node and a drm_bridge driver
(DRM_BRIDGE_OP_HDMI), linked to VPU port 1 and to an hdmi-connector
node. The HDMI PLL and video clock setup stays on the VPU side, as
meson_encoder_hdmi does today.

Other changes for the next version:
- The T7 HDMI TX PHY has its own register block in the analog control
  area, accessed by MMIO, so I would keep it as a separate PHY driver.
  If you and Martin prefer it inside phy-meson-hdmi-tx.c once Ronald's
  series lands, I can move it there.
- The clock patches (HDMI PLL fix, video, VPU and HDMI TX clocks) go to
  their own series. My vid-pll-div patch does the same as Ronald's
  03/18, so I drop it and use his.
- The cursor plane comes later, as a separate patch.

Thanks,
Lucas
