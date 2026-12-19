Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666673;
	b=184+GSgvRt5LVAs4c7I99mJ4ChdS5PT1ajOEDSjiRZnWBlMaD7pkmyHK80iZOXi6Wtr4
	 Nj4FKEQ8q9yaCsfnxhHCAw/u2UlXTpWmdeQlkp+4GRn0tT2M/dzLE64qFUUqNbJz+i7JB
	 yCX5Lbgb9ziglXa4SW0J+Cssu1qpodRR1OIf5UMt5EkpbR2P7SHj+HCk7vYq+oXfEA5Ik
	 zSv4yovgs4FxksGmpzrMhrenaAmZj3Tu7Psn76QYjGivYpsQFk4uSKN3HqOG4SGZv36VF
	 OkyYDQNQULk6GngkOCX/EQRNVJuYUQX++bj4CzE1hN7s53FvkeMaGdDA8ucO2LkeYqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=az3dzf/orN2SZI0UzlXlxHa4b65yy89JT66QaGWSkLE=;
	b=BOCnYQi8/y27Ywi3UkBvcoVpxezCujKfaMrFcibVfAynM8Rd5pAHyassPNqhdpSZ0vtY
	 OaHW4a/0e9hqv4BqlGHpO4PnM2x4ZDVG36mMJuJO+fRENpCdSvdsv9qVEWhaABqojdIGl
	 q2R7V4i9NoThih0T7zElZnVItVhONbXV/SuxQhiXYuC/K/qa1+lbPYiM92+CzRWiFSqTg
	 mfWzT3CwUk9/0ReWni/4FhnLzU2GFkCdeOYngUri6b19em6LHK3tUPcc0KZs07e4MJq6x
	 uKqsrRcyM61x9jSbczt0FdDyKunJUKCxgd93sRSrYs3LEZShnJzDEunxrpDcWBK6S+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="aUBO/jHi";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A89606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 07:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A89606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=aUBO/jHi
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so903525f8f.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797666671; x=1798271471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=az3dzf/orN2SZI0UzlXlxHa4b65yy89JT66QaGWSkLE=;
        b=aUBO/jHiR/xGA9sGjBBYT9HhNw+6ssM3TLVey09HaTm7tl0GEtG1Bs+HTdvx0LJmOn
         iPRwbOc3cyz3K65+i4l6JKJhPnsqKVXkARz5pf19WcmpiNsDzonIPVbGZzPtmbnZ0kSB
         cWEyArPPFAfvSW1vmB+0NcX0MiXNM/U7d+i0I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797666671; x=1798271471;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=az3dzf/orN2SZI0UzlXlxHa4b65yy89JT66QaGWSkLE=;
        b=gt8JPryMjHHY+MMIYw3TsD4BxKADFR+SwavzfouEeoWXAFhYFAI9r058YDEn0Br/h9
         W+DXfJ3eNEOOJmKCLzArPkFaXipn7Zk5+r1UaKpk02Qao+X/NBWAMqxZIc3nt7pzJwxP
         t8ThlKmFKMMucr9+Syq8gDcqWwmiH/Tw0YDagOL2vyvh0+A9zwBEBm7pULoASlO2dlkk
         fAE31X5Zfm/kORWzsvcUGIAZUSGjChxFI3fSGfnwzQA6syE1IlptFrh6WMhMENPmaroc
         +HPxW62hJcwppTfxmUtpgG0ygBm2+dN15oruQAMrhSdMZfMNW7/a9oI/RWr1AiFafin0
         pAGA==
X-Forwarded-Encrypted: i=1; AL+hErGR+8wYuwg/v183j4eG1lLXNQRjnqayNOg5Y5PItr4rbSjfKmTIiV+L2k1k97fYEw9+J/yOF54Uj9vB@vger.kernel.org
X-Gm-Message-State: AB4q+uF+xUX0nk3dQzHpoAaw0JS+IaPMj5S2ye+88D9olk0c3OwHTyW0
	QsH3B+v9rc0P7uOI2BZIXGK3585HW6Ph645VqUZV9f3dVaLNd29xX5JKdE2tPdnunEw=
