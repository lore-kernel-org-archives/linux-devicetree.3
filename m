Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046872;
	b=ivT4z51L1Qzp8wwBrC0yyMrU6jXZ/gExepWs4suWqPj7LoUAsSOj26hvywbBr9NXO40i
	 2yZfJgvs4SLe+YCX4GwCDhVfDAa657qMRfF+6ZqAcTec80bXB12iEYlN91N4EuAW0hDyo
	 Xc7dxK3VK1MBlGK2ppeXVHW9EMuRo2C/bEBO1NtwR3zqvI4Behr38M7OblATMfbJVE7JU
	 EQGRHGd9wEUSQJwqlyHGUI7tb4TjnwtkEzC16SihId3yJe304HvTwqaudtXdsI45WDPZN
	 AcQxxIaFnxdZMWBDFmGktaC3kgvINJUBt83F1Uvxf4zUhi94l5JuWNW1wdNZO6hCeOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046872;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gVt03dSpfIvuhr3MmKZRjFJJFhyimniRoyjRUESvTdM=;
	b=LusCrcykagMzTgCDYzzjP6VHx4JYczDoV/itBNsCQ+oPQrv1Avi4//2aARh19gcKzVx7
	 QlfT6EJL1p+a0Iwf9dUdpvOhWQnLb261kfQg96byTALXGqQYfhqsLE1dPti3ksazfTCIS
	 ZZ/EW84U6YY8VtJdt9SzTz5AZwA/gzUZhNjas7pXn5lZ7c8jIIY2HCKD2OZ601qd2EFhb
	 2Oq2FWiyv5mAkiVMw5Tiwd16qwXIroLsVSonDNeB3OFyvZBnTDYtKfxJrdmMIKcEkmgnD
	 taMR5E/6TUfsYEwloECOW59u/egQ1IP4+LxDnIoX66ta/fWfofRE78R3yRVQnpPtWiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=Xiw0ixEp;
	arc=none smtp.remote-ip=203.205.221.239
