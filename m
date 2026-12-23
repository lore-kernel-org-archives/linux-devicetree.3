Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046884;
	b=o/Cr1x5SrKcZfsz7bgSKRZRS9JTuShck/MWGFIKTzzxp6I8MFhb+WxICglpPOHhb8HcO
	 8cPRW6FaghXvHHCEJpN/9ofiWgKqqxjTIP8dZt2Q42v6fIuSKBYHTGzsKZi/poJ4zMeh5
	 qjcGqN3YOpJD8Xb0bG16p+rJo59wt2oZDtlfNiILi0d9yk0DqG3OIgbsQMDNkRen6AcVH
	 R1WEIWfV4dAhO2xO+8VNN1ZDw9jOHVRVCCXednjOTgXb4klUECz9GEGJut/Y/VQ+ZBqyf
	 4LXhS/Kz5ekqu/wcumE5j1/W5uazqsjrJhwE9wBiIkTKMHpv5hzf58yzG89l6JOcJww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046884;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=40f8dkOjLdJwQ+x/3o14fJaGO7m5Q8nmIbFdrscKzsY=;
	b=U7R9GChLrI2z3w58VRnRzW6OlC0zmvJF4dbkmyTQgaR4LO+azG/4YtFA9QCDF2O9L8dd
	 /8X6DSSEsCz18LGd6qK5sOH+Z9YTu6xRJpQNA9IcIZfcif2JVf7RoCdkPIXd/k0lGwjOW
	 MDhUYfw2eg5cfJdBz3x/Vj0AzyuECk7A0Gs5C+R4r8cUjWsACyQqJ6NuzS8kNHkkeAI0W
	 +DACf/XTIkNwyACebQvnEEeFq/t+T3AqdqZQhh85gRsbGgklPzQvFDsxL5/WjMkbjUWeU
	 AJ/FnfyGTcH2B1/6eXpWtdGfy2wzIXWBbvpOsugGU5Hde+wYNC+7jo0ftrjo8Mq1ZdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=L4D+R2Ka;
	arc=none smtp.remote-ip=203.205.221.209
Received: from out203-205-221-209.mail.qq.com (out203-205-221-209.mail.qq.com [203.205.221.209])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DD3606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 17:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54DD3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=L4D+R2Ka
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798046881;
	bh=40f8dkOjLdJwQ+x/3o14fJaGO7m5Q8nmIbFdrscKzsY=;
	h=From:To:Cc:Subject:Date;
	b=L4D+R2KaaRKP5zQ5PByOrw/Fsorsl64OEf64WR0x2l0WOSafw6rh1RLZ0/XVRR1MR
	 D7UetvunDTyOB5+wQ1FFRVeiKIeL3Eh9j4DoMMiCr6c/Z8Jtep8l1zGbPq+WR97qpN
	 vdvIbbJ8XObDn82VEGFFtXU6XP64TjMjwS7x4D9I=
Received: from localhost ([122.4.67.128])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 6FBB00F4; Thu, 24 Dec 2026 01:27:59 +0800
X-QQ-mid: xmsmtpt1798046879tmbr5g2ue
Message-ID: <tencent_E35C5AB2C2C4E68E1A852560293A9DE6B509@qq.com>
X-QQ-XMAILINFO: MFA3rFz8fXqr3T7wwjv7rJtyIP8FmZFCPsxN3lNNiVwakiloyQ3rAUKf9ob3h1
	 lhYbL0nO5Ld4vw8mTEX2EKzUjDOMCMSyPp3gFPQtX6BL5Opqo+NvG65r6VhveBw71wsn0j+t1BMm
	 le+Uvf1S87PzmJ6lzmJxgVTDlj6sDdAu8QGXFLPH1J1aYk48ZFQYmFMYBKTreZaI/tb/2kXeWWUo
	 3diBZ9weYbEy+42gnmUQIckyZQ3omthSfC+l3pe5FV1daLgyBlckVrsnCtenYvxKGmZZYQ+vbBBN
	 vQaU3gWgu6NiCkxnfsfFqjQi0uczHB4mO0YS1cEWaLZGTxpYK5Cy17oW9pxOhDKA4YrUI4ST7V9U
	 7D2UX+dKiOmQ9Ka4rDO7GrWnj6lu2opfs7uwmSqzo3ZsLpzRp/LDzAFEHQDqD5niYFOxlhbA8AUc
	 p+g5J5NMvR9/up24ZukZfD/qWK/zwttGLQVBijvjBVI+HwMNlomvElrhB/rMIJ1A/1BOGAmTEVt7
	 L4j2DGxerwtkejsvUf5UwImTqtShex5RNKfHeXBRIw5KvWDJL+G/riiMX+Q8dy6uUE3w5LI2x16l
	 5EIzJoLv4KgCmGIPPN3/siZvyT4fWv/YboqFI8nGhMqQFVb20dsfH7Ydt0Ar207Ww/DuCLh43EB/
	 0Z4Ube/eQ1QbIh90rq3BWo/AttHzZRjApedtu+NJWv3G3GbTLNsanI5Nryq+nU4IQOvGfbDPg+jx
	 sFzod3Bd509G6SRzywsP0Ggtdg+Fzjl/+g+4g+hSw4E8D3Yvtuxg9l11u68XbU6M2PJYymGR9XjS
	 D8H2MbT4R3XNmtbKRuqFDohifU0Ag4vilzUWuSjigF64PHjExW8DUIJK8bGEsTU9hSrkYlblSbdg
	 CPIPv3W33IspKp3lTcXDAeraZR9w45OxRoJ/94+s9oO5KICbpBuGXLchKkP8ZYg4pdsBWyVzlRxZ
	 PmLShDEWBN4UFK+c/bTrqd1WKfc9z2rJ8IPDj4m2NornAgWJtkuQp8QERxvphoShA3fDIpCdHYOO
	 Bc42yWYop33jg7lfHHgxaM7PFHnnDp0+6Z8MtSVm3sHxYbJWJSzcU1O44NX519daQdYPQCVgrECR
	 Mw0aGwkfSnZi7kx4I=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