X-Gm-Gg: AZFdTZf5LNjOJJYsTJrhyBjJZ1g9CU3mYnmUhM16m5vYIJ0zsLiMTuqv6fQoPJOKtF9
	jETpofuTXBT70fkKHDSWhDpHxNaI4+fVvu4IHK9BSOdLH5Ts8sO9iKAqMmzrl0IJWO1CLr6jy3t
	2xBEKw6KmkqBVxRp8cX91MvAM/h+hXiG3olgtafgyEm7kk618Np2JqbPH7H1wrkoH9NbJUs33g2
	dpAwjcg7dRXCunY2CJBsAwsaYRozcePCTEsGsJhill3NFXO4K9Xz8NIwUuXkxiqpNEZzJNRzrAp
	HQ66nvHO3SCOwbUxKfc3JffUDYvd+3V37bpLo5XMlNAMf4VrJ61OnENA2kTOkPKjZnU5bLrdx1V
	8UlW1surfWW8OjU/PV27FdkqBkh2GiChKI7OxQ9XJ3L+atLOobv06L5sTxjswnAt9LD9fIPXY1u
	pm964V+BD0L2QASVDzXa3a6APR4+GuZTDOTWfou0I2YYv/Pl0Ic+nQehlxgDwYCUsfGKWTWQeqs
	BJk6SIj0AwGB/tGTgQD8LtTZplXa3t/pXG9iR9WTHiBpxC33axa69aOBw0T1MRMaD+LXbDea2C2
	7MQbzsIK+jW30OZSR3IyDCeyNUI5PedIuT7gZNooVPgfHfuJDt+Du2iRnZ3xWCI0mdV8Q8N99yu
	MuxOi9vX7j0k7dZGPRm4cxXZN6q3yh8gcBpDnTDlANzeOgqE791GPnIaV3327e0Dh56GTX9+BIF
	V/4roMorxfxzOTVMw9psjlJuGE6MVH4yZK7NKgft5DwgM/kz+2rYBaEIF4+/uYUak+YvWY58Q=
X-Received: by 2002:a5d:6584:0:b0:4ba:18fa:1187 with SMTP id ffacd0b85a97d-4eee37bf69cmr1088134f8f.46.1797666671161;
        Fri, 18 Dec 2026 23:51:11 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0346sm2245301f8f.42.2026.12.18.23.50.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:51:10 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: coresight@lists.linaro.org,
	regressions@lists.linux.dev,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	James Clark <james.clark@linaro.org>,
	linux-pm@vger.kernel.org,
	Mike Leach <mike.leach@arm.com>,
	Leo Yan <leo.yan@arm.com>,
	Christian Loehle <christian.loehle@arm.com>,
	linux-amarula@amarulasolutions.com,
	Peng Fan <peng.fan@nxp.com>,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
Date: Sat, 19 Dec 2026 08:50:48 +0100
Message-ID: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

With CPU0 powered down, a read of the peripheral ID registers of the
ETMs blocks until CPU0 is powered up again.

Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
earlier in the boot sequence") CPU0 may already be in cpu-pd-wait when
the AMBA bus reads them. The boot then stalls or hangs until the
watchdog resets the board.

Provide the peripheral ID in the device tree, as it was before commit
ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
nodes"), so that the registers are no longer read at boot.

The ETM driver, when enabled, still binds to the nodes.

Fixes: ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm nodes")
Closes: https://lore.kernel.org/all/20261030171910.2822677-1-dario.binacchi@amarulasolutions.com/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
The boot stalls since v7.4-rc1, so this is meant for v7.4.

Tested on an i.MX8MP Dual (Engicam i.Core MX8M Plus) with v7.4-rc7
and the ETM driver built in. 29 stalls in 50 boots without the patch,
0 in 200 with it.

This patch covers the boot only. A read of any other debug register
of the Cortex-A53 cores from CPU1 with CPU0 in cpu-pd-wait still
blocks. The probe of the ETM driver does such reads for etm1. It did
not stall in the boots above, where it runs right after the probe of
etm0.

Frank, Peng, is this dependence on the power of CPU0 expected? I found
nothing in the errata (IMX8MP_1P33A rev. 2.1).

Changes in v2:
- Add the Fixes tag.
- Drop the statement that the probe of the ETM driver does not stall
  and report the tests done on it.

 arch/arm64/boot/dts/freescale/imx8mp.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp.dtsi b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
index bec64cbb3634..96d49defdd9b 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
@@ -415,6 +415,7 @@ soc: soc@0 {
 		etm0: etm@28440000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28440000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_0>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -431,6 +432,7 @@ etm0_out_port: endpoint {
 		etm1: etm@28540000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28540000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_1>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -447,6 +449,7 @@ etm1_out_port: endpoint {
 		etm2: etm@28640000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28640000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_2>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -463,6 +466,7 @@ etm2_out_port: endpoint {
 		etm3: etm@28740000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28740000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_3>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
branch: imx8mp-etm-periphid

-- 
2.43.0

