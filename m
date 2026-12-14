Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245045;
	b=fS5dQCPnZWX4IzI8uZnSc9+4iRTu1Sam2JaQuDrCc8Eko7pSpNRDe1S471PqB1u0rdBh
	 kPwEk3DXv1qCLUso9Cg/c79mLKv2EsI79Uc+Z3MSAVdU9UGWef/uQw/ClF3m9Yshe0dpc
	 ZMp9Iqcmu44102M2VFYik3uGwmaUx8btMmbHFNxYlwN+VwgDrgQf1IFluO2t+WMk0Cyuu
	 ueTC9PsPXbJO7DnpkCagxQbxM/5T1N/Yz7aZs1Rq2nfLxgDkESM90RGSaQqE2v1w8HYP2
	 d51WAjMVN5bO/ySH3OFkmw+9p/wqQR82uexGadcawjaoMEPpc1XaB6Vimbmy8axB0lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oXZ0RgncPttyryz4c4IvGD1JRxJxJw74ldo4/Uf5M4M=;
	b=ANVexkqiAy/xZgLtvTSC8kvDIl0iozEtJA+IaHy8m9tKKRqqp5Beyrvr5ZZvJWLTyZYd
	 AFkp1zGmJiLJVnWKga4dCCBBOR/5/UWDeXvINbvThJ5plpvh6Fu5opbjyOWml8I7g5XXC
	 DzmoncDAg7rBSz/Fn8IWJjDlzXQii6QrErKodyEOyffdVF825u7GjoCokybfjopWGOZYN
	 oiKpLAMpkngDaiJqMnQOQt+SbgB7Pf017QtMuCIgGe3Z6JbHPkIQ1XKuAi2tl/9UQeo6C
	 ymekK0wTpOfEKScDoNTfMbtFT/iyP67A7YRGTI/2ZbcVqmjJ0T13iR0pxtam/tQD1wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6rbPPQP;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFDE606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AFDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6rbPPQP
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5be4fea434bso2707395e87.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797245043; x=1797849843; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oXZ0RgncPttyryz4c4IvGD1JRxJxJw74ldo4/Uf5M4M=;
        b=q6rbPPQPGa+Q0+9FOCVdTmpAJceMRZUMbKQTx+weroRRqaG4EHLM6HxB9tKPqFYCaF
         rvU69ItwpEmOLpXTNqccJH9+oThD7HOYUMfnYBdifBlO/lBbnqgLm0hl7kS9FA7RE/7a
         DuEqfO9+QbEMWJ6BAaivGM1bujCOD09FwMlqVWK1WDAX3ADjLYdG903GSMTW5+KqBK4I
         pwJgE6dMVwLrgW5hit6B9aTkfjdO+j2vqfxGjjBFOyv9/OlztICqM8p1Y0jT0mvXU90z
         9lUN4zbSzNlo1tsXbm76f6TwiF7tuBO8x7nnxGOQRUaBmR0hZwrjT30unKcJ+EcLJdne
         XSuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245043; x=1797849843;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXZ0RgncPttyryz4c4IvGD1JRxJxJw74ldo4/Uf5M4M=;
        b=S82B29AjGJmuw483TwLmWIqqTQdo35zh84x8TiGtQGeBNL2Eodz0UPMOfHBOZCBS0+
         G0tS1VijJrkVTs9FLjq8hzNdxZbNsqyrd4FphocmxPFaIxL3H8vS6QEH2md2vb6wl0NW
         Ga+D9OvjaUL0g63RXBSAyn8siHzkwWYyCgCJxg0H8jEenD90jRtNgqnAYbFSZ9d48D1e
         6/FWKr+zCyaZY6qM8RJe5hBI2LLBisrLJQKVw2p2EKXYrDJrk/nzPpY0eVmsgOchK+py
         vJaej2jah3KcpRpL8Xzwmt04U4Bu/pybh2LVWqZmYiRBpE13vwD0Cdki8JsqStkVe4/p
         Uzqg==
