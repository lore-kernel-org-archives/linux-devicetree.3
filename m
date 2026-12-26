Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290527;
	b=i9anKYnAWZ6i/I1zfBa5h6Hd5P0RcKOsdBJr8ZSioDXU/zNAwv/GYckxTobjA82W0sqW
	 VZ4h+HhrZAzTIFhXlvqWubcAIDlgAeI8SRVq13HEWVgnrACthBWkBIJXE2FIV9P8OqrKS
	 5AkLfKVMuD2Osq4YrVAOCYIbJA02Xei+APW8P+5PuukrB5Q76ej+3TPGKsdebjCbIZIKl
	 v7wuFsP2a/MiYxW5lmONN9CiVo+2BHoiCX2I4dWQbOIY43tt2Gbkrz99dxe574IUYTHju
	 Rx+S7viguQRvGsOdDCTmoChvc1IO8NP1pdu0Dwp2s4VaD04a6yMNLyTOLzx1wbkZbeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y/zaCzzc7zes4wMabpVtEiPKV8/vXr8bM1tdHCHoLv8=;
	b=mCbicHVqPlpkNqJ6AZC9lu5oBR/Ojq/nFyDS9R6+WZsoRCjsu6kdcqz5x1LxhrYTvP/B
	 TUu6JoKIHB5GPrlN1H/okLa5ddppHktcR15JMEy02tzyPFCO+P+YtVZCMJc10zsIFKWYN
	 OilhXxEVq2CzcrL3nR40ex7HNPsWt7g7gS+b11XhyKJb2pzrmyI9uVB6tD3ncpE6YN0+x
	 TzST7Y0Nd0o1rkGO1M7IAuPeUGKZ/XGK0euoEhwUb8jSRzFhyFskxVIloPk6umuA9XG4k
	 wPgUhR81L4F7DbUIUCBHYZ3kmMUPMAHWSLIHygfJ1QEB4YL920FNp1LhVA5Z2CAqe3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PGF4TxeP;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EDE606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 13:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54EDE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PGF4TxeP
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c3441515fso512842485a.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 05:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798290525; x=1798895325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y/zaCzzc7zes4wMabpVtEiPKV8/vXr8bM1tdHCHoLv8=;
        b=PGF4TxePfLugx4M/xi6n9+ITNRo283fHqJE0o+j1TvqylD1hLR8e1eXaq9dFhJrqOl
         YlloTAdKBNP/Xnkjox8gI5o2Y6PKi5+yrfZCSjf9Q8z9RZ2rqu3B4NsUglSZqr13Qhcf
         nr26mv9UTMFo0S22cPAPL+D+TM6p3M46B4mA4ppxFD06O5wXdn4s6TavUS/+OF2rDCk3
         j1TBzerD3RE7qjeV1pO2sN5sby4GhSj6erm67To7cjNgfSjCjj1gDTPyV+LYsGkFYRl6
         NEAvXjZ0t3gbISoUoBurIHvLwJKywc1hohlf3i0Vn8f8F3jVi5dkNKSQgKl7eF5w+Xmr
         9yZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290525; x=1798895325;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y/zaCzzc7zes4wMabpVtEiPKV8/vXr8bM1tdHCHoLv8=;
        b=KgEowu6/wLKtx1yhuBDxXA0rKXwAGGHmHHl1TehNeF18zGC/NQOI6b60XRglaeWu9+
         ZxU+i5e2bw/Di3i5dMAh14s5VTHjJeXI6g3T2x4NLK3tMAs09LMZgYK932EjtfL8qWZN
         fbIFckbC7nx7u+NwMl7wvUPTM28ScfpKsVQklU9k7vg4iLhT4Gv1cA5MRRG9kGmnPmqm
         mG4/M4CYTHeGU5ZuuJqX5yDftNzcQtblNnBLpjtPMWnYEDYRySPmWGDAClAJKuBd8u6Y
         afogMW5Js+j0867VtetRx81wtJw3ZmJHckIQAw4oOhK54zJ3G193R1N6DyW3gq8yf7ct
         UK+A==