Sender: pnut@vip.qq.com
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ruiqi Liu <Pnut@vip.qq.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 1/2] dt-bindings: soc: rockchip: grf: add RK3588 PMU0 GRF and UMS
Date: Thu, 24 Dec 2026 01:27:58 +0800
X-OQ-MSGID: <20261223172759.41482-1-Pnut@vip.qq.com>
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

Add the "rockchip,rk3588-pmu0-grf" compatible for the RK3588 PMU0
General Register File syscon, which hosts the persistent boot-mode
scratch register (PMU0_GRF_OS_REG0 at offset 0x80) used across warm
reboots by the BootROM and U-Boot.

Also add BOOT_UMS (REBOOT_FLAG + 12, 0x5242c30c) to
include/dt-bindings/soc/rockchip,boot-mode.h and allow "mode-ums" in
grf.yaml's reboot-mode patternProperties.  Upstream U-Boot already
defines BOOT_UMS with the same value in
arch/arm/include/asm/arch-rockchip/boot_mode.h and handles it in
arch/arm/mach-rockchip/boot_mode.c to enter USB Mass Storage recovery
mode on "reboot ums".

Testing:
- Verified with "make ARCH=arm64 DT_SCHEMA_FILES=soc/rockchip/grf.yaml
  dt_binding_check" (0 errors, 0 warnings).
- Verified with "make ARCH=arm64 W=1 CHECK_DTBS=y" and explicit
  "dt-validate -m" on rk3588-coolpi-cm5-genbook.dtb and
  rk3588-coolpi-cm5-evb.dtb together with patch 2/2 (0 new warnings).

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Research, binding/header drafting, and static schema validation:
  Antigravity CLI.
- Independent cross-vendor audit: completed via OpenAI Codex
  (gpt-6.3-astra, medium; static & privacy review PASS, 2026-12-23).

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 4 +++-
 include/dt-bindings/soc/rockchip,boot-mode.h            | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
index e94c83d7c138..b781f8a7189f 100644
--- a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
+++ b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
@@ -99,6 +99,7 @@ properties:
               - rockchip,rk3576-ioc-grf
               - rockchip,rk3576-pmu0-grf
               - rockchip,rk3576-usb2phy-grf
+              - rockchip,rk3588-pmu0-grf
               - rockchip,rk3588-usb2phy-grf
               - rockchip,rv1103b-pmu-grf
               - rockchip,rv1108-grf
@@ -234,6 +235,7 @@ allOf:
               - rockchip,rk3036-grf
               - rockchip,rk3308-grf
               - rockchip,rk3368-pmugrf
+              - rockchip,rk3588-pmu0-grf
               - rockchip,rv1103b-pmu-grf
 
     then:
@@ -246,7 +248,7 @@ allOf:
           patternProperties:
             # Negative look-ahead to disallow unsupported modes. The '$' has to be
             # part of lookahead group to work, instead of trailing outside of ().
-            "^mode-(?!(bootloader$|fastboot$|loader$|normal$|recovery$))": false
+            "^mode-(?!(bootloader$|fastboot$|loader$|normal$|recovery$|ums$))": false
 
   - if:
       properties:
diff --git a/include/dt-bindings/soc/rockchip,boot-mode.h b/include/dt-bindings/soc/rockchip,boot-mode.h
index 4b0914c0989d..6d4f55613474 100644
--- a/include/dt-bindings/soc/rockchip,boot-mode.h
+++ b/include/dt-bindings/soc/rockchip,boot-mode.h
@@ -12,5 +12,7 @@
 #define BOOT_RECOVERY		(REBOOT_FLAG + 3)
  /* enter fastboot mode */
 #define BOOT_FASTBOOT		(REBOOT_FLAG + 9)
+/* enter usb mass storage mode */
+#define BOOT_UMS		(REBOOT_FLAG + 12)
 
 #endif

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.47.0

