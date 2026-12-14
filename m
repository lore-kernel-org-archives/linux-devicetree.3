Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274882;
	b=3Go50KTcQ+0S9/Jkc0Fjhqg34T2KPPH2NJuspzr1yUlid6tS5pUGur9LlM7NIKSJ8k7W
	 UCI0/6Bu6aW5nOg6+nPEKasbYdWhvMxTvtr1887bIBps+9nZr9ysieloxKzcpUSKsa9bV
	 dpfNp4KhJTo209ssP9wQp/akV9qB7iAE522+DcV1Bo9QTvHxvAqz3V08reo8LPa82HtHq
	 CtlsDJROthnrushT4ffGZ0pV+nemezDsfEkFZ4AKspl1PtE5xIpeg4uZBVGyQBsWebCu2
	 f+PW4bra5Lb0OKUrSTj0Mh0ojVeJEkDYhL8IkowZNKHGK2TsrCA36KYYBLdwjUO0xoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Ms2lbWRungHnQa08b9wWmdwwYIKAV50TVe0+olnObF4=;
	b=447z7nVw6a3cFJwq7NHjTpiXkBlZPPCeM2T6i913vTmArn3YW6TesnoC9xU91vt96hlJ
	 /0uyvChcY2mCabgpfMWeDFo+LUWasrLGPVMFhWeDAlSpcxCS10BB+lLzEOR4UYvTkyIAV
	 3E1SF1TxPgOF1iHO67Kujx3VC6o2HfvLoXHVCEcxeTQ6D1MTyQFzQwaZJpIpk1K2SsAA9
	 jVPFxc98jI0Ss+mUUXTdT9J9Bk29+umgtlRlBcwvbubXrsZcGh3z6TOy3PjFSm1m4FSjZ
	 ybPeVYi0JwsEqSRrDx80cdnfkrc5R4Hc9mI2YecpFIro8ToqH2gzOwqdL6Ywbw+IXdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BOIsBxzf;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3247606A692
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 19:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3247606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BOIsBxzf
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-574f8578e48so4593391b6e.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797274880; x=1797879680; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ms2lbWRungHnQa08b9wWmdwwYIKAV50TVe0+olnObF4=;
        b=BOIsBxzfro+Ml94VimnxIquLlCiKhe5WtkfH6zTojSt68mBxHrkJbc1RQGe1qJWcLV
         AGYy3SsnQMXfTKDAoySRnKrbQfbS5ZJ1g/WZO1uChkOl+NMfV2Zr9eSdHHV9tBpyZMMk
         +dlqVaWFEP37mmTKdNST/ik4TSdHVICsoXOwObnk5JbChjQ+53NMm8ZEtIWrtWZ1Ujj9
         4XRiFS0bLWsFUKh+tTFpw1s4mAG/EllMtuy+PVQnG7ziOv75vLOGqFUZoBiGSkI+nsaG
         Uo9/R7pfRYlSCEq319712znI47Z2ApCRPeoVarvME5rU6Xfji2HcBPDAbjBvP1JBGEgz
         wYHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274880; x=1797879680;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ms2lbWRungHnQa08b9wWmdwwYIKAV50TVe0+olnObF4=;
        b=eQGN8K6VmblibKJxvTkDFBLogNHmxnaRAXG0IrE/KqWczZKcOj+uMh9LQiaCeMjM7c
         wUUeGHbb2dZGuRzfLL4o7JFsd5nCzwvRjH+TmnDi9xM0NemYP21WZtbWBnOvV0/+Ggr4
         h1WcpuFus5iqgrmFkCUR4P90NhwplTsEknjdGtPOrNeWuZwaJM2jMTtM/ejz5FWuSdnS
         BuvkUR/WOSXdyiYTWtl0Dy7Po34H4aYcpxGp2vGA0ZaPHPtMCPcS7Otz5m0qggxAYB3n
         QiIGRh9Gbto6Q3Xt/HqGU/3QVIxBFcSMC6URKOUHLEynVkJsb6UUxKCjy6tVROZhtHql
         tZxQ==
X-Forwarded-Encrypted: i=1; AL+hErGW9OPUEFuhi62YWz/8/5l2jJsZ1/NLLWuO9gFtb0PL8YhlcNDUSYxEcc/bEksSIM1i2dUJqBoLBCxd@vger.kernel.org
X-Gm-Message-State: APuU4Z/wLq/6TrJ8zLCfHieg/wFw9yYmOIbYKryMtq/Rjqub6RtT5kEd
	ggNoMsrNSr7M+DWvVuqyiW8PZrAJqv6Le/64xCjnreC8b1ZWwfiw0RIqHrh7Jir8EKavnx8lGik
	09oux1RAcJQ==
X-Received: from oijd7.prod.google.com ([2002:a05:6808:5c7:b0:580:1469:65da])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:5193:b0:56a:dc07:f216
 with SMTP id 5614622812f47-57fed857a3fmr7945361b6e.5.1797274880346; Mon, 14
 Dec 2026 11:01:20 -0800 (PST)
Date: Mon, 14 Dec 2026 11:01:11 -0800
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
Message-ID: <20261214190113.793840-2-irogers@google.com>
Subject: [PATCH 1/3] ARM: dts: broadcom: bcm2835: Add AXI PMU node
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

Add the Broadcom AXI bus performance monitor node for BCM2835, BCM2836,
and BCM2837 SoCs in bcm2835-common.dtsi. The two register ranges describe
the System AXI monitor (0x7e009800) and the VideoCore VPU AXI monitor
(0x7ee08000).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/arm/boot/dts/broadcom/bcm2835-common.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
index 39eea8ce1058..9976d57dfd81 100644
--- a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
@@ -49,6 +49,12 @@ dma: dma-controller@7e007000 {
 			brcm,dma-channel-mask = <0x7f35>;
 		};
 
+		axiperf: pmu@7e009800 {
+			compatible = "brcm,bcm2835-axiperf";
+			reg = <0x7e009800 0x100>,
+			      <0x7ee08000 0x100>;
+		};
+
 		intc: interrupt-controller@7e00b200 {
 			compatible = "brcm,bcm2835-armctrl-ic";
 			reg = <0x7e00b200 0x200>;
-- 
2.56.1.987.g2ec0ab4260-goog