X-Forwarded-Encrypted: i=1; AL+hErHYWOAvo9SinNLm4m28lox4cxEia6/dm6YT2e318BE7PVzBfuMim/PVP3iWIOecChq90LErgx1zTQTK@vger.kernel.org
X-Gm-Message-State: AB4q+uFsitalR66Qd6EUx1P/ZvWUQ9wMMzkYghF8HUo6TrsXnljc/Lsb
	vxZoAuXdpt7FSaEvxBhOnKILmJ7ESmttaWAcFmVzjTjYhtXs9WQPqQ0l+TQtMIdKJYw=
X-Gm-Gg: AZFdTZctWYBpTvsI7uZIkCsWl5bDSGs4TQejAfER8yETiNnto/64U2vgWE1dDhTzq8x
	exEuE/DC+QSmWmZhNzpsYonbT6XzjKIjW+05I6IQxoUbJyLEDtCuCYoijNiItj+YZFrUzfwbObN
	MVZIQCBWSmCeHNgavvI/7qhf3VCATQz2oF8NBKa60PBKdoeJyXnn6gMWmIP2hfAF0BWhpYr+ZQW
	LgzrTHup6GMuaniGyrh4E4T1hSs+TwtA7mJdZfb1VVlgFnWjFEow7secrkNvaaB67HDClH2Uqk7
	F36+qClxBYA24o56Ga1tF5To+LZ83IJJ9s/uj4TmnkGKoC8jGYf3tQVydOo1N6R5eyK5vPmQlZZ
	2DCXpZ0sYj1PtvyHhLjXCaLohsn4yMTUPCeiwki/1/6bcZU/CYOzQMGhyiC0Ol9SBn7aSY7eL43
	+zB+tU/TMx6dYJ/3pHSoBEDAVWNQWu0VZfsSik0lpPX9k0rZDOCCnGDEpg/ARklBpKju+wZ6c5I
	NMsC5eE38zT25PkzWoFrvqDt6XGd1KQBu0B3wVrcAsWOIz/OjitvPgnOTR12MJk9/eQEQ35mPxu
	tPrhDUtni5G9MxHzPX24uD1oiRQ=
X-Received: by 2002:a05:620a:2a05:b0:949:f8bf:b6e9 with SMTP id af79cd13be357-955a225818emr2648280785a.25.1798290525390;
        Sat, 26 Dec 2026 05:08:45 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525408749csm1637072285a.29.2026.12.26.05.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:08:45 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: hamoa: wire aoss_qmp on rpmh-stats
Date: Sat, 26 Dec 2026 08:08:43 -0500
Message-ID: <20261226130843.25875-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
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

qcom_stats uses the AOSS QMP mailbox (qcom,qmp) to sync DDR frequency
residency counters into MSG RAM before exposing ddr_stats in debugfs.
Without qcom,qmp on sram@c3f0000, /sys/kernel/debug/qcom_stats/ddr_stats
reports zero durations for all frequencies and DDR low-power states.

Wire qcom,qmp = <&aoss_qmp> on the qcom,rpmh-stats node in hamoa.dtsi.

Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
Verified on Dell XPS 13 9345 (X1E-80-100): /sys/kernel/debug/qcom_stats/ddr_stats
now reports live DDR LPM and frequency residency ticks (200-4224 MHz).

base-commit: fe13a9e3e62e (qcom/for-next)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -6282,6 +6282,7 @@
 		sram@c3f0000 {
 			compatible = "qcom,rpmh-stats";
 			reg = <0 0x0c3f0000 0 0x400>;
+			qcom,qmp = <&aoss_qmp>;
 		};
 
 		spmi: arbiter@c400000 {
-- 
2.56.1
