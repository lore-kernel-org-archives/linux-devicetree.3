Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408732;
	b=zBiqae76IgrlxTCRimRnYf7Rz9VWiKqItajnrk4GnRXDnhohHMveADbucpC0VQueqPBI
	 0teq7jXuMRpBuG3qIvRkOUp1qdf0w3zGKZeVDQVKoCjbO56PsWdxffOhY3a4BEEXZyCnx
	 439UdqPdIH1eh7/Fc7gtNEA1bzpSHKpOM3l+Gw9nbY+5Mq1pzJm4SKpySOR/fQhcFMm7g
	 FRc1SUcq+Sx+WMROvWQAkeN6nXlrTssiRXjOvoA8S4ID8SqQNIfGLSt7B89NkOl94yydy
	 wfNuXW9CAWL2kiLkgrLzm9d4uXyaEBkUzSPfTgRKb1vDh32zcU7yTC2wYCKGOwPv5fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nVVLRREHrtbwsUjzbxmcE8oQA/JuY3lqXwZKWSWz1qw=;
	b=z0H9Mu1Ftr6idXzCL9Vlhm0/3HdR7bNA9P7ONknv9ZQibbGdjR1CBtwum9YoiGJBy0zs
	 C+HqDqDMZAE5Bp2vA4tKNibNbpk60CTyrtRvB92G3IO8bowzF2C3uwJRBiylX+Pmk7Dl0
	 XGcGyt0hcwPOgyZ9JXv1rDuCYseH8LiLgR/U8TbW3X9zpZEFZ2xBcFVdO/OHZ/iuwksVT
	 Skss+Q9o6Fa5GBaOtKL3FJe56tsv9qIIXZaRMIf7VJ//xzzTKVKJ1Q2zXDp1jU9MQdoNO
	 5AVSUMlnGiWZITLbgN6wH40aXBu2Pkt7q3CJxIHe444erq/8bccLV5ZmKLeXfnIuavg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MeLgGrV4;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8891560A2607
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8891560A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MeLgGrV4
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so998967f8f.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408731; x=1798013531; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nVVLRREHrtbwsUjzbxmcE8oQA/JuY3lqXwZKWSWz1qw=;
        b=MeLgGrV44Ww2RhikvxxRUxBmOb9qlK16aCYBX2/nOjUkOCkev1qoLQDCmlb8duWbI/
         xffsfumgLv94INROFLM5S9ASIw31jMNfEs48l+WAmZG6mRIEBh7MLbo5bs4vmVSfzolD
         BqQciUsrRJ2zGsHJUVg84+6cjvKmlMJpC5QoA5WSafC6fa8uQzGnJjVjqvWyWAQ3q52l
         FPl0yflQRxQ7CwC2galF6HLeuq8OcR/zei7je38QLTnf52brjXs2b8RX2AobZ8Hzeh4S
         EU0EwkFIttKQrmzrDvKnemNOTLAtY+HEJpKDLxhiPOiRiymaygaWA1hemkpoI3Zf6sl2
         KqPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408731; x=1798013531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nVVLRREHrtbwsUjzbxmcE8oQA/JuY3lqXwZKWSWz1qw=;
        b=moHIbpwCIIIz3hvEmYOag1AL62XQuan/j6ANOAD26aUB+ouFJoENrL9PGL2BkS1kwm
         dkLTWcjvF5K6iv5RiMFFg9+img1W27ivhVURv38CTlXkUGRQd5l+q0WPAFiHel2/oxKs
         VswwNW5Ndi1tYp34Ix8XON1nxSSjSzwAMgigfGl1Q7rKrGjqo3Vhb7r9IeFf1u/aqbED
         rhUxL/driPOni40jNYMYzPPw11i8m5GDctNZU/z/nM6Sp1jesQg2gtq1dIrtoZD/CM6H
         78NEx//2yEjRo6HXyog4QffKfZCFoobITZ3uW/D6hPRewdUzigMydL4WJeSRRkFJPvXd
         jVBg==
X-Forwarded-Encrypted: i=1; AL+hErGlsBzGMhiTWnl64KgvMNKpSkZCU0FLpi4Pifl0WrQf/yQtYi2Dv3oLcP+rO7SjWT3rExg16Wf7nYMM@vger.kernel.org
X-Gm-Message-State: AB4q+uEXqiuZQ/vy/h9GmxV1N6e3jugYPsXvVc060hSizCtEBmpY1TzN
	HkQ/tawpw6D+F71Bggo3ue8Yu6sjPe3IFaFprZ8i/MP2FJIvV+7Ak4/K