X-Forwarded-Encrypted: i=1; AL+hErGOcLw0h4dnSNVIwrU228EnWHqU2wC0LT8ddezhrfgr1xDNwvOEvfpyN0K911d11YLg5cp52a6YRfcD@vger.kernel.org
X-Gm-Message-State: AB4q+uEkCO6Tw+Th1GuNPpeGeuxEg6sU2lh0X8cJ0Vv1gyH3MaLTF2Yl
	rA8NFlg2dehL5iJs8dB3snfsDe24ATYGUYTb005oBxDyTcPyTnV9Yydk
X-Gm-Gg: AZFdTZfrR5aX/4ct1vvD6G7YyDcchrYWEHEhQxy09XzhyTYNVoMavjyKzM81oQlNlJx
	7T2EunhyrKtigooTxPA1zrEh2cOlzWE68bcbMGtMwqVKzIljOMU0Ph7mcDKLiXvk3s6uTm5yJwZ
	ozaHhzFPe8V7XMJOUjNapsulhIPohnKbBNi4i8Dyv486vl6sDcruIwn/mJuUVNk+cEdlHJrUU2W
	sMMrjozYh3yPwfbS6Wdmgdntbri03BokSoRVgm3Hlf89u75CbaMKv3knWmVZShmUpe8HVDu4dsN
	KTepAxyNiLB5QyiBj07g8s9+R4O5FRsQ+bDz15cZhydVlxnRWqB87f/AE+opCHlPYNAQWtAP0kk
	xTSObgRAGePv6YGV9e4WmbTf7+aEMQs938gIhgGmgfah1KfDV4Nnc+A/Rx0HcE/rb07+yyPGVVr
	Bvob+HKl/IWa/Ao2LLTb0iydvrNNfdJUnK7GYg6IC3VMSJbdZKCaeRnpWM99ktcEuu+n736USbu
	rg5CYMl0STTlp4U9BkP1oREpzRqVIZKhQfL3E5rTAHOJ8ZefezMucjdbt2+C3n0XqvqBf4qOG9t
	oQHO6X7z1hKDw/kH29sZq3yn2gaC0QbTG2uDZqfVvBE=
X-Received: by 2002:a05:6512:a8e:b0:5c1:5988:d223 with SMTP id 2adb3069b0e04-5c512797f47mr1414646e87.14.1797245042637;
        Mon, 14 Dec 2026 02:44:02 -0800 (PST)
Received: from CIDTD-L-P-1505.lan ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bf5a5672sm11337901fa.23.2026.12.14.02.43.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:44:00 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
To: Peter Robinson <pbrobinson@gmail.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/7] arm64: dts: broadcom: reorganise the bcm2712 dts
Date: Mon, 14 Dec 2026 12:43:58 +0200
Message-ID: <20261214104358.138226-1-artemmartus2012@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214102017.132957-1-artemmartus2012@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com> <20261214102017.132957-1-artemmartus2012@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit

Hi Peter,

On Mon, 14 Dec 2026 12:20:17 +0200, I wrote:
> - The stock firmware (bootloader 2025/11/27) didn't start the kernel
>   with my CM5 dtb until I set os_check=0 in config.txt. I haven't
>   checked whether the 5B and 500 dtbs are affected too.

It looks like the check wants "brcm,bcm2712" in the root compatible.
With os_check enabled, my CM5 dtb boots once "brcm,bcm2712" is added
after "brcm,bcm2712-d0", and nothing else in the dtb changed. Without
it the board doesn't come up and needs a power cycle. The vendor DT on
this CM5 (D0) has "brcm,bcm2712" as its only SoC compatible.

The D0 5B and 500 dtbs in this series also end in "brcm,bcm2712-d0"
alone, so I expect the stock firmware to refuse them in the same way,
but I don't have those boards to check.

The binding doesn't allow "brcm,bcm2712" after "brcm,bcm2712-d0" at
the moment. In next-20261211 the only kernel code that matches
"brcm,bcm2712" but not "brcm,bcm2712-d0" is the broken EL2 virtual
timer workaround in arm_arch_timer.c. My CM5 doesn't reach it with or
without the extra string, because bcm2712.dtsi doesn't describe the
EL2 virtual timer interrupt.

Dave, Phil: is the firmware meant to require "brcm,bcm2712" on D0
boards? If so, should the mainline D0 dts files list it as a fallback,
or is os_check=0 the intended setting for them?

Best regards,
Artem
