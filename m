Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252020;
	b=vWOqzkDhu+R6sY9h4gd9FPfjhnEUJGfn/D0LzRU8YJWHpsLr5mA0cpF0JcIDKsp7o3LO
	 Z0t9BOV+UZvZM0m6Mrbtf0cFJ74xYlP76rlYoSOvVtLl1uxW2X3gNlfjkjnEt5lcbS5RH
	 XUbRC0mb+DzgqGYS05TSijMe/qGt8z/A6s5A60IML8+pL+2L9FzqRJ3S9B658wn2S4g7g
	 D/7rmp019ljy6YGVlgKCXOq3YsGsQo29cB6EoTyRZkF0PXn+B+XckAx5ZyXRO5Ze2nWus
	 G5PHL+p0fZV7UGb79PyHzBsgXUOYugcAlP9ME2LsFJuv+xCy8egmONNdKPnuB9vVc9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KAIcgJzIaafuvKFnyiacFY0CuyMIr77NuVinkaGHd9w=;
	b=mxp+mv5ExKhuctZL1v++zD2irrfSezI25LMl8L9j3AGAUC/IvjG3zYqLjVqOk3D7wfkZ
	 a08o4wSLVq7ggZJM2roHy9sARjmPgF1hvCV9tJI5Zi2EiNPNyuBDdn/ysb8pbXFIIbC18
	 fS1bJV7gj9OwwWtAJOydhgdz2/YSgAf1zb7ApNj296vBzgd9Gey2YLfFlhWch7tOElf96
	 pkIyPfqBxHcvEX1yychd+IfhAzyCkg1bDU/6MbXzq23jsY0AUkuS9TIH85iiDoMNqufX2
	 0FX5uzoiCN7WhNGXnlYb4NrBvQ0b2yCNKLn+lKD/lPACk9nvK59ECl7NMoKk66uhQ6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSq8jCuo;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A82606A32D
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 22:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A82606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSq8jCuo
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b5aabaaf5cso509517a91.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 14:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252019; x=1796856819; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KAIcgJzIaafuvKFnyiacFY0CuyMIr77NuVinkaGHd9w=;
        b=OSq8jCuoYlylAfVlK6qPi6mg/tDaxGyutGokwGBkvLT4oVZ87hLcL51oIIxdUbPWIU
         a6mjOYAiVR9cPPZUb+JOs8Hc/Hl3+bmNaayWjKxsi6bDjHXm2PQDgcxV79qARCMaYcuy
         KzmMGNLBwLnoM7nS22SUxbyzLHMLqEd5CKTpib6MYVIpVS2mAkg1tWnV8WF3rfwwFoZR
         6Syki7vGXcVSA1wQDMDGpv0d5KMP6dZdYWsDjqqegf2apD1Qw+6yC7kNYHgBbr8c6HWZ
         mJpcljIHEYnoEqz1B/xiniKCggdjXescljBuJxRpYISZV95tTnvZsK5ZONXYxlOZ+SC9
         cjBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252019; x=1796856819;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KAIcgJzIaafuvKFnyiacFY0CuyMIr77NuVinkaGHd9w=;
        b=nhDnhYCBkko1X/OGmk0Jsid4oPrnjNilqDXE5nihvqQe2INPLDRlGjiBJqN9HHO2iL
         08itQ9Mqb5a/80l9Ug7E7nvK1ZaonZD/35gp1ma2INf4y2vt8z+IE4hAe4f51NXRYmbM
         wbpwLj0fLemsDSRXeW1j006Tb6U+H07Zm4txTH9KdVu7rYvpZOGTV7nTWipvma6luJzo
         N6+YjG0s9ZUA/E4DySYTtCSdIcwPk2g5pMbaucszPs67su++GrzgqqNLGqqodRBC1bsB
         xQ4FdTrNAufyTy/zyFdAW/wCRRpTBo9+1NLtlw4d4b+oeJSj+zoTBNIkvGVag6sj3nWs
         Ivrg==