Received: from out203-205-221-239.mail.qq.com (out203-205-221-239.mail.qq.com [203.205.221.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39943606A337
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 17:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39943606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=Xiw0ixEp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798046869;
	bh=gVt03dSpfIvuhr3MmKZRjFJJFhyimniRoyjRUESvTdM=;
	h=From:To:Cc:Subject:Date;
	b=Xiw0ixEpz9w252LFEZEINp5G8e9EMDIaV7cpMmIffkxYJolVaWmeqWYSAF1ScnjGb
	 YM1CV22aVclCm23+wlg7cigjCbOzhCmSTeEmc3L5eWOa88SIuxMI1L2hyhsbf7+gIh
	 TaeFhKwVKqkEuLapGGRVK1IdUsI6nXEyLJgGqA4E=
Received: from localhost ([122.4.67.128])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 6EF15A52; Thu, 24 Dec 2026 01:27:47 +0800
X-QQ-mid: xmsmtpt1798046867tm54hf3bu
Message-ID: <tencent_FCD6A53367FED165354B496CE9885D380D05@qq.com>
X-QQ-XMAILINFO: OD7sWu+CaVecwQhh5mqm9Lb1qBb13Bfw2Veim+LPvitytIQs+wkkjzrlpa1fEk
	 C9Ptye+uzu8JSw/m5wBHiqHjkrbZbd/1tvbVCqa/TKh+7sYWkB/91YiCc4cv5RusAhnIBr4Vn/k3
	 gCiIrVahO6O8vKhMe5AA1rSq1AT5ounfPNmOQ960a6ZHaDmrgtAeuUUWJfVu/OWCCF8fZhObn8Et
	 xzQcu5MlwQuJu8hItwYx+QHfTtEbcyfo8nNC3IKGgBUkufjqZGll/81xyLk5q+gfASDZV+wIn/oW
	 G1VfgkYkW/Junjz5ECiZFiqTtyOPVdggqjtMqCfe+Qz2fiKiPULCpzPQZ0WXu7FqTm6rx6MIG8uo
	 lQF1Szat8oykI7RDhGAJD9Db8yId788tO6JqZbbna/mpZrh7TwWFyqwHgiShsMDvEQJ+LtoAR7Gy
	 QLtjtAVKTJ8oSc52XSKsbATMcxmsQOtjw0Kh00ffJwZVlBjdnMerzT1QUgGj3HlWWtEWeYTQA4d+
	 EQHsJ3KG5dth6e/93s8MiQf1a2Gr76pCLWgfeSXRfRL7/F7QgXvq5gc4oPxm+vJP4LJljMmFL+8T
	 bK7l+yqhc5AkL9KrAEgIxClBT9cetrCBM+s7PzKgXDcNjcRFl9cwyyCqMUoIjOoKMtcThPat9hEx
	 kxyTmd/zBd3nR4ZB/0kaBKjxNfYiWVi2OPHWANaLzyOwk3IAbxhI6frTjeEZZfEFB6OgLlCLdTjb
	 f02J9znYnC+xu+bed+bXzBhDR69KC26ixIfki+GCQYZe6RaKDh1SUSZdJdvRUEfL6k7hDSI8cZgj
	 NmQVwq7VT6IIsATY839S6qC7ci63Lhb0dVj/aWneZBPeBMux8z7gXssQoYwvsA9UauEHBDQwQzPj
	 vtrn1DRAqWi9xJWkOfGkxHE9Wy07UNwLGwiwcpWSMSLRVsQ2h0Hq+0385s10NCh/VF9ogTbVOrsM
	 ghLRUadPXK9RLaxxWo+UpYd+1mqstdWO43Q+KzuIfokVSJ57hELu8vlYbibP73+5BnuUwZ/o/a19
	 U0hbDq4fObeGInp7Ldsn6xOI8BbZDj3Rvtz4xUXQiz0xWZIWAC1PMt03qOhHHlH2VpMMeBxJGA+p
	 loqZ6NwNlvZl4dtY8q3R/qmbxc3bnG6peSTWWELQsOqRdenKmJ+jK6JMeSOw==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
Sender: pnut@vip.qq.com
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>,
	Ruiqi Liu <Pnut@vip.qq.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 1/5] arm64: dts: rockchip: Mark RK806 as system-power-controller on Cool Pi CM5
Date: Thu, 24 Dec 2026 01:27:43 +0800
X-OQ-MSGID: <20261223172747.41301-1-Pnut@vip.qq.com>
X-Mailer: git-send-email 2.54.0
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

Add the missing system-power-controller property to the RK806 PMIC
node on the Cool Pi CM5 SoM.

Without this property, drivers/mfd/rk8xx-core.c does not register the
rk808_power_off handler (RK806_SYS_CFG3 DEV_OFF).  As a result,
invoking software poweroff on Cool Pi CM5 boards falls back to PSCI
and immediately reboots the board instead of powering it off, even
when running solely on battery power with DC and USB-C disconnected.

Testing:
- Static checks: make ARCH=arm64 W=1 CHECK_DTBS=y passes with zero
  new warnings on rk3588-coolpi-cm5-genbook.dtb and
  rk3588-coolpi-cm5-evb.dtb.
- Physical hardware (Cool Pi CM5 GenBook, Armbian
  7.3.10-edge-rockchip64, RED -> GREEN verification on 2026-12-23):
  * Baseline (without system-power-controller): running poweroff on
    battery (dc-charger online=0, Type-C unplugged) consistently
    rebooted back into Linux.
  * With system-power-controller applied via equivalent DT overlay:
    running poweroff cleanly powered the laptop off and kept it off,
    even with a 5 V USB-C host connection attached.
- Untested scope: Cool Pi CM5 EVB hardware was statically checked
  only (both boards share the CM5 SoM RK806 PMIC in
  rk3588-coolpi-cm5.dtsi).

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Antigravity CLI (Gemini Neon): root-cause diagnosis, overlay
  RED->GREEN hardware verification, static DTB/checkpatch validation,
  and patch authoring.
- OpenAI Codex (gpt-6.3-astra, medium): independent cross-vendor static
  and privacy review (PASS, 2026-12-23).

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
index 48aeb22..1791de3 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
@@ -352,6 +352,7 @@
 		pinctrl-0 = <&pmic_pins>, <&rk806_dvs1_null>,
 			    <&rk806_dvs2_null>, <&rk806_dvs3_null>;
 		spi-max-frequency = <1000000>;
+		system-power-controller;
 		vcc1-supply = <&vcc5v0_sys>;
 		vcc2-supply = <&vcc5v0_sys>;
 		vcc3-supply = <&vcc5v0_sys>;

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.47.0

