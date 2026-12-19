Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640498;
	b=M4hfIb3+8lnXDBQaQVsaMp+8CbdMN5AjAj0MG+TUKdcl86Ob2COPZl9Kvy73/4fVEKHV
	 suy6er4CR6+WoefycxrIgAbkbnda5jkKeb/X1Qhtc0+LBa6/f5udiUz30rYB+afo1j7+z
	 jgZvdeeUnd5albZnxfRcQIL169Tsf+qEV9u9NnWYUY3bDGX6tlnnU+NiXcblSTZhf3uJC
	 wBUt2fXvetPBJ2ebPt9AM0RIJzSCY2Low88EUHoN23ZlKv+gID7TX4uJQ6caz2rZWa2oF
	 wYY2Coy2SPHb6/YWAxF9cKLbWf/kpGn0XjV0ZH0S8z9QmLoVLKWgtLW94n25lWozSCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/fDlBcslp8GbsbVIWH70ZSuBKkaWco+/lYE0YumLBes=;
	b=T/Yv+ogAhKDdsXhNNm1TSu7uYhLSvi7Ji5DnW5Sq6NrVZ9L000oxCHneTzdtoKKp3TVm
	 7FxDM+gGnXgfpmMdZhgKj9lkJzlM3xZCSagqy/b+HKHMF4qrpDOk0TLJFMAhUD6BQx0gw
	 FQHkRIVMTi2kncE3sSGbCS76WuvIcg1aJYYX7BQbtbYfgUomuZgT2MUOnlxpcxMWyQYKv
	 HtjcbFP4haFmSVAlLPC5SkIUS7kIFRFCEe04ydYxkJf00v+lN54LbeIIrdqNQYH7pM0i4
	 oCqGIrLBKpR6EF2pN+RqIPA3TE6Odjn8uhAce5jSXSRibv5VcLpmned2NEHY/bYazVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aOBTZs/V";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F86606A32E
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 00:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F86606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOBTZs/V
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso899101f8f.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797640496; x=1798245296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fDlBcslp8GbsbVIWH70ZSuBKkaWco+/lYE0YumLBes=;
        b=aOBTZs/VUfDVItZh62i4jJA8Y9ZmpWeaZbwPU41sKha/JlZsYpjQ8SIfib41xPYu38
         zk53uLEAssKfLeYrwUWppxsbJwKTKvIKfyR34H9zbxAMsMGNpxTJe85BjDzGamMOSm67
         Rlqs746JHOyfIO6ueLyEUO0GA3XWeOTyHCFYSnFs675GLXeUDoeafq3f4IQRWwB07zgZ
         N0XSZMKqzvoiuoaihlkDUgOzLZDkqgUo+rCFHA8rJnG+5QU1Bz7gbyYxTwFBl1aEd1VG
         VEWCN8wScHUZI2Cpu+6BHXPeh1o4f07sIJOxmDZQDikZiP5+8AKF8zGHPxvh7i5PaLav
         98Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797640496; x=1798245296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/fDlBcslp8GbsbVIWH70ZSuBKkaWco+/lYE0YumLBes=;
        b=BKJiHcX3zL7PHvI20sbNsIgFrjI9mo7T34ytQX0FD0gvRfKsVzJ3pRDfSId+Q5mbtC
         wYWRNBJk3DrZN0DSo7x+WxT9xFMG6a9WM8J6mI0YdITauHM3bL5wx+XnaRXnCTJbk+Cr
         +bVTi5oqKAr5Fs4rdMmxZxLNq9kkobAR4QDRdiNgwfglCIzYNmwlVLO/N8UhMSq6fBfW
         zznM3BvmjnWmPjWzEZW0ty3KIwCWGH3xqTAawUa0gxo3ei4RKqrn5tEM1gzgSe/5196U
         dWCGdx1WMludvD8TVW7vXJP744XNVidKIvXi9ADaQN2LP2FKBjPxWmpKfoJgXCUgu/JX
         Nq7w==
X-Forwarded-Encrypted: i=1; AL+hErEkYNkeyKazAigU2C0q/IPP7KzRn2OE0rsX2vwZcO2yF5jWbXnb4zzRMN1trOjcG9OV25mnMzBmf37o@vger.kernel.org
X-Gm-Message-State: AB4q+uFMTp9ruotieOQyWLRiqNi5pEuhb26VYh/e5GOlLvAdQq0V/lZk
	Fb8Yg9NiW0t8Bi/MeBM9LuSYo1V7y0GcCmpFo7TBk+HQzmNKI7EB0ZAc