X-Gm-Gg: AZFdTZfoiCFP4Vr+L+FGBN+toXQvD6xTsHP0BFj6pYBu8N+ik8yVRYnaWX3tFGpOPP2
	6SXLOXs9rKPzSyJg70NnYQvbUaIBEvPIFcWzwYYZ2InPCADT2Wm7HWBTa40maiUf5xRYxKz6KR/
	FjRidZt2yNPNTJKXulcrEu7vD6h8a4gZdv9i7MJGmBDqbb39JMR/N5VPArQqTGKAWwL307DFBMC
	niMO8yRe6gBt3iSL6HhV/Cgw4TbkhUtHMTdiM+AMDABdJkhwN6QkEOHYVoIzBDwtiRRsyfswJ92
	jQ+VPUnDflL3YVy8RsutsA8485Zb2vihQ5WxHl0HssOi7fVP/haq5QW0wSaxFv1ASwj3HY+ktnQ
	B06LSst4y9p+nmplMiq+mwAMv3CKIL/Rfs0PdPJfrz+0U4ry1mpYmRJEc1cUDZbxshxy+PUlkND
	W+gbTcBTgapWB1d03vQC9IA6HS+Wg7Dx+ft6Ee536oScMA/SffeuEkLrAE3AQunwlDAfs3AqE1A
	x5+g2Al5L7m3OF1jxN2M5m+h0kVqJGaR+l3w533+lQ2nPG3+r48g11o9BUlCFZLbfr3yHZwWCbF
	3gc4f3XScAZqQb8h9udS3ubxtuocfTK0/BLtmPQzPMrRCPxR5U8faiZetboQXg+x1GP2deP3Ecb
	Aa6eDaniw6nfsul9d71mW
X-Received: by 2002:a05:6000:2310:b0:4e4:b28e:f16e with SMTP id ffacd0b85a97d-4ea5cad0f2cmr3711210f8f.43.1797408730963;
        Wed, 16 Dec 2026 00:12:10 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm3783207f8f.54.2026.12.16.00.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:12:10 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: chaoyi.chen@rock-chips.com
Cc: Midgy BALON <midgy971@gmail.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	xxm@rock-chips.com,
	gahing@gahingwoo.com
Subject: Re: [PATCH 00/15] RK3568 NPU support for the rocket accelerator (RFC v5)
Date: Wed, 16 Dec 2026 09:12:10 +0100
Message-Id: <20261216081210.2333416-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

Hi Chaoyi,

Thanks for the review -- v6 (sent separately, [PATCH 00/13] ... (RFC v6))
addresses all of it:

- Cover: subject lines are rejoined (they were split by format-patch line
  wrapping), and the series is now ordered by subsystem (dt-bindings, dts,
  accel driver, iommu) so each maintainer can pick theirs; happy to split
  into separate series if you prefer.

- 03/15 (RK3568 SoC support): you're right that the noc_init callback was
  only adjusting the frequency.  v6 drops the probe-time rate change
  entirely -- the compute clock is left to the DT assigned-clocks
  (200 MHz) and later devfreq; the NPU runs jobs correctly at that rate
  with the power domain doing power-up and NoC de-idle.

- 04/15 (reset before detach): comment shortened, and your Reviewed-by is
  added as offered.

- 05/15 (keep domain attached across jobs): attached_domain is now
  cleared to NULL in the error path (right after iommu_detach_group), and
  the long comments are trimmed.  v6 also caches a refcounted
  struct rocket_vm * instead of the raw iommu_domain *, so closing the
  DRM fd can no longer free the domain while it is attached (that was the
  postclose WARN_ON in rk_iommu_domain_free).

- 14/15 (iommu): per Simon's hint, the DTE being 32-bit only constrains the
  page-table location, not the PA in the PTEs.  v6 therefore keeps the
  40-bit DMA mask and only adds GFP_DMA32 to the table allocations for
  "rockchip,rk3568-iommu" nodes.  (The NPU's AXI master is separately
  32-bit, so GEM buffers are still kept below 4 GiB by the rocket driver
  patch.)

Tested on ROCK 3B (RK3568, 8 GiB) with v6: conv2d-cal int8 maxdiff=1,
MobileNetV1 int8 top1 match, 99.2% exact, ~129 ms NPU vs ~156 ms CPU,
no faults, no WARN on fd close.

Best,
Midgy
