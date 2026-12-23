Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046883;
	b=aT65aY54EMk1fn2s6ZRmPcpXFooWskQAh4Z6zudq1PuxpIunyCuTs7a0SfeFRr98pVSP
	 psPGnkXuiCSW9UnAMUuHCGcHkOIhAMi8VOTIvo1NthAKKzTjL0/fmMVSJ/OzI33xNWGWQ
	 +LY0TSI6yYXHA/+8Qqff5rq69Xg7xZNhzi6f5j8A+dV2JDU71mtGTtPWI3aEKsAAgn6wo
	 /sM39mcQzhWOm9EtlOZIZWcLvfyAHM33PL73VI9FTlx3evYSkB7EkSlpyLlA1sN4stjDW
	 UkIp3u4HDAg6vlC6MNX2uo1LlQYmXXe4jWIBrWI6aJoAv4K9li3qNm/O7S/DTPj0uRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046883;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RrUaSv7W6z7P+SEGd0RKBMZYnrgyYmRG4+yZgWlXqbI=;
	b=EYgRWyA4dSHdsmq9FDz1Bys4qGEKdeyN2I7uvaYLM8+kitFdap2yhbiuNNohUu3fzNc7
	 hendXmUB+T+bjHfXtGNeLYibhtOB/V+zoaZm1K71ySVAstkuzDO9OvhbNhRDqCQX00dOL
	 nBQkETXItAklyo0w08pxFulODNo8o7L+L/cNP2cBJPPDEWloykyPKoeTiiTDWj88mxmjs
	 Ug8EtYp66ZHwn8HmWeEbuI8iiCPZBaHeVAkKgtzzNoyFldLx8jGgvbg0jUEEuFwbK6Pvd
	 raDGpwGNgigRWiHIvhQNkKDdANZfwwlXjtj85dFJtJzAmapViUSKkG9IwUdGoYDMcNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=MSrHjHqx;
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904C2606A31F
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 17:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=MSrHjHqx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798046870;
	bh=RrUaSv7W6z7P+SEGd0RKBMZYnrgyYmRG4+yZgWlXqbI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MSrHjHqxtzaF6koA8N/UpKfzlm1praZV1QCqVhgo5FAc3mwtJkoycpA9j4ilGkElb
	 9SgcjedzsdepZb7Agjcw1ZrYEJIANwqbXA9iJN8vtIXiKG94OGJYA9PFmqzx3saRNE
	 aKUVURx0vE4XnJJpnznmpYWS9myVYWzOhk1dQeEU=
Received: from localhost ([122.4.67.128])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 6F09FAAE; Thu, 24 Dec 2026 01:27:48 +0800
X-QQ-mid: xmsmtpt1798046868tpyn7lq2o
Message-ID: <tencent_732A4B40ECE3E84C5800F6BE73687ED0A505@qq.com>
X-QQ-XMAILINFO: OATpkVjS499un24rp7gGfVSF+fQRUK/LIJjPamSy7Jo51E6VyBrgOWp+L4C0LZ
	 /sJfaEqsvv98QYf7lYe4JYc9UrYiqr+iLaOItuRzxASlwuoUSVzR3flB2UeMR4KIwSk3TNc2wzsW
	 GeQKGQBbLsoa7FgfqbnD8EFaJ/xLMGf2rIcd7OwvhtnLWmMpAIGk/Ub0PcQO7z5UpnCQBhukn7RT
	 YAZ9TmczaVHvc+kzr1jsh95JiI6IcZlrUSmROVgOHdSh0qsuyW3g+JU9I0Ez4zHj2TVffNTvuoN9
	 Rv/OZIk/amAqRBEgsWLWxJAgs6rc4KNS/fTUYdSbMGeYV65r7fridTLOGQ9QkA+LRWTgP6a65JBC
	 4mF1ATvPn7DT0Vy3/JGfNGKJL9xVxviUNOIHoISR608BjWry6/DzZQpPg7gbtEycIntWNC5PMOIH
	 7Ej+DfgD2BSihUNYKUoPGD9sZpF4pgniY71mSqiK1+AP7K6NhgcORQY1u/6H7dLNqZT8BuC+oLGR
	 e4G4BhZ2/pdr5/v5vrLhA8Vg5qcGoF7/31k6CRmHnOsCsnmj2NeNGOQg6twUfkNi9UJ653Rw8w6b
	 LKJpL1PbDC/QMa1t6Zp5d0qp7eqtDiyzlxqnGr1LF1x3JIn0SMRglUk9i/7/FfYbx6ilnGQfLoYT
	 YjDU8L1rLKM9cdt/lQoimEs3M/Co09/ex7zsWMvJ72jwztIigV/TxkWHZn0B3AK4zYqiv6tXqYrk
	 AjMZXNBzpf1reulG+961DZtJFh6TLxU8oPbythfOELnuBnOZGRpcyVEICzHSTsGfzYv2MJOcGJ7g
	 7x+VROAmUKcOsJ52FgPFbNVGM/COvRGeYOetUGiVa5KWT02tSvBY1UDkpSzQPHM/fD/N/AWuqdT7
	 XY3wojNdkkSYMOmm+Zo9b9Eoyz5OA1IbZP/QoOX0E3rhLkv3Ps/TKBFDRjAw8zFQ7Z0U15kGF72V
	 lbpska1HJqlrpfkXaRfvhRlmi3E/JW9Xeye0ZiIk9J8JHtewMyRfH8l/L7zlg0rcdpAftVPJuX1b
	 C3JBybvpSCtlbGXOmrDFKdu+Ka61oO/QnN9CqwPTBKwAMjk92q6r/NexKTrffPva5jDIvH6f0n15
	 xtdK6OW03qM4O7PkE=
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
Subject: [PATCH 2/5] arm64: dts: rockchip: Add lid switch to Cool Pi CM5 GenBook
Date: Thu, 24 Dec 2026 01:27:44 +0800
X-OQ-MSGID: <20261223172747.41301-2-Pnut@vip.qq.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223172747.41301-1-Pnut@vip.qq.com>
References: <20261223172747.41301-1-Pnut@vip.qq.com>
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

