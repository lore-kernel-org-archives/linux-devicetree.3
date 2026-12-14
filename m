Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274886;
	b=nSaP8WSl6gzi5KylV/P4HPlKSLKrMRbOVpbwA1gpCdHg+bE3kRIvy9f1rLTFAt8eXN5B
	 87XaTT8bzHWCrKTIWn7q+YwuTmH7t0Kpem32Br/I5pavABFygLZQgD+sVG0+D6wwOF9CW
	 KJVg7h5VEqhfR8xAPlqP2jZufCjUyhocGddz7HjyJPzdAoieScCdHN0hwv7bOuE0RUnfs
	 cRXKdfxE0f281omRnsOuhm0lwAjP/6NDcBn6ebyWfua3i3RHTkT9Hhqk1gJIolZtIPM5z
	 X5tKCTbffomPD4ZKuz1JkKh1VG+mG2/7dllcW4ChXzLs9RUX6GbJ1Q0p0j1yz6pRqeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=evTMjAKSCl/ysda+avqoqJwweFo+FyvQ8hvLXfsaqm4=;
	b=U8aGMSIbPQsCCcrKDDoWvzlXK/nEFC3dhu3MwYiPkAl1trvIhe65sTik3jJGSKMytSfW
	 I+DcJ0XNQt7m/0GNA3LSPOI4wjgD0tHte3SjzPwOqn14JOG74MDgQBZ8FcVAQwAd1wIM1
	 QMVenm0LeYgQjt0nNMx6YkdmNfjfLIx1IncznnVFxDuC2mONlz8CV5B1zSgdiQgJuKcPI
	 sAqe+20ryEwbSgRncG9in4ceQuq0gMb6XafPXFMGb6V44hOInLUv0PmPYJUkBZfQrvEoQ
	 ypqiMPUJEN8ilpd9kcHgLPKM9rcd0B2aY4v+n+y8sugbIUMspF/58b+wwsylGFEpa6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="G/71T1/R";
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB480606A686
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 19:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB480606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G/71T1/R
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-382af5cfc58so7015026eec.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797274885; x=1797879685; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=evTMjAKSCl/ysda+avqoqJwweFo+FyvQ8hvLXfsaqm4=;
        b=G/71T1/RGs2h43lFnnNxQLtTOsDS7J2kkoAzAD07+NnHibPg/NU5VCDTLkNQZUJqtx
         3iOBAcd+zYInMmcEsssHv6F2CTPofHcgIVauuXBiiMMHmjtQpLOhNNCHsO7pBqLuI50P
         nsVPxmrpNYvsbdjZvlUJAobz0YAxEe0rj5oes2sIaLPZSUhsoEXxhRY0jOmkl0lX76Hv
         8i/qNiLsZAKmZQ7ai0PmX9echrYdQrzBw0wPATMzzxv+2VwB7+npurV1YrtpykEnJoG2
         Rb2NEEXXLjHkYtq/ORLdHgIrvNZsFmXoyUtE+w1Y6VxY0PMfWTYDKdagLU1q41wCRkwr
         P4bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274885; x=1797879685;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=evTMjAKSCl/ysda+avqoqJwweFo+FyvQ8hvLXfsaqm4=;
        b=UgeGDtDFUsjBpZhuT/SBJqq93PpPFVjAqtEZx9MHUHFvlcwyf5oALLLvD0gGxMSeqQ
         kIwm2K6m7mPbzM5eK2xOnyZqE4Zi/cR4Z3AmChRVraijHg+xikqVTaAGw1MBsURtUtXa
         hvHnQ6AC8TGl/pfouny/zmNBxMMDCA9/Rce8ww7kTPDu5+7XqsoQfDp1g2ePyvUszmD7
         6mpRUO8ei/8T7FfiVSGZCj9kBJ9WURKB37go7mp9uAFy4bPk78MyIZPeVuI+M8oubokX
         UHBweh5gjt5ojB2RCeOyBogrAAUyQFtOcZ1hsxHchPkDRTagfLsWT0H6t/4NlgsHA/pi
         RUPw==
X-Forwarded-Encrypted: i=1; AL+hErG35OkUbMujCaAVhU0JB/QcGhBAGpy7T7+5WGOQi16NiqhhNa0GB4xIki3d40rovJniSkqtv79ZeRHF@vger.kernel.org
X-Gm-Message-State: AB4q+uHZw4yF3XNVE733iVFUISdnAK/pniLdhJh2Yh9ruUW0/mnsdWXi
	cmcKtjz5lDeVVJ26wyq4EcnFIj+VcCTHTdEz5BEe3bRw3GSPnVlA4SbxSzd1Wentah3IUP/xvlD
	L5RqiT1hCcg==
X-Received: from dyvp21.prod.google.com ([2002:a05:693c:8855:b0:387:484b:dc7d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:818c:b0:389:ef33:6483
 with SMTP id 5a478bee46e88-389f63a851dmr9155962eec.26.1797274884446; Mon, 14
 Dec 2026 11:01:24 -0800 (PST)
Date: Mon, 14 Dec 2026 11:01:13 -0800
In-Reply-To: <20261214190113.793840-1-irogers@google.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214190113.793840-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214190113.793840-4-irogers@google.com>
Subject: [PATCH 3/3] arm64: dts: broadcom: bcm2712: Add AXI PMU node
From: Ian Rogers <irogers@google.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stefan Wahren <wahrenst@gmx.net>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Dom Cobley <popcornmix@gmail.com>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add the Broadcom AXI bus performance monitor node for BCM2712 SoCs
(Raspberry Pi 5 / CM5 / Pi 500, both C0 and D0 steppings). The two
register ranges describe the System AXI monitor (0x7c012800) and the
VideoCore VPU AXI monitor (0x7ee00000).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/arm64/boot/dts/broadcom/bcm2712.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
index edae2f3584a8..5d3d951aefc0 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
@@ -250,6 +250,12 @@ system_timer: timer@7c003000 {
 			clock-frequency = <1000000>;
 		};
 
+		axiperf: pmu@7c012800 {
+			compatible = "brcm,bcm2712-axiperf";
+			reg = <0x7c012800 0x100>,
+			      <0x7ee00000 0x100>;
+		};
+
 		mailbox: mailbox@7c013880 {
 			compatible = "brcm,bcm2835-mbox";
 			reg = <0x7c013880 0x40>;
-- 
2.56.1.987.g2ec0ab4260-goog