X-Gm-Gg: AZFdTZd93HMJKjbeUuOmApwE+GGf2kqY4MYi4V2gtH2n5J6Lft30wHesJB/F4dn1TU0
	eq6Ku7caZqDVdC0GVZkfBHUq7rEk8mYfVGLv5JhmjDN9eIv6xzGeZKO46rHsoBwoP/c9Z+l65g7
	WTlL2lEwVLK/EmiJGLRCvSVmTEektCW2ff77mPWyJ2ZvI2uDwL4uymqnSva8S6iaiWQeC4s/evU
	rYKSbVr/Ut0ukNHW2qbc/ohiINuQNAD1IId4CxfvZ6Z+3vvVoZrDt25RsmZxbagjni1y+pu/iZ4
	m3FU+ebAq2TNZQTm/Abo6oCoQVnHkpFxtaCaA927TipqY861p71hcqUbLNjLruCBDGvLjv746+u
	V1BtZRy3BiAzAvLAESMx/7kYyZ3DuO0Dhx3Hxe6969JVFdH9jtDN+eyH2vJlrJBIbr5S+EAdIvX
	U7r3TwLPOWEY0rP4u0Fhem45Qv6so48vsWb09e6QqcQIDRH5t4gR/xz9sYM8ZNhwLg5UK9Ke/Oo
	8NXt2e/jJP0il+qlX6fwMFp/e0I2Kwc07nJWxgnsZcLMfLd/aEULUB6ERif5s+P+ue+s2M4SoJC
	TZ4gM+o2EbBUGYyA6jGOTHMJ7yxZg4UwQamRgiwQM6vNwNnP1hjPQVraE+2tSioH720MmC1ec2F
	E4i4xWZ+TNenmz/JEpvxMqZ66f42qFVafTy55Ts62WeBYpip6MkA074vReFpcdDZ5aUCXrtQz8l
	9zRkt69jsZP6yWzf4KVuauH7wGm1WgvwJMufUVnvkJlcXEJw==
X-Received: by 2002:a05:6000:220b:b0:4e9:a85b:f00e with SMTP id ffacd0b85a97d-4eee2b3b47bmr119039f8f.21.1797640496298;
        Fri, 18 Dec 2026 16:34:56 -0800 (PST)
Received: from localhost.localdomain (2a02-1810-ac22-8200-58c9-5e0d-cb04-ac57.ip6.access.telenet.be. [2a02:1810:ac22:8200:58c9:5e0d:cb04:ac57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedaad6e5asm342814f8f.0.2026.12.18.16.34.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:34:55 -0800 (PST)
From: Kevin Vranken <kevinvranken@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	David Heidelberg <david@ixit.cz>,
	Christian Hewitt <christianshewitt@gmail.com>,
	Marc Zyngier <maz@kernel.org>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Dang Huynh <dang.huynh@mainlining.org>,
	Piotr Oniszczuk <piotr.oniszczuk@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/5] media: rockchip: rkvdec: add support for the VDPU346 variant
Date: Sat, 19 Dec 2026 01:34:35 +0100
Message-ID: <20261219003435.42273-1-kevinvranken@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1795279680.git.daniel@makrotopia.org>
References: <cover.1795279680.git.daniel@makrotopia.org>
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

Hi Daniel,

On Sat, 21 Nov 2026 16:55:40 +0000, Daniel Golle wrote:
> Fluster on a NanoPi R5C (RK3568B2), GStreamer 1.28.7 v4l2sl decoders:
>
>   JCT-VC-HEVC_V1   142/147
>   JVT-AVC_V1       129/135
>   JVT-FR-EXT        65/69

I get the same scores on an RK3566. The board is a Miniloong Pocket 1
handheld. The kernel is 7.1.2 with v6 applied, plus "media: rkvdec:
Handle interrupts without a current context" v2 [1], and the vdec runs
at the rates from patch 5. The decoders were GStreamer 1.28.10
v4l2codecs, through fluster's V4L2SL pipelines, with the Hantro G1
decoder unbound.

  JCT-VC-HEVC_V1   142/147
  JVT-AVC_V1       129/135
  JVT-FR-EXT        65/69

The failing vectors are the ones you list, in all three suites, and
all the Main10 vectors pass. FREH10-1 and FREH10-2 also ran past the
timeout here; with a longer one they pass, in about 150 s each. The
kernel logged no decoder or IOMMU errors during these runs.

For comparison, v3 on the same unit gave 80/135 on JVT-AVC_V1 (through
FFmpeg). Luma was bit-exact, and chroma was off by a few levels from the
first inter frames onward. With v6 that is gone, which fits your read
cache explanation.

Two things from runs through FFmpeg (Kwiboo's v4l2-request-n8.1,
b57fbbe5), in case they are useful:

- On JVT-AVC_V1 FFmpeg matches GStreamer, 129/135, and the Hantro G1
  gives the same through FFmpeg. In JVT-FR-EXT, freh12_b and
  FRExt4_Panasonic_B fail on VDPU346 through FFmpeg. They pass through
  GStreamer, and on the G1 through FFmpeg. Both are interlaced, so this
  looks like FFmpeg's interlaced path on this decoder rather than the
  driver.

- HEVC through FFmpeg decodes wrongly, as your cover letter says. I
  tried Detlev's WIP sps_st_rps patch, which leaves out LT RPS. The
  decode errors went through the error path, and with [1] applied the
  kernel logged this 33 times:

  WARNING: drivers/iommu/iommu.c:2257 at iommu_detach_device+0x88/0xa0, CPU#0: irq/32-fdf80100/13914
  Call trace:
   iommu_detach_device+0x88/0xa0 (P)
   vdpu381_irq_handler+0xec/0x100
   rkvdec_irq_handler+0x30/0x40
   irq_thread_fn+0x24/0xa0
   irq_thread+0x17c/0x2a0
   kthread+0x104/0x110
   ret_from_fork+0x10/0x20

  Each was followed by "rk_iommu fdf80800.iommu: FORCE_RESET command
  timed out". The decoder recovered every time. On v3, without [1], a
  decode error hung the unit: there was no oops, and the console showed
  "Frame processing timed out!" every 136 ms until it stopped.

Tested-by: Kevin Vranken <kevinvranken@gmail.com> # RK3566 (Miniloong Pocket 1)

Thanks for picking the series up.

[1] https://lore.kernel.org/r/20261026124808.642373-1-a.kazinsky@ideco.ru