X-Forwarded-Encrypted: i=1; AL+hErFe5wqraLeuSERk7nrES5a1pR/bmsJv9vxcaprhf4W1QTH42zSzQYHFQxmwx73+JR/TzMVHDptQYe3X@vger.kernel.org
X-Gm-Message-State: APuU4Z82o9LeosMCarak7VbReN3faDBRJzKHzFkebkq8Df5PnQxZxH4c
	o/mWuoY6G0JM2NGKbJo1VjUV2C2R6b8FpAESyy92yF/ipWqUxRvtz2Oi
X-Gm-Gg: AZFdTZdzZXSzOiHFqc8s5T1tKvwLKQ4tyMcsasoAV3H2V9zi+r3FjtADDw2zQANCDct
	WT+u/Bm+Y2d5yQbdkaZbnt/2/V/ddCyMQrJDmnu0k6LkClD8wA2DtrYL8ureC3atEUx6JHAlv8Y
	hZET00Hhemvli1D0ouXqnnYoCAIgJcmy77YZPLzXMKEDypQPjKLIQ2jexFhnyBpZ1tdBoPsoTx6
	J9/k+laUYFQIVVmHJM78e16in3mLnQuPSkoXeJpAWGbBEKecgRlFRuO/1z47jwXQygHiinDW4qv
	PPEOoRh7xdSd9CcGZFb9wqttSug+Vnoq3eKjoW2oNcgTeed9VdkX94qTJDA8E1NUPIKUirjkqXl
	rTlf4VNjT4/Xc68lG50V8Ziigt1WtaaSF5hVGM1DntV9kbr8a4mzIXoJeQY7CZ0y00XKlF3csHL
	UNiSra5tX0KTA4MatOKRn85lYEAu5t7jSPUBZ9QBLIyhcDRcU6lM53SlMsCPM09VegCpJMN8utf
	Om2y6PymjmMuaGmJxrUTz6nWSndge3JOlT0IGkxUxWsvVkicKVJ9777immJnJz6pN0p30LaaXqI
	GVsPx23K3CNYNtbBoK9qgusEhrIpAvrF4KU=
X-Received: by 2002:a17:90a:c106:b0:3b5:728d:2d22 with SMTP id 98e67ed59e1d1-3b5728d2f1amr12451554a91.31.1796252019076;
        Wed, 02 Dec 2026 14:53:39 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7996864sm1163158a91.14.2026.12.02.14.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:53:38 -0800 (PST)
Date: Thu, 03 Dec 2026 06:53:35 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 08/16] drm/spacemit: add Saturn DPU hardware backend
Message-ID: <71cab97c-36c9-436d-9de3-7d4c39b611e5@gmail.com>
In-Reply-To: <sashiko-outbox-239607@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-8-ce6cf7988202@gmail.com>
 <sashiko-outbox-239607@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 29 Nov 2026 12:49:11 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	irq_bit = saturn_hee_get_irq_bit(INT_CFG_RDY);
> > +	if (irq_raw & irq_bit) {
> > +		saturn_hee_clr_int_sts(a_crtc, irq_bit);
> > +		timer_delete(&a_crtc->cfg_rdy_timer);
> > +		a_crtc->ur_reported = false;
> > +		saturn_hee_enable_irq(a_crtc, INT_CFG_RDY, false);
> > +		handled |= irq_bit;
> > +
> > +		/* The lists are taken: the next vblank completes the commit. */

Will fix this comment in v5. CFG_RDY and VSYNC normally come in the
same interrupt, so the event is sent in this pass, not at the next
vblank.

[...]
> [Severity: High]
> Can spacemit_dpu_online_isr() complete a_crtc->event one frame early and
> dispatch masked interrupts?

Not a bug: the status register shows only unmasked sources, and the
frame that starts at that vsync already shows the new buffer (both
checked on the board).

[...]
> [Severity: Medium]
> Can an in-flight spacemit_cfg_rdy_timer_handler() or a late INT_CFG_RDY
> from a timed-out commit race with spacemit_dpu_run()?

Will fix in v5.

[...]
> [Severity: Medium]
> Does saturn_hee_cfg_ready() immediately fire on a stale underrun bit and
> race on a_crtc->ur_mask_armed?

Will fix in v5.

Cody