Describe the Hall-effect lid switch on the Cool Pi CM5 GenBook carrier
board using gpio-keys.  The sensor is wired to GPIO0_PB0 (active-low)
with internal pull-up, 20 ms debounce, EV_SW / SW_LID reporting, and
wakeup-source with wakeup-event-action = <EV_ACT_DEASSERTED> (matching
rk3399-pinebook-pro.dts and rk3566-pinenote.dtsi so opening the lid
can wake the laptop while closing it does not).

Testing:
- Static checks: make ARCH=arm64 W=1 CHECK_DTBS=y passes with zero
  new warnings on rk3588-coolpi-cm5-genbook.dtb and
  rk3588-coolpi-cm5-evb.dtb (EVB DTB byte-identical to Patch 1).
- Physical hardware (Cool Pi CM5 GenBook via equivalent DT overlay on
  Armbian 7.3.10-edge-rockchip64, sleep targets masked, 2026-12-23):
  * 4 consecutive single-boot physical close -> open cycles captured
    with evtest: 8 clean EV_SW / SW_LID events (0 -> 1 -> 0 x 4),
    evtest --query returned 0 (open) -> 10 (closed) -> 0 (open),
    gpio-8 (GPIO0_PB0) toggled in hi -> in lo -> in hi (ACTIVE LOW),
    and IRQ 94 incremented cleanly from 7 to 15 (+8, zero bounce).
  * systemd-logind (LidClosed false/true/false) and UPower
    (lid-is-present=yes, lid-is-closed no/yes/no) tracked every
    transition cleanly; wlan0 remained up uninterrupted; reopening
    the lid cleanly woke the blanked GDM eDP panel to 511/1666.
- Untested scope:
  * S3 suspend/resume wakeup (and runtime EV_ACT_DEASSERTED wake
    filtering during S3) remains untested because sleep targets were
    masked; wakeup-event-action = <EV_ACT_DEASSERTED> is verified
    against gpio-keys.yaml and dt-bindings/input/gpio-keys.h.
  * 6.18.70-current was tested offline via fdtoverlay only.

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Initial DTS/DTBO drafting, automated boots, 2026-12-23 4-cycle
  physical verification, EV_ACT_DEASSERTED schema verification, and
  v5 patch packaging: Antigravity CLI (Gemini Neon / gemini-4-neon).
- Earlier interim 4-boot script phase: Claude Code (claude-opus-5-6).
- OpenAI Codex (GPT-6 and gpt-6.3-astra): completed independent
  reviews and offline audits across v1-v4; final v5 cross-vendor
  audit (covering EV_ACT_DEASSERTED and physical test updates) is
  scheduled prior to upstream submission.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
index 37d7b82..66e641d 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
@@ -6,6 +6,8 @@
 
 /dts-v1/;
 
+#include <dt-bindings/input/gpio-keys.h>
+#include <dt-bindings/input/input.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/soc/rockchip,vop2.h>
 #include "rk3588-coolpi-cm5.dtsi"
@@ -36,6 +38,22 @@
 		gpios = <&gpio1 RK_PC0 GPIO_ACTIVE_LOW>;
 	};
 
+	gpio-keys {
+		compatible = "gpio-keys";
+		pinctrl-names = "default";
+		pinctrl-0 = <&lid_pin>;
+
+		switch-lid {
+			debounce-interval = <20>;
+			gpios = <&gpio0 RK_PB0 GPIO_ACTIVE_LOW>;
+			label = "Lid";
+			linux,code = <SW_LID>;
+			linux,input-type = <EV_SW>;
+			wakeup-event-action = <EV_ACT_DEASSERTED>;
+			wakeup-source;
+		};
+	};
+
 	hdmi-con {
 		compatible = "hdmi-connector";
 		type = "a";
@@ -296,6 +314,12 @@
 		};
 	};
 
+	lid {
+		lid_pin: lid-pin {
+			rockchip,pins = <0 RK_PB0 RK_FUNC_GPIO &pcfg_pull_up>;
+		};
+	};
+
 	usb {
 		usb_pwren: usb-pwren {
 			rockchip,pins = <1 RK_PD5 RK_FUNC_GPIO &pcfg_pull_up>;

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.47.0

